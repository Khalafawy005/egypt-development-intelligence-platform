"""Prepare July1 2024 governorate population and the four-domain project table.
The governorate summary on PDF page1 is extracted; district pages are not aggregated.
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

POP_FIELDS=['population_total','population_female','population_male',
            'population_rural','population_rural_female','population_rural_male',
            'population_urban','population_urban_female','population_urban_male']
GOV_ORDER=[1,2,3,4,11,12,13,14,15,16,17,18,19,21,22,23,24,25,26,27,28,29,31,32,33,34,35,0]
METRICS=[
    ('education_units_per_10k','education_units','education','المدارس والمعاهد حسب النشرة لكل10آلاف نسمة','academic2023/24','Contextual all-age population denominator; not an enrollment rate or unique-building count'),
    ('education_teachers_per_10k','teachers_total','education','المدرسون بالتعليم قبل الجامعي لكل10آلاف نسمة','academic2023/24','Contextual all-age population denominator; not pupils per teacher'),
    ('education_classes_per_10k','classes','education','الفصول بالتعليم قبل الجامعي لكل10آلاف نسمة','academic2023/24','Not class density; class density is pupils divided by classes'),
    ('gov_hospitals_per_10k','gov_hospitals','health','المستشفيات الحكومية في نطاق جدول2 لكل10آلاف نسمة','calendar2024','Source table2 coverage only'),
    ('gov_beds_per_10k','gov_beds','health','الأسرة الحكومية في نطاق جدول2 لكل10آلاف نسمة','calendar2024','Source table2 coverage only'),
    ('private_reported_hospitals_per_10k','private_reported_hospitals','health','المستشفيات الخاصة المستجيبة لكل10آلاف نسمة','calendar2024','1153 respondents from1529-frame; not complete private sector'),
    ('private_reported_beds_per_10k','private_reported_beds','health','أسرة المستشفيات الخاصة المستجيبة لكل10آلاف نسمة','calendar2024','Partial response; no response-rate inflation'),
    ('covered_hospitals_reported_per_10k','covered_hospitals_reported_sum','health','المستشفيات المغطاة بالجداول لكل10آلاف نسمة','calendar2024','Government plus responding private; not every facility in Egypt'),
    ('covered_beds_reported_per_10k','covered_beds_reported_sum','health','الأسرة المغطاة بالجداول لكل10آلاف نسمة','calendar2024','Government plus responding private; affected by source coverage and affiliation'),
    ('directorate_physicians_per_10k','directorate_physicians_total','health','أطباء مديريات الشؤون الصحية لكل10آلاف نسمة','calendar2024','Health affairs directorates only, NOT all doctors'),
    ('directorate_nurses_per_10k','directorate_nurses_total','health','تمريض مديريات الشؤون الصحية لكل10آلاف نسمة','calendar2024','Health affairs directorates only, NOT all nurses'),
    ('phc_facilities_per_10k','phc_primary_care_facilities_total','health','منشآت الرعاية الأولية حسب جدول27 لكل10آلاف نسمة','calendar2024','Published primary-care total; do not add its components again'),
    ('ambulance_centers_per_10k','ambulance_centers','health','مراكز الإسعاف لكل10آلاف نسمة','calendar2024','Regional subtotal rows excluded'),
    ('ambulance_vehicles_per_10k','ambulance_vehicles','health','مركبات الخدمة الإسعافية لكل10آلاف نسمة','calendar2024','Vehicle counts, not ambulance trips or response times'),
]


def arabic_key(s):
    s=unicodedata.normalize('NFKC',s).translate(str.maketrans({'أ':'ا','إ':'ا','آ':'ا','ى':'ي'}))
    s=re.sub(r'[\sـ\u064b-\u065f]','',s)
    # Exact extraction artifacts from this PDF's ligatures, visually checked on page1.
    aliases={'االسكندرية':'الاسكندرية','املنوفية':'المنوفية','البحرية':'البحيرة',
             'االمساعيلية':'الاسماعيلية','اجليزة':'الجيزة','املنيا':'المنيا',
             'االقصر':'الاقصر','البحراالمحر':'البحرالاحمر',
             'الوادياجلديد':'الواديالجديد','مشالسيناء':'شمالسيناء'}
    return aliases.get(s,s)


def emit_csv(df,path):
    path.parent.mkdir(parents=True,exist_ok=True)
    df.to_csv(path,index=False,encoding='utf-8-sig',float_format='%.12g')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('source_pdf',type=Path)
    ap.add_argument('--out',type=Path,default=Path(__file__).resolve().parents[1])
    ap.add_argument('--health-dir',type=Path,default=Path(__file__).resolve().parents[2]/'Health_Ready')
    args=ap.parse_args();src=args.source_pdf.resolve(strict=True);out=args.out.resolve()
    assert out!=src.parent and src.parent not in out.parents
    for folder in ['data','documentation','powerbi']:(out/folder).mkdir(parents=True,exist_ok=True)
    checks=[];audit=[]
    def check(name,condition,detail=''):
        checks.append({'check':name,'passed':bool(condition),'detail':detail})
        if not condition:raise ValueError(name+': '+str(detail))
    dims=pd.read_csv(args.health_dir/'data/dim_governorate.csv',dtype={'governorate_code':'string'})
    names=dims.set_index('governorate_id').governorate_name_ar.to_dict()
    with pdfplumber.open(src) as doc:
        page_count=len(doc.pages)
        header=doc.pages[0].extract_text() or ''
        check('reference_date_in_source','2024/7/1' in header)
        tables=doc.pages[0].extract_tables()
        check('single_population_summary_table',len(tables)==1)
        rows=tables[0][2:]
        check('27_governorates_plus_national',len(rows)==28)
        records=[]
        for code,row in zip(GOV_ORDER,rows):
            check('nine_values_plus_row_label_'+str(code),len(row)==10)
            label=unicodedata.normalize('NFKC',row[9][::-1]).strip()
            if code:check('governorate_label_'+str(code),arabic_key(label)==arabic_key(names[code]),label)
            else:check('national_label',label=='إمجاىل اجلمهورية')
            values=[]
            for field,raw in zip(POP_FIELDS,row[:9]):
                check('integer_'+str(code)+'_'+field,bool(re.fullmatch('[0-9]+',raw or '')))
                value=int(raw);values.append(value)
                audit.append({'source_pdf_page':1,'governorate_id':code,'source_row_label':label,'field':field,'source_text':raw,'value':value})
            record=dict(zip(POP_FIELDS,values));record.update(governorate_id=code,source_row_label=label)
            records.append(record)
    allpop=pd.DataFrame(records)
    for prefix in ['', '_urban','_rural']:
        total='population_total' if not prefix else 'population'+prefix
        male='population'+prefix+'_male';female='population'+prefix+'_female'
        check(total+'_gender_identity',allpop[total].eq(allpop[male]+allpop[female]).all())
    for suffix in ['', '_female','_male']:
        total='population_total' if not suffix else 'population'+suffix
        check('residence_identity'+suffix,allpop[total].eq(allpop['population_urban'+suffix]+allpop['population_rural'+suffix]).all())
    national=allpop[allpop.governorate_id.eq(0)].copy()
    pop=allpop[allpop.governorate_id.ne(0)].copy()
    for field in POP_FIELDS:check('national_sum_'+field,pop[field].sum()==national[field].iloc[0])
    check('national_106556174',int(national.population_total.iloc[0])==106556174)
    check('positive_governorate_population',pop.population_total.gt(0).all())
    pop=pop.merge(dims[['governorate_id','region_key','governorate_name_ar']],on='governorate_id',validate='one_to_one')
    for frame in [pop,national]:
        frame['population_reference_date']='2024-07-01';frame['population_year']=2024
        frame['population_scope']='Estimated population inside Egypt, all ages'
        frame['source_pdf_page']=1
    pop['population_urban_pct']=100*pop.population_urban/pop.population_total
    pop['population_female_pct']=100*pop.population_female/pop.population_total
    long=[]
    for _,r in pop.iterrows():
        for residence in ['urban','rural']:
            for sex in ['male','female']:
                long.append({'governorate_id':r.governorate_id,'region_key':r.region_key,
                             'residence':residence,'sex':sex,'population':r[f'population_{residence}_{sex}'],
                             'population_reference_date':'2024-07-01','population_year':2024})
    long=pd.DataFrame(long)
    check('108_disjoint_population_cells',len(long)==108 and long.population.sum()==106556174)
    prior=pd.read_csv(args.health_dir/'data/development_governorate_context_2024.csv')
    check('prior27_unique_governorates',len(prior)==27 and prior.governorate_id.is_unique)
    select=['governorate_id']+POP_FIELDS+['population_reference_date','population_year','population_scope','population_urban_pct','population_female_pct']
    master=prior.merge(pop[select],on='governorate_id',how='left',validate='one_to_one')
    check('four_domain_join_27',len(master)==27 and master.governorate_id.is_unique)
    check('all_population_joined',master.population_total.notna().all())
    catalog=[]
    for output,numerator,domain,label,period,scope in METRICS:
        check('complete_nonnegative_numerator_'+numerator,master[numerator].notna().all() and master[numerator].ge(0).all())
        master[output]=10000*master[numerator]/master.population_total
        catalog.append({'indicator':output,'numerator':numerator,'denominator':'population_total','multiplier':10000,
                        'domain':domain,'label_ar':label,'numerator_period':period,'denominator_date':'2024-07-01','scope_caveat':scope})
    master['per_capita_status']='Calculated using official governorate population on2024-07-01; source scope limitations retained'
    master['population_is_labor_denominator']=0
    # Preserve survey labor-force denominators; the resident population includes all ages.
    for col in [c for c in prior if c.startswith('labor_')]:
        a=prior.set_index('governorate_id')[col].sort_index();b=master.set_index('governorate_id')[col].sort_index()
        check('labor_field_unchanged_'+col,np.allclose(a,b,equal_nan=True))
    check('north_sinai_labor_missing_preserved',master.loc[master.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
    check('academic_year_not_rewritten',set(master.academic_year)=={'2023/2024'})
    health_report=json.loads((args.health_dir/'documentation/quality_report.json').read_text(encoding='utf-8'))
    check('health_denominator_reference_matches',health_report['population_reference']['national_population']==106556174 and health_report['population_reference']['reference_date']=='2024-07-01')
    nation_rates=[]
    for metric in catalog:
        numerator=master[metric['numerator']].sum();value=10000*numerator/master.population_total.sum()
        nation_rates.append({'indicator':metric['indicator'],'label_ar':metric['label_ar'],'numerator_sum':numerator,
                             'population_total':106556174,'value':value,'unit':'per10000 residents, all ages',
                             'population_reference_date':'2024-07-01','scope_caveat':metric['scope_caveat']})
    nr=pd.DataFrame(nation_rates)
    bed_rate=float(nr.set_index('indicator').loc['covered_beds_reported_per_10k','value'])
    check('reported_bed_rate_matches_published_11_3_rounding',abs(bed_rate-11.3)<=.051,{'calculated':bed_rate,'published':11.3,'source_health_pdf_page':21})
    tables={'population_governorate_2024':pop,'population_by_residence_sex_2024':long,
            'population_national_2024':national,'development_governorate_master_2024':master,
            'national_service_indicators_2024':nr,'indicator_catalog':pd.DataFrame(catalog),'dim_governorate':dims}
    for name,frame in tables.items():emit_csv(frame,out/'data'/f'{name}.csv')
    emit_csv(pd.DataFrame(audit),out/'documentation/source_cell_audit.csv')
    dictionary=[]
    descriptions={
        'population_total':'إجمالي السكان بالداخل لكل الأعمار؛ ليس السكان15+ أو قوة العمل',
        'population_male':'الذكور لكل الأعمار','population_female':'الإناث لكل الأعمار',
        'population_urban':'سكان الحضر لكل الأعمار','population_rural':'سكان الريف لكل الأعمار',
        'population_reference_date':'تاريخ تقدير السكان1يوليو2024؛ ليس1يناير أو متوسط ربع',
        'population_year':'سنة التقدير2024','population_urban_pct':'سكان الحضر ÷ إجمالي سكان المحافظة ×100',
        'population_female_pct':'الإناث ÷ إجمالي سكان المحافظة ×100',
        'population_is_labor_denominator':'دائمًا0: لا يعاد حساب البطالة أو المشاركة باستخدام سكان كل الأعمار',
        'per_capita_status':'حالة حساب معدلات الخدمات بمقامات سكان المحافظات الرسمية',
    }
    for metric in catalog:descriptions[metric['indicator']]=metric['label_ar']+'؛ '+metric['scope_caveat']
    prior_dict=pd.read_csv(args.health_dir/'documentation/data_dictionary.csv',keep_default_na=False)
    prior_desc=prior_dict[prior_dict.table.eq('development_governorate_context_2024')].set_index('column').description_ar.to_dict()
    for name,frame in tables.items():
        for col in frame:
            description=descriptions.get(col,prior_desc.get(col,''))
            if not description and col.startswith('population_'):description='عدد سكان الفئة المحددة باسم العمود في1يوليو2024؛ المصدر صفحة1'
            dictionary.append({'table':name,'column':col,'dtype':str(frame[col].dtype),
                               'description_ar':description or 'مفتاح أو وصف موثق فيREADME_AR.md وقاموس المؤشرات',
                               'aggregation':'Recompute ratios from sums; never sum governorate rates.' if col.endswith(('_pct','_10k')) else 'See source scope and row grain.'})
    emit_csv(pd.DataFrame(dictionary),out/'documentation/data_dictionary.csv')
    with sqlite3.connect(out/'egypt_development_master_2024.sqlite') as con:
        for name,frame in tables.items():frame.to_sql(name,con,index=False,if_exists='replace')
        for name in ['population_governorate_2024','development_governorate_master_2024','dim_governorate']:
            con.execute(f'CREATE UNIQUE INDEX IF NOT EXISTS ix_{name}_gov ON {name}(governorate_id)')
        check('sqlite_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
    result={'status':'passed','checks_passed':len(checks),'checks':checks,'table_rows':{k:len(v) for k,v in tables.items()},
            'source_file':src.name,'source_sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'source_pages':page_count,
            'extracted_page':1,'scope':'Governorate summary only; district pages2-123 are not converted or summed.',
            'population_reference_date':'2024-07-01','national_population':106556174,
            'derived_service_metrics':len(catalog),'source_files_modified':False,
            'limits':['No population age bands; cannot calculate age-specific enrollment rates.',
                      'Private hospital details cover responders only; directorate staff is not all staff.',
                      'Education academic2023/24 versus population July2024 is contextual alignment.',
                      'North Sinai lacks supplied labor-force data and remains null.',
                      'No crude district totals are summed due to repeated hierarchical totals.',
                      'Source survey labor denominators and weights remain unchanged.']}
    (out/'documentation/quality_report.json').write_text(json.dumps(result,ensure_ascii=False,indent=2,default=str),encoding='utf-8')
    print(json.dumps({'checks_passed':len(checks),'master_shape':list(master.shape),'population':106556174,'reported_beds_per10000':bed_rate},indent=2),flush=True)


if __name__=='__main__':main()
