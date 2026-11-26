"""Build a reproducible CAPMAS LFS 2024 project package, preserving all observations.

Usage: python scripts/build_dataset.py path/to/member_info_2024_last.sav --out .
Dependencies: pandas, numpy, pyreadstat. CSV and SQLite outputs need no paid software.
"""
from pathlib import Path
import argparse
import csv
import hashlib
import json
import sqlite3
import sys
import time

import numpy as np
import pandas as pd
import pyreadstat

GOV_SOURCE = 'https://metadata.capmas.gov.eg/ar/index.php/catalog/1917/variable/F2/V10?name=GOV_CODE'
CATALOG = 'https://metadata.capmas.gov.eg/ar/index.php/catalog/1927'
GOVS = {
    1: ('Cairo','القاهرة'), 2: ('Alexandria','الإسكندرية'), 3: ('Port Said','بورسعيد'),
    4: ('Suez','السويس'), 11: ('Damietta','دمياط'), 12: ('Dakahlia','الدقهلية'),
    13: ('Sharqia','الشرقية'), 14: ('Qalyubia','القليوبية'), 15: ('Kafr El Sheikh','كفر الشيخ'),
    16: ('Gharbia','الغربية'), 17: ('Monufia','المنوفية'), 18: ('Beheira','البحيرة'),
    19: ('Ismailia','الإسماعيلية'), 21: ('Giza','الجيزة'), 22: ('Beni Suef','بني سويف'),
    23: ('Fayoum','الفيوم'), 24: ('Minya','المنيا'), 25: ('Assiut','أسيوط'),
    26: ('Sohag','سوهاج'), 27: ('Qena','قنا'), 28: ('Aswan','أسوان'), 29: ('Luxor','الأقصر'),
    31: ('Red Sea','البحر الأحمر'), 32: ('New Valley','الوادي الجديد'), 33: ('Matrouh','مطروح'),
    34: ('North Sinai','شمال سيناء'), 35: ('South Sinai','جنوب سيناء'),
}
EDU = {
    1: ('Below reporting age','أقل من سن الإبلاغ عن الحالة التعليمية'),
    2: ('Illiterate','أمي'), 3: ('Literacy certificate','شهادة محو أمية'),
    4: ('Reads and writes','يقرأ ويكتب'), 5: ('Reads only','يقرأ فقط'), 6: ('Writes only','يكتب فقط'),
    7: ('Primary','ابتدائي'), 8: ('Preparatory','إعدادي'), 9: ('General secondary','ثانوية عامة'),
    10: ('Al-Azhar secondary','ثانوية أزهرية'), 11: ('International secondary','ثانوي دولي'),
    12: ('Technical secondary','ثانوي فني'), 13: ('Post-secondary below university','فوق المتوسط وأقل من الجامعي'),
    14: ('University','مؤهل جامعي'), 15: ('Postgraduate','مؤهل فوق جامعي'), 16: ('Other education','تعليم آخر'),
}
STATUS = {1:('Employed','مشتغل'),2:('Unemployed','متعطل'),3:('Outside labor force','خارج قوة العمل'),4:('Outside manpower - source classification','خارج القوة البشرية حسب تصنيف المصدر')}
SEX = {1:('Male','ذكر'),2:('Female','أنثى')}
RESIDENCE = {1:('Urban','حضر'),2:('Rural','ريف')}
EMP_TYPE = {1:('Employee for pay','يعمل لدى الغير بأجر'),2:('Employer','صاحب عمل يستخدم آخرين'),3:('Own-account worker','يعمل لحسابه ولا يستخدم أحدًا'),4:('Paid apprentice','متدرب بأجر أو أجر رمزي'),5:('Unpaid family worker','يعمل في مشروع أسري بدون أجر')}
SECTOR = {1:('Government','حكومي'),2:('Public / public business','عام أو أعمال عام'),3:('Private','خاص'),4:('Cooperative','تعاونيات'),5:('NGO / civil association','جمعيات أهلية وما شابهها'),96:('Other','أخرى')}
MARITAL = {1:('Never married','لم يتزوج أبدًا'),2:('Marriage contract signed','عقد قران'),3:('Married','متزوج'),4:('Divorced','مطلق'),5:('Widowed','أرمل'),6:('Separated','منفصل أو مهجور'),7:('Under 18 - source code','أقل من 18 سنة حسب المصدر')}
PAY_PERIOD = {1:('Day','يوم'),2:('Week','أسبوع'),3:('Month','شهر')}
CONTRACT = {1:('Indefinite contract','عقد غير محدد المدة'),2:('No contract','لا يوجد عقد'),3:('Fixed-term contract','عقد محدد المدة')}
NATURE = {1:('Permanent','دائم'),2:('Temporary','مؤقت'),3:('Seasonal','موسمي'),4:('Intermittent / casual','متقطع أو عارض')}
DIFFICULTY = {1:('Some difficulty','صعوبة بسيطة'),2:('A lot of difficulty','صعوبة كبيرة'),3:('Cannot do at all','صعوبة مطلقة'),4:('No difficulty','لا يوجد صعوبة')}
SMOKING = {1:('Daily','يومي'),2:('Less than daily','أقل من يومي'),3:('Does not smoke','لا يدخن على الإطلاق')}
YES_NO = {1:('Yes','نعم'),2:('No','لا')}
ENROLLMENT = {1:('Never enrolled','لم يلتحق مطلقًا'),2:('Dropped out','التحق وتسرب'),3:('Did not complete','التحق ولم يكمل'),4:('Currently enrolled','ملتحق حاليًا'),5:('Completed studies','خريج أنهى الدراسة')}
EDU_GROUPS = {0:('Not applicable under 6','غير منطبق: أقل من 6 سنوات'),1:('Below reporting age','أقل من سن الإبلاغ'),2:('No formal qualification','بدون مؤهل رسمي'),3:('Basic education','تعليم أساسي'),4:('Secondary education','تعليم ثانوي'),5:('Post-secondary below university','فوق المتوسط'),6:('University and above','جامعي فأعلى'),7:('Other education','تعليم آخر')}
AGE_LABELS = ['0-5','6-14','15-19','20-24','25-29','30-39','40-49','50-59','60-64','65+']
CODE_MAPS = {'sex':SEX,'residence':RESIDENCE,'education':EDU,'education_group':EDU_GROUPS,'employment_status':STATUS,'employment_type':EMP_TYPE,'sector':SECTOR,'marital':MARITAL,'pay_period':PAY_PERIOD,'contract':CONTRACT,'job_nature':NATURE,'difficulty':DIFFICULTY,'smoking':SMOKING,'yes_no':YES_NO,'enrollment':ENROLLMENT}

