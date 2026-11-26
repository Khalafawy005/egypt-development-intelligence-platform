"""Independent CSV/SQL/round-trip checks for the team model."""
from pathlib import Path
import json
import sqlite3
import pandas as pd
import numpy as np

ROOT=Path(__file__).resolve().parents[1]
def main():
    checks=[]
    def check(name,result):
        checks.append({'check':name,'passed':bool(result)})
        if not result:raise AssertionError(name)
    data=ROOT/'PowerBI_Model/data'
    frames={p.stem:pd.read_csv(p) for p in data.glob('*.csv')}
    rel=pd.read_csv(ROOT/'PowerBI_Model/relationships.csv')
    for _,r in rel.iterrows():
        dim=frames[r.from_table];fact=frames[r.to_table]
        check('dim_unique_'+r.to_table+'_'+r.from_column,dim[r.from_column].is_unique)
        joined=fact.merge(dim[[r.from_column]],left_on=r.to_column,right_on=r.from_column,how='left',validate='many_to_one',indicator=True)
        check('join_preserves_rows_'+r.to_table+'_'+r.from_column,len(joined)==len(fact) and joined._merge.eq('both').all())
    dims=frames['DimGovernorate']
    check('only_one_governorate_dimension',dims.governorate_id.nunique()==27)
    health=frames['FactHealth'];pop=frames['FactPopulation'];labor=frames['FactLaborAnnual']
    check('population_not_survey_estimate',pop.population_total.sum()==106556174)
    for field in ['gov_beds','private_reported_beds','covered_beds_reported_sum','directorate_physicians_total']:
        old=pd.read_csv(ROOT/'Health_Ready/data/health_governorate_2024.csv').set_index('governorate_id')[field].sort_index()
        new=health.set_index('governorate_id')[field].sort_index()
        check('health_preserved_'+field,np.allclose(old,new,equal_nan=True))
    check('missing_health_cells_retained',health.gov_icu_beds.isna().sum()==pd.read_csv(ROOT/'Health_Ready/data/health_governorate_2024.csv').gov_icu_beds.isna().sum())
    check('labor_annual_total',np.isclose(labor.labor_force_15plus.sum(),32040482.0665,rtol=.000001))
    q=frames['FactLaborQuarter']
    qgroups=q.groupby('quarter').labor_force_15plus.sum()
    check('quarter_needs_single_selection',len(qgroups)==4 and np.isclose(qgroups.mean(),labor.labor_force_15plus.sum()))
    with sqlite3.connect(ROOT/'egypt_development_team.sqlite') as con:
        for name,df in frames.items():
            check('db_rows_'+name,con.execute(f'SELECT COUNT(*) FROM "{name}"').fetchone()[0]==len(df))
        kpi=pd.read_sql_query('SELECT * FROM vw_national_kpis',con).iloc[0]
        check('sql_population',kpi.population==106556174)
        check('sql_beds_rate',np.isclose(kpi.covered_beds_per10000,10000*120239/106556174))
        check('sql_unemployment',np.isclose(kpi.unemployment_rate_pct,100*labor.unemployed_15plus.sum()/labor.labor_force_15plus.sum()))
        check('sql_education_ratio',np.isclose(kpi.pupils_per_teacher,28508528/1054816))
        check('sql_context_unique',con.execute('SELECT COUNT(DISTINCT governorate_id) FROM vw_governorate_context').fetchone()[0]==27)
        check('north_sinai_not_zero',con.execute('SELECT unemployment_rate_pct IS NULL FROM vw_governorate_context WHERE governorate_id=34').fetchone()[0]==1)
    # Confirm the full SQL export rebuilds a fresh, independent database.
    with sqlite3.connect(':memory:') as fresh:
        fresh.executescript((ROOT/'sql/rebuild_model.sql').read_text(encoding='utf-8'))
        check('sql_export_integrity',fresh.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
        check('sql_export_population',fresh.execute('SELECT population FROM vw_national_kpis').fetchone()[0]==106556174)
    domain_dbs={'Egypt_Development_Ready':'egypt_development_2024.sqlite','Education_Ready':'education_and_labor_2024.sqlite','Health_Ready':'health_and_development_2024.sqlite','Population_Ready':'egypt_development_master_2024.sqlite'}
    for domain,db in domain_dbs.items():
        with sqlite3.connect(ROOT/domain/db) as con:
            results=con.execute((ROOT/domain/'sql/cleaning_checks.sql').read_text(encoding='utf-8')).fetchall()
            for name,passed in results:check(domain+'_'+name,passed==1)
    report={'status':'passed','checks_passed':len(checks),'checks':checks,'limitations':['Power BI Desktop M/DAX templates supplied, not executed in Desktop.','Original raw files unchanged; delivered snapshot cleaned earlier and revalidated.']}
    (ROOT/'documentation/handoff_validation.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps({'status':'passed','independent_model_and_sql_checks':len(checks)}))

if __name__=='__main__':main()
