"""Extract and validate core education tables from the supplied CAPMAS 2023/24 PDF.
Only the 18 explicitly selected governorate tables are converted; not all 147 pages.
"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sqlite3

import pandas as pd
import pdfplumber

PAGES={
    32:('moe_nontechnical','all_stages_summary'),33:('moe_technical','all_stages_summary'),34:('azhar','all_stages_summary'),
    37:('moe_nontechnical','pre_primary'),38:('moe_nontechnical','primary'),39:('moe_nontechnical','community'),
    40:('moe_nontechnical','preparatory'),41:('moe_nontechnical','general_secondary'),47:('moe_nontechnical','special_education'),
    43:('moe_technical','industrial_secondary'),44:('moe_technical','commercial_secondary'),
    45:('moe_technical','hotel_secondary'),46:('moe_technical','agricultural_secondary'),
    103:('azhar','pre_primary'),104:('azhar','primary'),105:('azhar','preparatory'),
    106:('azhar','secondary'),108:('azhar','qiraat'),
}
GOV_ORDER=[0,1,2,3,4,11,12,13,14,15,16,17,18,19,21,22,23,24,25,26,27,29,28,31,32,33,34,35]
LABELS=['Total','Cairo','Alexandria','Port Said','Sues','Damietta','Dakahlia','Sharkia','Kalyubia','Kafr EL-sheikh',
        'Gharbia','Menoufia','Behera','Ismailia','Giza','Beni-Suef','Fayoum','Menia','Asyout','Suhag','Qena',
        'Luxor','Aswan','Red Sea','ElWdi El Gidid','Matrouh','North Sinai','South Sinai']
FIELDS=['teachers_total','teachers_female','teachers_male','pupils_total','pupils_female','pupils_male','classes','education_units']
STAGE_AR={'pre_primary':'ما قبل الابتدائي','primary':'ابتدائي','community':'تعليم مجتمعي','preparatory':'إعدادي',
          'general_secondary':'ثانوي عام','special_education':'تربية خاصة','industrial_secondary':'ثانوي صناعي',
          'commercial_secondary':'ثانوي تجاري عام','hotel_secondary':'ثانوي فندقي','agricultural_secondary':'ثانوي زراعي',
          'secondary':'ثانوي أزهري','qiraat':'قراءات','all_stages_summary':'إجمالي المراحل حسب المصدر'}
SYSTEM_AR={'moe_nontechnical':'التربية والتعليم: غير الفني، شامل الخاص والتربية الخاصة والمجتمعي',
           'moe_technical':'التربية والتعليم: التعليم الفني','azhar':'التعليم الأزهري'}


def csv(df,path):
    path.parent.mkdir(parents=True,exist_ok=True)
    df.to_csv(path,index=False,encoding='utf-8-sig',float_format='%.12g')


def extract_page(page,page_number,audit):
    landscape=page.width>page.height
    left=117 if landscape else 145
    words=page.extract_words(x_tolerance=.1,y_tolerance=2)
    anchor_words=page.extract_words(x_tolerance=1,y_tolerance=2)
    anchors=[w for w in anchor_words if w['x0']<left and w['top']>145 and re.search('[A-Za-z]',w['text'])]
    groups=[]
    for w in sorted(anchors,key=lambda v:(v['top'],v['x0'])):
        cy=(w['top']+w['bottom'])/2
        group=next((g for g in groups if abs(g['cy']-cy)<4),None)
        if group is None:groups.append({'cy':cy,'words':[w]})
        else:group['words'].append(w)
    for g in groups:g['label']=' '.join(w['text'] for w in sorted(g['words'],key=lambda v:v['x0']))
    groups=groups[next(i for i,g in enumerate(groups) if g['label']=='Total'):]
    assert len(groups)==28,(page_number,'expected Total + 27 governorates',len(groups))
    rows=[]
    for index,g in enumerate(groups):
        label=g['label'].replace('Rad Sea','Red Sea')
        assert label==LABELS[index],(page_number,'unexpected governorate order',label,LABELS[index])
        right=681 if landscape else 550
        vals=sorted([w for w in words if w['x0']>=left and w['x1']<=right+1
                     and abs((w['top']+w['bottom'])/2-g['cy'])<4
                     and re.fullmatch(r'[0-9]+(?:\.[0-9]+)?|[-ـ–]+',w['text'])],key=lambda w:w['x0'])
        # The last eight numeric cells are the eight count columns. Earlier cells are percentages.
        count_cells=vals[-8:]
        assert len(count_cells)==8,(page_number,label,'not eight count cells')
        values=[]
        for field,cell in zip(FIELDS,count_cells):
            text=cell['text']
            is_dash=bool(re.fullmatch('[-ـ–]+',text))
            assert is_dash or text.isdigit(),(page_number,label,field,text)
            value=0 if is_dash else int(text)
            values.append(value)
            audit.append({'source_pdf_page':page_number,'governorate_id':GOV_ORDER[index],'source_row_label':g['label'],
                          'field':field,'source_text':text,'value':value,'dash_as_zero':int(is_dash),
                          'x0':round(cell['x0'],3),'top':round(cell['top'],3)})
        row=dict(zip(FIELDS,values))
        row.update({'governorate_id':GOV_ORDER[index],'source_row_label':g['label'],'source_pdf_page':page_number})
        rows.append(row)
    return rows


def ratios(df):
    d=df.copy()
    d['pupils_per_teacher']=d.pupils_total/d.teachers_total.replace(0,float('nan'))
    d['pupils_per_class']=d.pupils_total/d.classes.replace(0,float('nan'))
    d['female_pupils_pct']=100*d.pupils_female/d.pupils_total.replace(0,float('nan'))
    d['female_teachers_pct']=100*d.teachers_female/d.teachers_total.replace(0,float('nan'))
    return d


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('source_pdf',type=Path)
    ap.add_argument('--out',type=Path,default=Path(__file__).resolve().parents[1])
    ap.add_argument('--labor-dir',type=Path,default=Path(__file__).resolve().parents[2]/'Egypt_Development_Ready')
    args=ap.parse_args();args.source_pdf=args.source_pdf.resolve(strict=True);out=args.out.resolve()
    assert out!=args.source_pdf.parent and args.source_pdf.parent not in out.parents
    out.mkdir(parents=True,exist_ok=True)
    checks=[];audit=[];records=[]
    def check(name,passed,detail=''):
        checks.append({'check':name,'passed':bool(passed),'detail':detail})
        if not passed:raise ValueError(name+': '+str(detail))
    with pdfplumber.open(args.source_pdf) as doc:
        page_count=len(doc.pages)
        for page_number,(system,stage) in PAGES.items():
            rows=extract_page(doc.pages[page_number-1],page_number,audit)
            for row in rows:
                row.update({'education_system':system,'education_stage':stage,'academic_year':'2023/2024','academic_start_year':2023,'academic_end_year':2024})
                records.append(row)
            r=pd.DataFrame(rows)
            check(f'page{page_number}_gender_pupils',(r.pupils_total==r.pupils_male+r.pupils_female).all())
            check(f'page{page_number}_gender_teachers',(r.teachers_total==r.teachers_male+r.teachers_female).all())
            for field in FIELDS:check(f'page{page_number}_{field}_national_sum',int(r.loc[r.governorate_id.ne(0),field].sum())==int(r.loc[r.governorate_id.eq(0),field].iloc[0]))
            print('Validated PDF page',page_number,system,stage,flush=True)
    allrows=pd.DataFrame(records)
    summary=allrows[allrows.education_stage.eq('all_stages_summary')].copy()
    stages=allrows[allrows.education_stage.ne('all_stages_summary')].copy()
    sums=stages.groupby(['governorate_id','education_system'])[FIELDS].sum().sort_index()
    expected=summary.set_index(['governorate_id','education_system'])[FIELDS].sort_index()
    for field in FIELDS:check('stage_reconciliation_'+field,sums[field].equals(expected[field]))
    for frame in [summary,stages]:
        frame['education_stage_ar']=frame.education_stage.map(STAGE_AR)
        frame['education_system_ar']=frame.education_system.map(SYSTEM_AR)
        frame['country_code']='EGY'
    gov=pd.read_csv(args.labor_dir/'dimensions/dim_governorate.csv',dtype={'governorate_code':'string'})
    gov=gov.drop(columns=['has_source_records'])
    for frame in [summary,stages]:
        frame['governorate_name_ar']=frame.governorate_id.map(gov.set_index('governorate_id').governorate_name_ar).fillna('الجمهورية')
        frame['region_key']=frame.governorate_id.map(gov.set_index('governorate_id').region_key).fillna('EGY')
    totals=summary.groupby('governorate_id')[FIELDS].sum().reset_index()
    totals['academic_year']='2023/2024';totals['academic_start_year']=2023;totals['academic_end_year']=2024
    totals['country_code']='EGY'
    totals=totals.merge(gov[['governorate_id','region_key','governorate_name_ar']],on='governorate_id',how='left',validate='one_to_one')
    totals['region_key']=totals.region_key.fillna('EGY');totals['governorate_name_ar']=totals.governorate_name_ar.fillna('الجمهورية')
    national=totals[totals.governorate_id.eq(0)].iloc[0]
    for metric,value in [('pupils_total',28508528),('teachers_total',1054816),('education_units',73231)]:
        check('independent_national_'+metric,int(national[metric])==value,'Bulletin PDF pp.28-29, national summary tables')
    totalgov=ratios(totals[totals.governorate_id.ne(0)].copy())
    tech=summary[summary.education_system.eq('moe_technical')].set_index('governorate_id').pupils_total
    totalgov['technical_pupils_pct']=100*totalgov.governorate_id.map(tech)/totalgov.pupils_total
    summarygov=ratios(summary[summary.governorate_id.ne(0)].copy())
    stagegov=ratios(stages[stages.governorate_id.ne(0)].copy())
    check('27_governorates',len(totalgov)==27)
    check('81_system_governorate_rows',len(summarygov)==81)
    check('405_stage_governorate_rows',len(stagegov)==405)
    check('unique_stage_grain',not stagegov.duplicated(['academic_year','governorate_id','education_system','education_stage']).any())
    labor=pd.read_csv(args.labor_dir/'aggregates/governorate_annual.csv')
    check('labor_only2024',set(labor.year)=={2024})
    labor_cols=['governorate_id','year','population_15plus','labor_force_15plus','employed_15plus','unemployed_15plus',
                'unemployment_rate_pct','participation_rate_pct','employment_to_population_pct','records_labor_force_15plus']
    labor=labor[labor_cols].rename(columns={c:('labor_calendar_year' if c=='year' else 'labor_'+c) for c in labor_cols if c!='governorate_id'})
    joined=totalgov.merge(labor,on='governorate_id',how='left',validate='one_to_one')
    joined['labor_data_available']=joined.labor_calendar_year.notna().astype('int8')
    joined['period_alignment']='context_only: education academic 2023/24 versus labor calendar 2024'
    check('context_join_no_row_multiplication',len(joined)==27)
    check('26_matched_governorates',joined.labor_data_available.sum()==26)
    check('north_sinai_labor_missing_not_zero',joined.loc[joined.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
    tables={'education_governorate_totals':totalgov,'education_governorate_systems':summarygov,'education_governorate_stages':stagegov,
            'education_national_summary':ratios(summary[summary.governorate_id.eq(0)]),
            'education_national_stages':ratios(stages[stages.governorate_id.eq(0)]),
            'education_national_total':ratios(totals[totals.governorate_id.eq(0)]),
            'education_labor_context_2024':joined,'dim_governorate':gov}
    for name,df in tables.items():csv(df,out/'data'/f'{name}.csv')
    csv(pd.DataFrame(audit),out/'documentation/source_cell_audit.csv')
    csv(pd.DataFrame([{'source_pdf_page':p,'education_system':s,'education_stage':stage,'rows_including_national':28} for p,(s,stage) in PAGES.items()]),out/'documentation/extraction_scope.csv')
    dictionary=[]
    desc={'pupils_total':'عدد التلاميذ المقيدين، وليس خريجين أو عدد سكان سن التعليم',
          'teachers_total':'عدد المدرسين كما ورد في الجدول','education_units':'عدد المدارس أو المعاهد كما بالنشرة؛ ليس عدد المباني الفريدة',
          'classes':'عدد الفصول','pupils_per_teacher':'التلاميذ ÷ المدرسين؛ لا يساوي كثافة الفصل',
          'pupils_per_class':'التلاميذ ÷ الفصول؛ كثافة فصل مشتقة',
          'female_pupils_pct':'التلميذات ÷ إجمالي التلاميذ × 100','female_teachers_pct':'المدرسات ÷ إجمالي المدرسين × 100',
          'technical_pupils_pct':'تلاميذ الفني بوزارة التربية والتعليم ÷ إجمالي التلاميذ العام والأزهري × 100',
          'academic_end_year':'نهاية العام الدراسي، وليست سنة ميلادية كاملة للقياس',
          'period_alignment':'ربط سياقي بين فترتين متداخلتين؛ ليس قياسًا لنفس المجموعة أو لنفس الفترة تمامًا',
          'region_key':'مفتاح داخلي للمشروع EGY- وكود المحافظة من رقمين؛ ليس ISO',
          'labor_data_available':'1 إذا كانت بيانات القوة العاملة متاحة، 0 إذا غابت؛ غياب شمال سيناء ليس صفر بطالة',
          'source_pdf_page':'رقم الصفحة الفعلي داخل PDF بدءًا من 1، وليس رقم الصفحة المطبوع',
          'education_system':'moe_nontechnical يشمل الحكومي والخاص وغير الفني؛ لا يعني مدارس حكومية فقط',
          'academic_year':'2023/2024، مختلف عن السنة الميلادية 2024 لبحث القوى العاملة'}
    for name,df in tables.items():
        for c in df:
            note=desc.get(c,'')
            if c.startswith('labor_'):note=note or 'مؤشر من جداول القوة العاملة السنوية 2024 المحققة سابقًا؛ وزن ORIGINAL والأعمار15+ للمؤشرات الرئيسية'
            dictionary.append({'table':name,'column':c,'dtype':str(df[c].dtype),'description_ar':note or 'بعد أو عدد موثق في README_AR.md والأسماء الإنجليزية للأعمدة'})
    csv(pd.DataFrame(dictionary),out/'documentation/data_dictionary.csv')
    digest=hashlib.sha256(args.source_pdf.read_bytes()).hexdigest()
    result={'status':'passed','checks_passed':len(checks),'checks':checks,'table_rows':{k:len(v) for k,v in tables.items()},
            'source_pdf':str(args.source_pdf),'source_sha256':digest,'source_pages':page_count,'selected_pages':sorted(PAGES),
            'academic_year':'2023/2024','dash_zero_cells':sum(a['dash_as_zero'] for a in audit),
            'dash_rule':'Dash interpreted as nil only in count columns; all row gender totals, national sums and stage sums reconciled.',
            'scope':'18 core governorate tables only, not every table in bulletin; no individual records or university education.',
            'labor_alignment':'Contextual comparison with calendar2024, not a causal or cohort link.'}
    (out/'documentation/quality_report.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    with sqlite3.connect(out/'education_and_labor_2024.sqlite') as con:
        for name,df in tables.items():df.to_sql(name,con,if_exists='replace',index=False)
        con.execute('CREATE UNIQUE INDEX IF NOT EXISTS ix_edugov ON education_governorate_totals(governorate_id)')
        con.execute('CREATE UNIQUE INDEX IF NOT EXISTS ix_contextgov ON education_labor_context_2024(governorate_id)')
        assert con.execute('PRAGMA integrity_check').fetchone()[0]=='ok'
    print(json.dumps({'checks_passed':len(checks),'table_rows':result['table_rows'],'dash_zero_cells':result['dash_zero_cells']},indent=2),flush=True)


if __name__=='__main__':main()