SOURCE_FIELDS = {
    'CURRENT_YEAR':'year','QUARTER':'quarter','GOV_CODE':'governorate_id','UR_CODE':'residence_code',
    'GENDER_CODE':'sex_code','AGE':'age','EDUCATION_JOIN_CODE':'enrollment_code','EDU_CODE':'education_code',
    'MARITAL_CODE':'marital_code','EMP_CODE':'employment_status_code','ORIGINAL':'weight_annual',
    'ORIGINAL_QUARTER':'weight_quarter','NORMAL':'weight_normalized_source',
    'LABOR_FORCE_CODE':'employment_type_code','SECTOR_CODE_1':'sector_code','HOUR_NO':'main_hours_week',
    'INSURANCE_CODE':'social_insurance_code','INSURANCE_HEALTH_CODE':'job_health_insurance_code',
    'VACATIONS_CODE':'paid_leave_code','VACATIONS_ILLNESS_CODE':'paid_sick_leave_code',
    'INDEMNITY_CODE':'end_service_compensation_code','WORK_NATURE_CODE':'job_nature_code',
    'CONTRACT_CODE':'contract_code','EXCHANGE_PERIOD_CODE':'pay_period_code','SALARY':'reported_earnings_egp',
    'WORK_SECOND_CODE':'second_job_code','SECOND_HOUR_NO':'second_hours_week',
    'EXCH_PERIOD_SCND_CD':'second_pay_period_code','NET_SALARY_SECOND':'second_reported_earnings_egp',
    'EVER_WORK_CODE_1':'previously_worked_code','STOP_WORK_MONTH':'reported_unemployment_months',
    'TRAINING_COURSE_CODE':'training_past12months_code','SIGHT_CODE':'vision_difficulty_code',
    'HEARING_CODE':'hearing_difficulty_code','MEMORY_CODE':'memory_difficulty_code',
    'WALKING_CODE':'walking_difficulty_code','SELFCARE_CODE':'selfcare_difficulty_code',
    'UNDERSTANDING_CODE':'communication_difficulty_code','CURRENTLY_SMOKING_CODE':'smoking_code',
    'DIFFICULTIES':'difficulty_gate_code_unverified','HOUR_SECOND_NO':'source_total_hours_week_q4',
    'ADD_HOUR_NO':'source_total_hours_alt_week_q4',
}
FLAGS = ['EMP_CODE_1','EMP_CODE_2','EMP_CODE_3','EMP_CODE_4']
OTHER = ['WORK_LAST_WEEK_CODE','PAID_WORK_CODE','ABSENT_DURATION','Q_204_A','WORK_PLACE_CODE',
         'DESIRE_WORK_CODE','START_WORK_CODE','NO_DESIRE_CODE','SEARCH_WORK_CODE','WORK_CODE','STUDY_YEAR_NO']
RAW_CODES = ['JOB_TARMEZ_CODE','ACT_TARMEZ_CODE']
NUMERIC_SOURCES = list(SOURCE_FIELDS)+FLAGS+OTHER
SELECTED = NUMERIC_SOURCES+RAW_CODES+['RESPONSEID']
SUSPECT_PAY = [8888,8889,9998,9999,88888,88889,99996,99998,99999]


