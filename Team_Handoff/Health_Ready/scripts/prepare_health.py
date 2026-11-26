"""Prepare core CAPMAS health2024 tables and a governorate context join.
Run: python scripts/prepare_health.py path/to/bulletin.pdf
Only selected core tables are extracted, not the whole 218-page bulletin.
"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sqlite3
import unicodedata

import numpy as np
import pandas as pd
import pdfplumber


def text_normalize(s):
    s=''.join(chr(ord(c)-0xF000) if 0xF030<=ord(c)<=0xF039 else c for c in s)
    s=s.translate(str.maketrans('٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹','01234567890123456789'))
    return unicodedata.normalize('NFKC',s)


def key(s):return re.sub('[^a-z]','',text_normalize(s).lower())


ALIASES={
    0:['Total'],1:['Cairo'],2:['Alexandria'],3:['Port Said'],4:['Suez'],11:['Damietta'],12:['Dakahlia'],
    13:['Alsharqia','Sharkia'],14:['Kaliobeya','Kalyoubia'],15:['Kafr El Sheikh'],16:['Algharbia','Gharbia'],
    17:['Monoufia','Menoufia'],18:['Albuhayra','Behera'],19:['Ismailia','Ismalia'],21:['Giza'],22:['Bani Sweif','Beni Suef'],
    23:['Fayoum'],24:['Menia'],25:['Asyut','Assuit'],26:['Sohag'],27:['Qena'],28:['Aswan'],29:['Luxour','Luxur'],
    31:['Red Sea','The Red Sea'],32:['Elwady El Geded','El Wadi El Gidid','Elwady el'],33:['Matrouh'],
    34:['North Sinai'],35:['South of Sinaa','South Sinai'],
}
CODE={key(alias):code for code,aliases in ALIASES.items() for alias in aliases}

# Column limits and row alignment are from visual inspection of the supplied PDF.
SPECS=[
    dict(name='government_capacity',page=30,table=2,top=210,bottom=760,label=(50,147),dy=0,tol=4,
         edges=[148,201,269,335,388,424,477],anchor=5,
         fields=['dialysis_devices','oxygen_cylinders','incubators','icu_beds','beds','hospitals']),
    dict(name='directorate_workforce',page=49,table=19,top=210,bottom=795,label=(50,117),dy=5.4,tol=4,
         edges=[118,156,194,232,270,308,346,384,422,460,497],anchor=9,
         fields=['health_assistants_female','health_assistants_male','nurses_female','nurses_male',
                 'dentists_female','dentists_male','pharmacists_female','pharmacists_male','physicians_female','physicians_male']),
    dict(name='primary_care',page=64,table=27,top=290,bottom=795,label=(18,95),dy=3.5,tol=4,
         edges=[96,131,166,202,237,269,331,368,405,437,469,530],anchor=4,
         fields=['family_planning_mobile_clinics','family_planning_fixed_rural','family_planning_fixed_urban',
                 'health_offices','primary_care_facilities_total','rural_family_medicine_units',
                 'urban_comprehensive_insurance_facilities','urban_family_medicine_centers','urban_centers',
                 'child_care_units','comprehensive_urban_clinics']),
    dict(name='private_hospital_capacity',page=100,table=32,top=120,bottom=580,label=(60,155),dy=-2.4,tol=4,
         edges=[162,233,358,471,557,665],anchor=4,
         fields=['oxygen_cylinders','incubators','icu_beds','beds','hospitals']),
    dict(name='private_hospital_capacity',page=101,table=32,top=120,bottom=260,label=(60,155),dy=-2.4,tol=4,
         edges=[162,233,358,471,557,665],anchor=4,
         fields=['oxygen_cylinders','incubators','icu_beds','beds','hospitals']),
    dict(name='ambulance_resources',page=197,table=62,top=130,bottom=770,label=(110,162),dy=1.2,tol=4,
         edges=[162,290,426],anchor=1,fields=['ambulance_vehicles','ambulance_centers'],skip_subtotals=True),
]


def emit_csv(df,path):
    path.parent.mkdir(parents=True,exist_ok=True)
    df.to_csv(path,index=False,encoding='utf-8-sig',float_format='%.12g')


def parse_page(page,spec,audit):
    words=page.extract_words(x_tolerance=1,y_tolerance=2)
    numeric=[]
    for w in words:
        t=text_normalize(w['text'])
        if re.fullmatch(r'[0-9]+|[-–−]+',t):
            numeric.append(dict(w,normalized=t,cx=(w['x0']+w['x1'])/2,cy=(w['top']+w['bottom'])/2))
    lo,hi=spec['edges'][spec['anchor']:spec['anchor']+2]
    anchors=sorted([w for w in numeric if lo<=w['cx']<hi and spec['top']<w['cy']<spec['bottom']],key=lambda w:w['cy'])
    rows=[]
    for anchor in anchors:
        cy=anchor['cy']
        label_words=sorted([w for w in words if spec['label'][0]<=w['x0']<spec['label'][1]
                            and abs((w['top']+w['bottom'])/2-(cy+spec['dy']))<spec['tol']
                            and re.search('[A-Za-z]',w['text'])],key=lambda w:w['x0'])
        label=' '.join(w['text'] for w in label_words)
        code=CODE.get(key(label))
        if code is None and spec['page']==197:
            # El Wadi El Geded wraps over two lines in the governorate column.
            wrapped=[w for w in words if spec['label'][0]<=w['x0']<spec['label'][1]
                     and abs((w['top']+w['bottom'])/2-(cy+spec['dy']))<7
                     and re.search('[A-Za-z]',w['text'])]
            label=' '.join(w['text'] for w in sorted(wrapped,key=lambda w:(round(w['top']),w['x0'])))
            code=CODE.get(key(label))
        if spec.get('skip_subtotals') and spec['page']==197 and anchor==anchors[0]:code=0;label='Total'
        if code is None:
            if spec.get('skip_subtotals'):continue
            raise ValueError(f'Unknown row label page{spec["page"]}: {label!r} at y={cy}')
        row={'governorate_id':code,'source_pdf_page':spec['page'],'source_table':spec['table'],'source_row_label':label}
        for field,lo,hi in zip(spec['fields'],spec['edges'][:-1],spec['edges'][1:]):
            candidates=[w for w in numeric if lo<=w['cx']<hi and abs(w['cy']-cy)<7]
            if len(candidates)!=1:raise ValueError((spec['page'],label,field,'expected one cell',[(w['normalized'],w['cy']) for w in candidates]))
            cell=candidates[0];s=cell['normalized'];value=None if not s.isdigit() else int(s)
            row[field]=value
            audit.append({'dataset':spec['name'],'source_pdf_page':spec['page'],'source_table':spec['table'],
                          'governorate_id':code,'source_row_label':label,'field':field,'source_text':cell['text'],
                          'normalized_text':s,'value':value,'is_source_no_data':int(value is None),
                          'x0':round(cell['x0'],3),'top':round(cell['top'],3)})
        rows.append(row)
    return rows


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('source_pdf',type=Path)
    ap.add_argument('--out',type=Path,default=Path(__file__).resolve().parents[1])
    ap.add_argument('--education-dir',type=Path,default=Path(__file__).resolve().parents[2]/'Education_Ready')
    args=ap.parse_args();src=args.source_pdf.resolve(strict=True);out=args.out.resolve()
    assert out!=src.parent and src.parent not in out.parents
    for folder in ['data','documentation']:(out/folder).mkdir(parents=True,exist_ok=True)
    checks=[];warnings=[];audit=[];raw={}
    def check(name,condition,detail=''):
        checks.append({'check':name,'passed':bool(condition),'detail':detail})
        if not condition:raise ValueError(name+': '+str(detail))
    with pdfplumber.open(src) as doc:
        check('source_page_count',len(doc.pages)==218)
        for spec in SPECS:
            rows=parse_page(doc.pages[spec['page']-1],spec,audit)
            raw.setdefault(spec['name'],[]).extend(rows)
            print('Extracted page',spec['page'],spec['name'],'rows',len(rows),flush=True)
    dims=pd.read_csv(args.education_dir/'data/dim_governorate.csv',dtype={'governorate_code':'string'})
    tables={};nationals={}
    for name,rows in raw.items():
        df=pd.DataFrame(rows)
        fields=next(s['fields'] for s in SPECS if s['name']==name)
        for col in fields:df[col]=df[col].astype('Int64')
        check(name+'_unique_geographies',df.governorate_id.is_unique)
        check(name+'_national_plus27',set(df.governorate_id)=={0,*dims.governorate_id})
        national=df[df.governorate_id.eq(0)].iloc[0]
        data=df[df.governorate_id.ne(0)].copy()
        for field in fields:
            known_sum=int(data[field].sum())
            pub=int(national[field])
            check(name+'_'+field+'_sum_known_cells',known_sum==pub,{'known_sum':known_sum,'national':pub,'missing_governorates':int(data[field].isna().sum())})
        data=data.merge(dims[['governorate_id','region_key','governorate_name_ar']],on='governorate_id',validate='one_to_one')
        data['health_year']=2024
        tables[name]=data.sort_values('governorate_id')
        nationals[name]=national
    # Workforce scope is health affairs directorates, NOT all doctors in each governorate.
    workforce=tables['directorate_workforce']
    for job in ['physicians','dentists','pharmacists','nurses']:
        workforce[job+'_total']=workforce[[job+'_female',job+'_male']].sum(axis=1,min_count=2).astype('Int64')
        check(job+'_sex_counts_complete',workforce[[job+'_female',job+'_male']].notna().all().all())
    national_expected={'government_capacity':{'hospitals':677,'beds':84225,'icu_beds':4655,'incubators':2708,'dialysis_devices':8084,'oxygen_cylinders':30819},
                       'private_hospital_capacity':{'hospitals':1153,'beds':36014,'icu_beds':5636,'incubators':3443,'oxygen_cylinders':25348},
                       'primary_care':{'primary_care_facilities_total':5206,'health_offices':326},
                       'ambulance_resources':{'ambulance_centers':1744,'ambulance_vehicles':3306}}
    benchmarks=[]
    for name,fields in national_expected.items():
        for field,expected in fields.items():
            actual=int(nationals[name][field]);check('national_reference_'+name+'_'+field,actual==expected)
            benchmarks.append({'dataset':name,'field':field,'calculated':actual,'published':expected,'source_pdf_page':21 if field in ['beds','hospitals','ambulance_centers'] else int(nationals[name]['source_pdf_page'])})
    for job,expected in [('physicians',88017),('dentists',39045),('pharmacists',75776),('nurses',175054)]:
        actual=int(workforce[job+'_total'].sum());check('directorate_staff_reference_'+job,actual==expected)
        benchmarks.append({'dataset':'directorate_workforce','field':job+'_total','calculated':actual,'published':expected,'source_pdf_page':47})
    health=dims[['governorate_id','region_key','governorate_name_ar']].copy();health['health_year']=2024
    for name,df in tables.items():
        count_cols=[c for c in df if c not in ['governorate_id','region_key','governorate_name_ar','health_year','source_pdf_page','source_table','source_row_label']]
        prefix={'government_capacity':'gov_','private_hospital_capacity':'private_reported_','directorate_workforce':'directorate_','primary_care':'phc_','ambulance_resources':''}[name]
        part=df[['governorate_id']+count_cols].rename(columns={c:prefix+c for c in count_cols})
        health=health.merge(part,on='governorate_id',validate='one_to_one')
    health['covered_hospitals_reported_sum']=health.gov_hospitals+health.private_reported_hospitals
    health['covered_beds_reported_sum']=health.gov_beds+health.private_reported_beds
    check('reported_combined_hospitals_1830',health.covered_hospitals_reported_sum.sum()==1830)
    check('reported_combined_beds_120239',health.covered_beds_reported_sum.sum()==120239)
    health['private_detail_response_caveat']='Private details:1153 respondents of1529 frame; no nonresponse adjustment made'
    health['staff_scope']='Directorates of Health Affairs only; not all medical personnel in governorate'
    health['per_capita_status']='Not calculated: governorate population denominator not yet supplied'
    tables['health_governorate_2024']=health
    context=pd.read_csv(args.education_dir/'data/education_labor_context_2024.csv')
    check('existing_context_27',len(context)==27 and context.governorate_id.is_unique)
    context=context.merge(health.drop(columns=['region_key','governorate_name_ar']),on='governorate_id',how='left',validate='one_to_one')
    check('three_domain_join_27',len(context)==27 and context.governorate_id.is_unique)
    check('all_health_governorates_matched',context.health_year.eq(2024).all())
    check('north_sinai_labor_still_missing',context.loc[context.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
    tables['development_governorate_context_2024']=context
    tables['dim_governorate']=dims
    for name,df in tables.items():emit_csv(df,out/'data'/f'{name}.csv')
    national_rows=[]
    for name,row in nationals.items():
        fields=next(s['fields'] for s in SPECS if s['name']==name)
        for field in fields:national_rows.append({'dataset':name,'field':field,'value':row[field],'health_year':2024,'source_pdf_page':int(row.source_pdf_page)})
    emit_csv(pd.DataFrame(national_rows),out/'data/national_health_source_totals.csv')
    emit_csv(pd.DataFrame(audit),out/'documentation/source_cell_audit.csv')
    emit_csv(pd.DataFrame(benchmarks),out/'documentation/benchmark_validation.csv')
    coverage=[]
    for name,df in tables.items():
        for field in df:coverage.append({'table':name,'column':field,'records':len(df),'missing_cells':int(df[field].isna().sum())})
    emit_csv(pd.DataFrame(coverage),out/'documentation/field_coverage.csv')
    emit_csv(pd.DataFrame([{'table':s['name'],'source_table':s['table'],'source_pdf_page':s['page']} for s in SPECS]),out/'documentation/extraction_scope.csv')
    dictionary=[]
    for name,df in tables.items():
        for col in df:
            description=''
            if col.startswith('directorate_') or name=='directorate_workforce':description='مديريات الشؤون الصحية فقط؛ لا يمثل إجمالي العاملين بكل قطاعات المحافظة'
            if col.startswith('gov_') or name=='government_capacity':description='نطاق القطاع الحكومي كما في جدول2؛ لا تجمع الجهات الفرعية مرة ثانية'
            if col.startswith('private_reported_') or name=='private_hospital_capacity':description='المستشفيات الخاصة المستجيبة للنشرة؛ التغطية1153 من إطار1529 وليست حصرًا مكتملا لكل الخاص'
            if col.startswith('phc_') or name=='primary_care':description='مكاتب الصحة والرعاية الأولية؛ الإجمالي والأنواع الفرعية متداخلان، لا تجمعهما معًا'
            if col in ['covered_hospitals_reported_sum','covered_beds_reported_sum']:description='مجموع الحكومي + الخاص المغطى بالجداول، وليس تقديرًا لجميع المنشآت في الإطار'
            if col=='source_pdf_page':description='الصفحة الفعلية داخل PDF بدءًا من1'
            if col=='health_year':description='سنة البيانات2024؛ إصدار النشرة يناير2026'
            common={'governorate_id':'كود المحافظة الرقمي الموحد بالمشروع',
                    'region_key':'مفتاح مشروع داخلي EGY- ثم كود المحافظة، وليس ISO',
                    'governorate_name_ar':'اسم المحافظة بالعربية',
                    'source_table':'رقم الجدول المطبوع في النشرة',
                    'source_row_label':'تسمية الصف كما استخرجت من النشرة',
                    'country_code':'كود الدولة EGY',
                    'academic_year':'عام التعليم الدراسي2023/2024، وليس السنة الميلادية2024 تمامًا'}
            if col in common:description=common[col]
            if not description:description='حقل/مؤشر من الجداول الموثقة في README_AR.md؛ راجع نطاق الجدول والأسماء الإنجليزية'
            dictionary.append({'table':name,'column':col,'dtype':str(df[col].dtype),'description_ar':description,'missing_rule':'Dash means no data in source; keep null. Do not replace with zero.'})
    emit_csv(pd.DataFrame(dictionary),out/'documentation/data_dictionary.csv')
    quality={'status':'passed','checks_passed':len(checks),'checks':checks,'table_rows':{k:len(v) for k,v in tables.items()},
             'source_file':src.name,'source_sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'source_pdf_pages':218,
             'data_year':2024,'publication_date':'2026-01','source_tables':[2,19,27,32,62],
             'null_source_cells':sum(a['is_source_no_data'] for a in audit),
             'private_response':{'frame_hospitals':1529,'responding_hospitals':1153,'published_response_pct':75.4,'source_pdf_page':11},
             'population_reference':{'national_population':106556174,'reference_date':'2024-07-01','source_pdf_page':21,'not_a_governorate_denominator':True},
             'limits':['Selected five tables/six data pages, not the entire bulletin.',
                       'Private sector details have partial response; no imputation or response inflation.',
                       'Directorate workforce is not total governorate health workforce.',
                       'Dash in source means no data; retained null even if observed values sum to national total.',
                       'No governorate per-capita indicators without population denominators.',
                       'Separate health insurance tables are not added to hospital capacities, avoiding potential overlap.',
                       'Education academic2023/24 differs from health and labor calendar2024.'],
             'source_files_modified':False}
    (out/'documentation/quality_report.json').write_text(json.dumps(quality,ensure_ascii=False,indent=2,default=str),encoding='utf-8')
    with sqlite3.connect(out/'health_and_development_2024.sqlite') as con:
        for name,df in tables.items():df.to_sql(name,con,index=False,if_exists='replace')
        pd.DataFrame(national_rows).to_sql('national_health_source_totals',con,index=False,if_exists='replace')
        for name in tables:con.execute(f'CREATE UNIQUE INDEX IF NOT EXISTS ix_{name}_gov ON {name}(governorate_id)')
        check('sqlite_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
    quality['checks']=checks;quality['checks_passed']=len(checks)
    (out/'documentation/quality_report.json').write_text(json.dumps(quality,ensure_ascii=False,indent=2,default=str),encoding='utf-8')
    print(json.dumps({'checks_passed':len(checks),'table_rows':quality['table_rows'],'null_source_cells':quality['null_source_cells']},indent=2),flush=True)


if __name__=='__main__':main()
