"""Independent validation of saved health CSVs, source-cell audit and SQLite."""
from pathlib import Path
import json
import sqlite3
import numpy as np
import pandas as pd


def main():
    base=Path(__file__).resolve().parents[1];checks=[]
    def check(name,condition):
        checks.append({'check':name,'passed':bool(condition)})
        assert condition,name
    audit=pd.read_csv(base/'documentation/source_cell_audit.csv')
    source=audit[audit.governorate_id.ne(0)]
    main=pd.read_csv(base/'data/health_governorate_2024.csv')
    context=pd.read_csv(base/'data/development_governorate_context_2024.csv')
    fields_by_name={name:list(g.field.unique()) for name,g in audit.groupby('dataset')}
    check('source_audit_952_cells',len(audit)==952)
    check('source_null_cells_90',audit.is_source_no_data.sum()==90)
    check('missing_audit_cells_remain_null',audit.loc[audit.is_source_no_data.eq(1),'value'].isna().all())
    for name,fields in fields_by_name.items():
        df=pd.read_csv(base/f'data/{name}.csv')
        check(name+'_27_unique_geographies',len(df)==27 and df.governorate_id.is_unique)
        check(name+'_nonnegative_counts',df[fields].dropna(how='all').ge(0).where(df[fields].notna(),True).all().all())
        subset=source[source.dataset.eq(name)].pivot(index='governorate_id',columns='field',values='value')
        actual=df.set_index('governorate_id')[fields].sort_index()
        expected=subset[fields].sort_index()
        check(name+'_csv_matches_source_cells',np.allclose(actual.to_numpy(dtype=float),expected.to_numpy(dtype=float),equal_nan=True))
        check(name+'_source_missing_count_preserved',int(actual.isna().sum().sum())==int(expected.isna().sum().sum()))
    for name in ['main','context']:
        df=main if name=='main' else context
        check(name+'_unique_27',len(df)==27 and df.governorate_id.is_unique)
        check(name+'_2024_health',df.health_year.eq(2024).all())
        check(name+'_beds_sum',df.covered_beds_reported_sum.eq(df.gov_beds+df.private_reported_beds).all())
        check(name+'_hospitals_sum',df.covered_hospitals_reported_sum.eq(df.gov_hospitals+df.private_reported_hospitals).all())
        for job in ['physicians','dentists','pharmacists','nurses']:
            check(name+'_directorate_'+job+'_gender_identity',df['directorate_'+job+'_total'].eq(df['directorate_'+job+'_female']+df['directorate_'+job+'_male']).all())
    check('covered_hospital_national_1830',main.covered_hospitals_reported_sum.sum()==1830)
    check('covered_bed_national_120239',main.covered_beds_reported_sum.sum()==120239)
    check('directorate_physicians_88017',main.directorate_physicians_total.sum()==88017)
    check('ambulance_centers_1744',main.ambulance_centers.sum()==1744)
    check('ambulance_vehicles_3306',main.ambulance_vehicles.sum()==3306)
    check('26_labor_matches_only',context.labor_data_available.sum()==26)
    check('north_sinai_labor_null',context.loc[context.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
    check('education_period_not_rewritten',set(context.academic_year)=={'2023/2024'})
    quality=json.loads((base/'documentation/quality_report.json').read_text(encoding='utf-8'))
    check('private_response_disclosed',quality['private_response']['frame_hospitals']==1529 and quality['private_response']['responding_hospitals']==1153)
    check('all_build_checks_passed',all(c['passed'] for c in quality['checks']))
    with sqlite3.connect(base/'health_and_development_2024.sqlite') as con:
        check('sqlite_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
        check('sqlite_main_count',con.execute('SELECT COUNT(*) FROM health_governorate_2024').fetchone()[0]==27)
        check('sqlite_beds_sum',con.execute('SELECT SUM(covered_beds_reported_sum) FROM health_governorate_2024').fetchone()[0]==120239)
        check('sqlite_government_missing_preserved',con.execute('SELECT COUNT(*) FROM government_capacity WHERE incubators IS NULL').fetchone()[0]==main.gov_incubators.isna().sum())
    report={'status':'passed','checks_passed':len(checks),'checks':checks}
    (base/'documentation/independent_validation.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps({'status':report['status'],'checks_passed':report['checks_passed']},indent=2))


if __name__=='__main__':main()