def emit_csv(df, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(path,index=False,encoding='utf-8-sig',float_format='%.12g')


def numeric(series):
    return pd.to_numeric(series.astype('string').str.strip().replace('',pd.NA),errors='coerce')


def read_source(args):
    audit = {'blank_source_cells':{},'non_numeric_source_cells':{},'source_id_duplicates':0}
    _, meta = pyreadstat.read_sav(str(args.source),metadataonly=True,user_missing=True)
    audit['metadata_rows'] = meta.number_rows
    audit['metadata_columns'] = meta.number_columns
    audit['source_variable_labels'] = meta.column_names_to_labels
    if args.cache:
        source_frame = pd.read_pickle(args.cache)
        extra = pd.read_pickle(args.extra_cache)
        for col in extra: source_frame[col] = extra[col]
        pieces = (source_frame.iloc[start:start+50000] for start in range(0,len(source_frame),50000))
    else:
        pieces = (chunk for chunk,_ in pyreadstat.read_file_in_chunks(
            pyreadstat.read_sav,str(args.source),chunksize=50000,usecols=SELECTED,user_missing=True))
    seen_ids = set()
    cleaned = []
    offset = 0
    for raw in pieces:
        part = pd.DataFrame(index=raw.index)
        for col in NUMERIC_SOURCES:
            text = raw[col].astype('string').str.strip()
            blank = text.isna() | text.eq('')
            values = pd.to_numeric(text.mask(blank),errors='coerce')
            audit['blank_source_cells'][col] = audit['blank_source_cells'].get(col,0)+int(blank.sum())
            audit['non_numeric_source_cells'][col] = audit['non_numeric_source_cells'].get(col,0)+int((~blank & values.isna()).sum())
            if col.startswith('ORIGINAL') or col == 'NORMAL' or col in ['SALARY','NET_SALARY_SECOND']:
                part[col] = values.astype('float64')
            else:
                # All selected non-money numeric source fields are integers; do not silently round.
                fractional = values.notna() & values.mod(1).ne(0)
                if fractional.any(): raise ValueError(f'Unexpected fractional values in {col}')
                part[col] = values.astype('Int32')
        for col in RAW_CODES:
            part[col] = raw[col].astype('string').str.strip().replace('',pd.NA)
        for value in raw.RESPONSEID:
            digest = hashlib.sha256(str(value).encode('utf-8')).digest()
            audit['source_id_duplicates'] += int(digest in seen_ids)
            seen_ids.add(digest)
        part['observation_id'] = np.arange(offset+1,offset+len(part)+1,dtype='int32')
        offset += len(part)
        cleaned.append(part.reset_index(drop=True))
        print(f'Prepared {offset:,} observations',flush=True)
    return pd.concat(cleaned,ignore_index=True),audit


def map_label(s,domain,lang=0):
    return s.map({k:v[lang] for k,v in CODE_MAPS[domain].items()})


def build_tables(x):
    d = x[list(SOURCE_FIELDS)].rename(columns=SOURCE_FIELDS).copy()
    d.insert(0,'observation_id',x.observation_id)
    d['country_code'] = 'EGY'
    d['period_key'] = d.year*10+d.quarter
    d['governorate_code'] = d.governorate_id.astype('string').str.zfill(2)
    d['region_key'] = 'EGY-'+d.governorate_code
    d['governorate_name_ar'] = d.governorate_id.map({k:v[1] for k,v in GOVS.items()})
    d['sex'] = map_label(d.sex_code,'sex')
    d['residence'] = map_label(d.residence_code,'residence')
    d['employment_status'] = map_label(d.employment_status_code,'employment_status')
    d['education_level_ar'] = map_label(d.education_code,'education',1)
    d['education_group_code'] = d.education_code.map({1:1,**dict.fromkeys(range(2,7),2),7:3,8:3,**dict.fromkeys(range(9,13),4),13:5,14:6,15:6,16:7}).astype('Int32')
    d.loc[d.age.lt(6),'education_group_code'] = 0
    d['education_group'] = map_label(d.education_group_code,'education_group')
    d['age_group_code'] = pd.cut(d.age,[-1,5,14,19,24,29,39,49,59,64,150],labels=False).astype('Int32')+1
    d['age_group'] = d.age_group_code.map(dict(enumerate(AGE_LABELS,1)))
    d['is_age_15plus'] = d.age.ge(15).astype('int8')
    d['is_youth_15_29'] = d.age.between(15,29).astype('int8')
    d['is_employed_15plus'] = (d.age.ge(15)&d.employment_status_code.eq(1)).astype('int8')
    d['is_unemployed_15plus'] = (d.age.ge(15)&d.employment_status_code.eq(2)).astype('int8')
    d['is_labor_force_15plus'] = (d.age.ge(15)&d.employment_status_code.isin([1,2])).astype('int8')
    d['is_outside_labor_force_15plus'] = (d.age.ge(15)&d.employment_status_code.isin([3,4])).astype('int8')
    d['is_q4_module_period'] = d.quarter.eq(4).astype('int8')
    d['education_applicable_age6plus'] = d.age.ge(6).astype('int8')
    core_cols = ['observation_id','country_code','year','quarter','period_key','governorate_id','governorate_code',
        'region_key','governorate_name_ar','residence_code','residence','sex_code','sex','age','age_group_code',
        'age_group','education_code','education_level_ar','education_group_code','education_group','enrollment_code',
        'marital_code','employment_status_code','employment_status','is_age_15plus','is_youth_15_29',
        'is_employed_15plus','is_unemployed_15plus','is_labor_force_15plus','is_outside_labor_force_15plus',
        'weight_annual','weight_quarter','weight_normalized_source','is_q4_module_period','education_applicable_age6plus']
    core = d[core_cols].copy()
    job_cols = ['observation_id','period_key','employment_type_code','sector_code','main_hours_week',
        'social_insurance_code','job_health_insurance_code','paid_leave_code','paid_sick_leave_code',
        'end_service_compensation_code','job_nature_code','contract_code','pay_period_code','reported_earnings_egp',
        'second_job_code','second_hours_week','second_pay_period_code','second_reported_earnings_egp']
    job = d.loc[d.employment_status_code.eq(1),job_cols].copy()
    job['employment_type'] = map_label(job.employment_type_code,'employment_type')
    job['sector'] = map_label(job.sector_code,'sector')
    job['occupation_code_source'] = x.loc[job.index,'JOB_TARMEZ_CODE']
    job['activity_code_source_unverified'] = x.loc[job.index,'ACT_TARMEZ_CODE']
    job['earnings_needs_review'] = job.reported_earnings_egp.isin(SUSPECT_PAY).astype('int8')
    job['second_earnings_needs_review'] = job.second_reported_earnings_egp.isin(SUSPECT_PAY).astype('int8')
    job['monthly_reported_earnings_egp'] = job.reported_earnings_egp.where(job.pay_period_code.eq(3)&job.earnings_needs_review.eq(0))
    job['monthly_earnings_eligible_15plus'] = (job.monthly_reported_earnings_egp.notna()&d.loc[job.index,'age'].ge(15)).astype('int8')
    secondary = job.second_hours_week.where(job.second_job_code.eq(1),0)
    job['total_hours_week_derived'] = job.main_hours_week+secondary
    job['hours_out_of_range'] = (~job.main_hours_week.between(0,168)|~job.total_hours_week_derived.between(0,168)).astype('int8')
    unemployed = d.loc[d.employment_status_code.eq(2),['observation_id','period_key','previously_worked_code','reported_unemployment_months']].copy()
    unemployed['duration_needs_review'] = unemployed.reported_unemployment_months.isin([99]).astype('int8')
    q4cols = ['observation_id','period_key','training_past12months_code','smoking_code','difficulty_gate_code_unverified',
        'vision_difficulty_code','hearing_difficulty_code','memory_difficulty_code','walking_difficulty_code',
        'selfcare_difficulty_code','communication_difficulty_code','source_total_hours_week_q4','source_total_hours_alt_week_q4']
    q4 = d.loc[d.quarter.eq(4),q4cols].copy()
    q4['training_age10plus_eligible'] = d.loc[q4.index,'age'].ge(10).astype('int8')
    q4['smoking_age15plus_eligible'] = d.loc[q4.index,'age'].ge(15).astype('int8')
    q4['difficulty_age6plus_eligible'] = d.loc[q4.index,'age'].ge(6).astype('int8')
    q4['difficulty_any_domain_recorded'] = q4[[c for c in q4 if c.endswith('_difficulty_code')]].notna().any(axis=1).astype('int8')
    return d,{'labor_force_clean':core,'job_details':job,'unemployment_details':unemployed,'q4_modules':q4}


def indicators(d,keys,quarterly):
    t=d[['year','quarter','period_key','governorate_id','sex_code','residence_code','education_code','education_group_code','age_group_code']].copy()
    w=d.weight_quarter if quarterly else d.weight_annual
    t['records_all_ages']=1
    t['records_age15plus']=d.is_age_15plus
    t['records_employed_15plus']=d.is_employed_15plus
    t['records_unemployed_15plus']=d.is_unemployed_15plus
    t['records_labor_force_15plus']=d.is_labor_force_15plus
    for label,flag in [('population_15plus','is_age_15plus'),('employed_15plus','is_employed_15plus'),('unemployed_15plus','is_unemployed_15plus'),('labor_force_15plus','is_labor_force_15plus'),('outside_labor_force_15plus','is_outside_labor_force_15plus')]:
        t[label]=w*d[flag]
    t['population_all_ages_survey_estimate']=w
    t['sum_weight_sq_labor_force']=(w*d.is_labor_force_15plus)**2
    measures=[c for c in t if c.startswith(('records_','population_','employed_','unemployed_','labor_force_','outside_','sum_weight_'))]
    out=t.groupby(keys,dropna=False,observed=True)[measures].sum().reset_index()
    out['unemployment_rate_pct']=100*out.unemployed_15plus/out.labor_force_15plus.replace(0,np.nan)
    out['participation_rate_pct']=100*out.labor_force_15plus/out.population_15plus.replace(0,np.nan)
    out['employment_to_population_pct']=100*out.employed_15plus/out.population_15plus.replace(0,np.nan)
    out['low_labor_force_sample_flag']=out.records_labor_force_15plus.lt(30).astype('int8')
    out['kish_effective_n_labor_force']=out.labor_force_15plus**2/out.sum_weight_sq_labor_force.replace(0,np.nan)
    out=out.drop(columns='sum_weight_sq_labor_force')
    if 'governorate_id' in out: out['governorate_name_ar']=out.governorate_id.map({k:v[1] for k,v in GOVS.items()})
    if 'sex_code' in out: out['sex']=map_label(out.sex_code,'sex')
    if 'residence_code' in out: out['residence']=map_label(out.residence_code,'residence')
    if 'education_code' in out: out['education_level_ar']=map_label(out.education_code,'education',1)
    if 'education_group_code' in out: out['education_group']=map_label(out.education_group_code,'education_group')
    if 'age_group_code' in out: out['age_group']=out.age_group_code.map(dict(enumerate(AGE_LABELS,1)))
    return out


def dimensions(d):
    gov=pd.DataFrame([{'governorate_id':k,'governorate_code':f'{k:02d}','region_key':f'EGY-{k:02d}','governorate_name_en':v[0],'governorate_name_ar':v[1],'has_source_records':int(d.governorate_id.eq(k).any())} for k,v in GOVS.items()])
    periods=d[['period_key','year','quarter']].drop_duplicates().sort_values('period_key')
    periods['quarter_label']=periods.year.astype(str)+' Q'+periods.quarter.astype(str)
    periods['quarter_start']=pd.to_datetime(dict(year=periods.year.astype(int),month=(periods.quarter.astype(int)-1)*3+1,day=1)).dt.strftime('%Y-%m-%d')
    dims={'dim_governorate':gov,'dim_period':periods,'dim_age_group':pd.DataFrame({'age_group_code':range(1,11),'age_group':AGE_LABELS})}
    names={'sex':'sex_code','residence':'residence_code','education':'education_code','education_group':'education_group_code','employment_status':'employment_status_code'}
    for domain,key in names.items():
        dims['dim_'+domain]=pd.DataFrame([{key:k,'label_en':v[0],'label_ar':v[1]} for k,v in CODE_MAPS[domain].items()])
    return dims


def benchmark_validation(aggregates,d):
    rows=[]
    def add(name,value,official,tol,source='press_arbic.pdf'):
        delta=float(value)-official
        rows.append({'metric':name,'calculated':float(value),'published':official,'absolute_difference':abs(delta),'tolerance':tol,'passed':int(abs(delta)<=tol),'source':source,'interpretation':'Approximate benchmark agreement; not proof of design-based inference validity.'})
    n=aggregates['national_annual'].iloc[0]
    for metric,target in [('labor_force_15plus',32041000),('employed_15plus',29928000),('unemployed_15plus',2113000)]: add(metric,n[metric],target,1500)
    add('unemployment_rate_pct',n.unemployment_rate_pct,6.6,.051)
    add('participation_rate_pct',n.participation_rate_pct,44.2,.051)
    for code,ur,pr in [(1,4.2,70.3),(2,17.1,16.9)]:
        r=aggregates['sex_annual'].set_index('sex_code').loc[code]
        add(f'sex_{code}_unemployment_rate_pct',r.unemployment_rate_pct,ur,.051)
        add(f'sex_{code}_participation_rate_pct',r.participation_rate_pct,pr,.051)
    for code,ur in [(1,9.6),(2,4.2)]:
        r=aggregates['residence_annual'].set_index('residence_code').loc[code]
        add(f'residence_{code}_unemployment_rate_pct',r.unemployment_rate_pct,ur,.051)
    y=d[d.is_youth_15_29.eq(1)]
    add('youth15_29_unemployment_rate_pct',100*(y.weight_annual*y.is_unemployed_15plus).sum()/(y.weight_annual*y.is_labor_force_15plus).sum(),14.9,.051)
    q=aggregates['national_quarterly'].set_index('quarter').loc[4]
    qsrc='https://www.capmas.gov.eg/Admin/News/PressRelease/20253484646_البطالة%20الربع%20الرابع%202024.pdf'
    add('q4_unemployment_rate_pct',q.unemployment_rate_pct,6.4,.051,qsrc)
    add('q4_labor_force_15plus',q.labor_force_15plus,33124000,1500,qsrc)
    return pd.DataFrame(rows)


def quality_checks(x,d,tables,aggregates,benchmarks,audit):
    checks=[]
    def add(name,passed,detail): checks.append({'check':name,'passed':bool(passed),'detail':detail})
    add('metadata_row_count',len(d)==audit['metadata_rows'],len(d))
    add('unique_source_individual_id',audit['source_id_duplicates']==0,audit['source_id_duplicates'])
    add('all_numeric_fields_parse',sum(audit['non_numeric_source_cells'].values())==0,audit['non_numeric_source_cells'])
    add('age_range',d.age.between(0,110).all(),[int(d.age.min()),int(d.age.max())])
    for c,allowed in [('sex_code',SEX),('residence_code',RESIDENCE),('education_code',EDU),('employment_status_code',STATUS),('governorate_id',GOVS)]:
        add('known_codes_'+c,d[c].dropna().isin(allowed).all(),int((~d[c].dropna().isin(allowed)).sum()))
    add('positive_weights',d[['weight_annual','weight_quarter']].gt(0).all().all(),'all observations')
    add('quarter_weight_equals_four_annual',np.allclose(d.weight_quarter,4*d.weight_annual,rtol=0,atol=1e-8),float((d.weight_quarter-4*d.weight_annual).abs().max()))
    for k in range(1,5):
        source_flag=x[f'EMP_CODE_{k}'].eq(1).fillna(False)
        status_flag=x.EMP_CODE.eq(k).fillna(False)
        mismatches=int((source_flag!=status_flag).sum())
        add(f'status_matches_source_indicator_{k}',mismatches==0,mismatches)
    for name,g in aggregates.items():
        add('employment_identity_'+name,np.allclose(g.labor_force_15plus,g.employed_15plus+g.unemployed_15plus,atol=1e-6),'weighted LF = employed + unemployed')
        add('population_identity_'+name,np.allclose(g.population_15plus,g.labor_force_15plus+g.outside_labor_force_15plus,atol=1e-6),'age15+ population = LF + outside LF')
    add('annual_equals_average_quarters',np.isclose(aggregates['national_annual'].labor_force_15plus.iloc[0],aggregates['national_quarterly'].labor_force_15plus.mean()),'annual weights verified')
    add('benchmark_agreement',benchmarks.passed.eq(1).all(),{'passed':int(benchmarks.passed.sum()),'total':len(benchmarks)})
    for name in ['job_details','unemployment_details','q4_modules']:
        add('unique_observation_'+name,tables[name].observation_id.is_unique,len(tables[name]))
    add('no_direct_identifiers',not {'NAME_PERSON_FAMILY','RESPONSEID','PARENTRESPONSEID','EST_NAME'} & set().union(*(set(v.columns) for v in tables.values())),'names and original identifiers excluded')
    return checks


def build_dictionary(tables,dimensions,aggregates,audit,out):
    reverse={v:k for k,v in SOURCE_FIELDS.items()}
    special={
        'observation_id':'معرف تسلسلي لسجل العينة فقط؛ ليس معرف شخص ثابت عبر الزمن',
        'period_key':'مفتاح الربط الزمني: السنة × 10 + الربع',
        'region_key':'مفتاح مشروع داخلي: EGY- ثم كود المحافظة من رقمين؛ ليس ISO',
        'weight_annual':'وزن ORIGINAL لحساب متوسطات وتقديرات السنة المجمعة؛ لا يستخدم منفردًا لربع',
        'weight_quarter':'وزن ORIGINAL_QUARTER لحساب تقديرات الربع؛ مجموع أربعة أرباع ليس عدد سكان سنويًا',
        'weight_normalized_source':'NORMAL كما ورد؛ محفوظ للتتبع وليس وزن تقدير السكان المستخدم',
        'monthly_reported_earnings_egp':'الأجر أو الربح المبلغ عنه إذا كانت فترة الصرف شهرًا فقط وبعد استبعاد القيم النمطية المعلّمة للمراجعة؛ ليس تحويلًا لليومي أو الأسبوعي',
        'earnings_needs_review':'1 لقيم مرشحة للترميز الخاص أو الخطأ؛ تصنيف احترازي وليس إثباتًا أن القيمة مفقودة',
        'duration_needs_review':'1 إذا كانت مدة التعطل 99 شهرًا؛ القيمة محفوظة وتحتاج توثيقًا',
        'activity_code_source_unverified':'ACT_TARMEZ_CODE محفوظ كنص؛ وصف المصدر ملتبس بين نشاط رئيسي وثانوي؛ لا يفك ترميزه تخمينًا',
        'difficulty_gate_code_unverified':'DIFFICULTIES كما ورد؛ معنى الأكواد غير موثق في الاستمارة المرفقة، لا يفسر آليًا',
        'education_group_code':'تجميع تحليلي من EDU_CODE؛ انظر codebook.csv؛ ليس تصنيفًا دوليًا',
        'education_applicable_age6plus':'أهلية أسئلة الالتحاق بالتعليم للأعمار 6+؛ الحالة التعليمية الرسمية في الاستمارة للأعمار 10+، والكود 1 للأقل سنًا',
        'is_outside_labor_force_15plus':'العمر 15+ وحالة المصدر 3 أو 4؛ يدخل في مقام المشاركة',
        'total_hours_week_derived':'ساعات العمل الرئيسي + ساعات الثانوي؛ الثانوي صفر فقط عند التصريح بعدم وجود عمل ثانوي',
        'low_labor_force_sample_flag':'حجم عينة قوة العمل أقل من 30؛ إشارة استكشافية للمراجعة وليست معيار دقة رسميًا',
        'kish_effective_n_labor_force':'حجم عينة فعال من تفاوت الأوزان فقط؛ لا يعالج العنقدة أو الطبقات ولا يعطي فواصل ثقة',
        'source_total_hours_week_q4':'إجمالي ساعات حسب حقل المصدر في الربع الرابع؛ محفوظ للمقارنة ولا يستبدل الإجمالي المشتق',
        'source_total_hours_alt_week_q4':'حقل إجمالي ساعات إضافي من المصدر في الربع الرابع؛ محفوظ للتتبع',
    }
    rows=[]
    for table,df in {**tables,**dimensions,**aggregates}.items():
        for col in df:
            source=reverse.get(col,'')
            note=special.get(col,audit['source_variable_labels'].get(source,''))
            if not note and col.startswith('is_'):note='مؤشر مشتق 0/1؛ راجع معادلته في scripts/build_dataset.py'
            if not note and col.endswith('_rate_pct'):note='نسبة مئوية موزونة 0 إلى 100؛ لا تجمع النسب أو تأخذ متوسطها غير الموزون'
            if not note and col.startswith('records_'):note='عدد سجلات العينة غير الموزون؛ ليس عدد سكان'
            if not note and col.endswith('_15plus'):note='تقدير موزون للأعمار 15 فأكثر؛ السنوي ORIGINAL والربع ORIGINAL_QUARTER'
            if not note:note='بعد/حقل مشتق موثق في README_AR.md أو codebook.csv أو كود البناء'
            rows.append({'table':table,'column':col,'dtype':str(df[col].dtype),'source_variable':source,'description_ar':note,'missing_rule':'Null preserved; never assume a missing response means No. See field_coverage.csv.'})
    emit_csv(pd.DataFrame(rows),out/'documentation'/'data_dictionary.csv')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('--out',type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument('--cache',type=Path,help=argparse.SUPPRESS)
    parser.add_argument('--extra-cache',type=Path,help=argparse.SUPPRESS)
    args=parser.parse_args()
    args.source=args.source.resolve(strict=True);out=args.out.resolve()
    if out==args.source.parent or args.source.parent in out.parents:raise ValueError('Use a separate output folder.')
    for name in ['data','dimensions','aggregates','documentation','sql']: (out/name).mkdir(parents=True,exist_ok=True)
    t0=time.perf_counter()
    x,audit=read_source(args)
    d,tables=build_tables(x)
    dims=dimensions(d)
    groups={'national':[],'governorate':['governorate_id'],'sex':['sex_code'],'residence':['residence_code'],
        'education':['education_code'],'age':['age_group_code'],'education_sex':['education_group_code','sex_code'],
        'governorate_sex':['governorate_id','sex_code']}
    aggs={}
    for name,group in groups.items():
        aggs[name+'_annual']=indicators(d,['year']+group,False)
        aggs[name+'_quarterly']=indicators(d,['year','quarter','period_key']+group,True)
    cube_keys=['period_key','year','quarter','governorate_id','sex_code','residence_code','education_group_code','age_group_code']
    cube=indicators(d,cube_keys,True)
    aggs['dashboard_cube_quarterly']=cube
    benchmarks=benchmark_validation(aggs,d)
    checks=quality_checks(x,d,tables,aggs,benchmarks,audit)
    if not all(c['passed'] for c in checks):
        (out/'documentation'/'failed_checks.json').write_text(json.dumps(checks,ensure_ascii=False,indent=2,default=str),encoding='utf-8')
        raise ValueError('Validation failed; inspect failed_checks.json before using outputs.')
    failed_path=out/'documentation'/'failed_checks.json'
    if failed_path.is_file():failed_path.unlink()
    for name,df in tables.items():emit_csv(df,out/'data'/f'{name}.csv')
    for name,df in dims.items():emit_csv(df,out/'dimensions'/f'{name}.csv')
    for name,df in aggs.items():emit_csv(df,out/'aggregates'/f'{name}.csv')
    emit_csv(benchmarks,out/'documentation'/'benchmark_validation.csv')
    coverage=[]
    for source in NUMERIC_SOURCES+RAW_CODES:
        for quarter,g in x.groupby('QUARTER',observed=True):
            coverage.append({'source_variable':source,'output_column':SOURCE_FIELDS.get(source,''),'quarter':int(quarter),
                'records':len(g),'observed_values':int(g[source].notna().sum()),'missing_values':int(g[source].isna().sum()),
                'missing_pct':100*float(g[source].isna().mean())})
    emit_csv(pd.DataFrame(coverage),out/'documentation'/'field_coverage.csv')
    codes=[]
    for domain,mapping in CODE_MAPS.items():
        ref='questionnaire pp. 6-29'
        if domain=='education_group':ref='Project analytical grouping of questionnaire EDU_CODE; not ISCED'
        if domain=='employment_status':ref='SAV variable labels + exact consistency with EMP_CODE_1..4'
        for code,labels in mapping.items():codes.append({'domain':domain,'code':code,'label_en':labels[0],'label_ar':labels[1],'basis':ref})
    emit_csv(pd.DataFrame(codes),out/'documentation'/'codebook.csv')
    education_group_map={1:1,**dict.fromkeys(range(2,7),2),7:3,8:3,**dict.fromkeys(range(9,13),4),13:5,14:6,15:6,16:7}
    education_rows=[{'source_EDU_CODE':k,'source_label_ar':v[1],'education_group_code':education_group_map[k],
        'group_label_ar':EDU_GROUPS[education_group_map[k]][1]} for k,v in EDU.items()]
    emit_csv(pd.DataFrame(education_rows),out/'documentation'/'education_group_mapping.csv')
    build_dictionary(tables,dims,aggs,audit,out)
    log=[
        ('preserve_all_observations',len(d),'No observation dropped or invented; no longitudinal person identity assumed.'),
        ('normalize_blank_strings',sum(audit['blank_source_cells'].values()),'Blank/whitespace numeric source cells converted to null, not zero.'),
        ('parse_numeric_source_strings',len(NUMERIC_SOURCES),'Integer fields verified before casting; no silent rounding.'),
        ('exclude_direct_identifiers',1,'Names and original identifiers excluded; sequential observation_id used.'),
        ('exclude_empty_study_years',int(x.STUDY_YEAR_NO.isna().sum()),'STUDY_YEAR_NO is entirely blank; not inferred from qualifications.'),
        ('exclude_under15_from_headlines',int(d.age.lt(15).sum()),'Retain records; indicator flags implement age15+ definition.'),
        ('q4_only_modules',len(tables['q4_modules']),'Training, smoking and difficulty fields delivered separately; blanks not imputed.'),
        ('suspect_earnings_preserved_and_flagged',int(tables['job_details'].earnings_needs_review.sum()),'Heuristic review flags; original numeric amounts retained. No winsorization.'),
        ('unemployment_duration_outside_unemployment_scope',int((x.STOP_WORK_MONTH.notna()&x.EMP_CODE.ne(2)).sum()),'Excluded from unemployment detail table; core observation retained.'),
        ('undocumented_activity_mapping',len(tables['job_details']),'Source activity code retained as text and explicitly unverified.'),
        ('missing_north_sinai',int(d.governorate_id.eq(34).sum()),'No records for code34; dimension marks absence, not zero population.'),
    ]
    emit_csv(pd.DataFrame(log,columns=['rule','affected_count','decision']),out/'documentation'/'cleaning_log.csv')
    source_hash=hashlib.sha256()
    with args.source.open('rb') as f:
        for block in iter(lambda:f.read(8*1024*1024),b''):source_hash.update(block)
    provenance={'source_file':args.source.name,'source_bytes':args.source.stat().st_size,'source_sha256':source_hash.hexdigest(),
        'source_rows':len(d),'source_variables':audit['metadata_columns'],'observed_governorates':int(d.governorate_id.nunique()),
        'period':'2024 Q1-Q4','row_grain':'individual survey observation; not guaranteed distinct people across quarters',
        'catalog_url':CATALOG,'catalog_warning':'Catalog web dictionary displays 68,312 rows; supplied SAV has 296,724. Same variable schema but not asserted to be the identical public catalog snapshot.',
        'code_mapping_governorates_url':GOV_SOURCE,'weight_basis':'Source labels, exact quarterly/annual ratio=4, annual and Q4 benchmark agreement',
        'source_files_modified':False,'build_seconds':round(time.perf_counter()-t0,2),
        'software':{'python':sys.version.split()[0],'pandas':pd.__version__,'numpy':np.__version__,'pyreadstat':pyreadstat.__version__}}
    (out/'documentation'/'provenance.json').write_text(json.dumps(provenance,ensure_ascii=False,indent=2),encoding='utf-8')
    quality={'status':'passed','checks':checks,'source_parse_audit':audit,'table_rows':{k:len(v) for k,v in {**tables,**dims,**aggs}.items()},
        'important_limits':['2024 only; no multi-year trend or forecasting.','26 observed governorates; no North Sinai records.',
        'Survey point estimates only; no design-based standard errors without strata/PSU definitions.',
        'Earnings sentinel patterns are provisional flags, not confirmed missing-code definitions.',
        'Q4 modules cannot represent annual response coverage.','Job health insurance is not general healthcare access.',
        'No external population, CPI, GDP, agriculture or health service datasets have been merged.']}
    (out/'documentation'/'quality_report.json').write_text(json.dumps(quality,ensure_ascii=False,indent=2,default=str),encoding='utf-8')
    db=out/'egypt_development_2024.sqlite'
    with sqlite3.connect(db) as con:
        for name,df in {**tables,**dims,**aggs}.items():df.to_sql(name,con,if_exists='replace',index=False,chunksize=5000)
        for table in tables:con.execute(f'CREATE UNIQUE INDEX IF NOT EXISTS ix_{table}_obs ON {table}(observation_id)')
        con.execute('CREATE INDEX IF NOT EXISTS ix_labor_period_gov ON labor_force_clean(period_key,governorate_id)')
        con.execute('CREATE UNIQUE INDEX IF NOT EXISTS ix_period_key ON dim_period(period_key)')
        con.execute('CREATE UNIQUE INDEX IF NOT EXISTS ix_governorate_id ON dim_governorate(governorate_id)')
        for name in ['sex','residence','education','education_group','employment_status','age_group']:
            col=name+'_code'
            con.execute(f'CREATE UNIQUE INDEX IF NOT EXISTS ix_dim_{name}_key ON dim_{name}({col})')
        con.execute('CREATE VIEW IF NOT EXISTS v_labor_age15plus AS SELECT * FROM labor_force_clean WHERE is_age_15plus=1')
        con.execute('CREATE VIEW IF NOT EXISTS v_employment_details AS SELECT c.*,j.employment_type,j.sector,j.main_hours_week,j.total_hours_week_derived,j.social_insurance_code,j.job_health_insurance_code,j.monthly_reported_earnings_egp FROM labor_force_clean c JOIN job_details j USING(observation_id) WHERE c.is_employed_15plus=1')
        con.commit()
    print(json.dumps({'rows':len(d),'columns_core':len(tables['labor_force_clean'].columns),'checks_passed':len(checks),'benchmark_checks':len(benchmarks),'output':str(out)},indent=2),flush=True)


if __name__=='__main__':main()
