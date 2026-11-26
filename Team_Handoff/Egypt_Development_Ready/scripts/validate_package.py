"""Validate delivered CSVs and SQLite independently from the build process."""
from pathlib import Path
import json
import sqlite3

import numpy as np
import pandas as pd


def main():
    base=Path(__file__).resolve().parents[1]
    results=[]
    def check(name,passed):
        results.append({'check':name,'passed':bool(passed)})
        if not passed:raise AssertionError(name)
    c=pd.read_csv(base/'data/labor_force_clean.csv',dtype={'governorate_code':'string','region_key':'string'})
    check('all_296724_observations_retained',len(c)==296724)
    check('observation_id_unique',c.observation_id.is_unique)
    check('four_2024_quarters',set(c.year)=={2024} and set(c.quarter)=={1,2,3,4})
    check('known_observed_governorates',c.governorate_id.nunique()==26 and not c.governorate_id.eq(34).any())
    check('source_codes_preserve_leading_zeros',c.governorate_code.str.len().eq(2).all())
    check('age15_filter',c.is_age_15plus.eq(c.age.ge(15).astype(int)).all())
    check('employed_filter',c.is_employed_15plus.eq((c.age.ge(15)&c.employment_status_code.eq(1)).astype(int)).all())
    check('unemployed_filter',c.is_unemployed_15plus.eq((c.age.ge(15)&c.employment_status_code.eq(2)).astype(int)).all())
    check('lf_identity',c.is_labor_force_15plus.eq(c.is_employed_15plus+c.is_unemployed_15plus).all())
    check('positive_nonmissing_weights',c[['weight_annual','weight_quarter']].notna().all().all() and c[['weight_annual','weight_quarter']].gt(0).all().all())
    check('quarterly_weight_relation_roundtrip',np.allclose(c.weight_quarter,4*c.weight_annual,rtol=1e-10,atol=1e-7))
    a=pd.read_csv(base/'aggregates/national_annual.csv').iloc[0]
    q=pd.read_csv(base/'aggregates/national_quarterly.csv')
    cube=pd.read_csv(base/'aggregates/dashboard_cube_quarterly.csv')
    keys=['period_key','year','quarter','governorate_id','sex_code','residence_code','education_group_code','age_group_code']
    check('cube_unique_grain',not cube.duplicated(keys).any())
    check('cube_preserves_record_counts',cube.records_all_ages.sum()==len(c))
    for metric,flag in [('labor_force_15plus','is_labor_force_15plus'),('employed_15plus','is_employed_15plus'),('unemployed_15plus','is_unemployed_15plus'),('population_15plus','is_age_15plus')]:
        check('annual_recompute_'+metric,np.isclose(a[metric],(c.weight_annual*c[flag]).sum(),rtol=1e-10))
        check('cube_annual_recompute_'+metric,np.isclose(cube[metric].sum()/4,a[metric],rtol=1e-10))
        for quarter,g in c.groupby('quarter'):
            expected=(g.weight_quarter*g[flag]).sum()
            actual=q.set_index('quarter').loc[quarter,metric]
            cube_actual=cube.loc[cube.quarter.eq(quarter),metric].sum()
            check(f'quarter_{quarter}_recompute_{metric}',np.isclose(expected,actual,rtol=1e-10) and np.isclose(expected,cube_actual,rtol=1e-10))
    expected_ur=100*(c.weight_annual*c.is_unemployed_15plus).sum()/(c.weight_annual*c.is_labor_force_15plus).sum()
    check('ur_matches_independent_recompute',np.isclose(expected_ur,a.unemployment_rate_pct,rtol=1e-10))
    for table,condition in [('job_details',c.employment_status_code.eq(1)),('unemployment_details',c.employment_status_code.eq(2)),('q4_modules',c.quarter.eq(4))]:
        detail=pd.read_csv(base/f'data/{table}.csv')
        check(table+'_unique_and_complete',detail.observation_id.is_unique and set(detail.observation_id)==set(c.loc[condition,'observation_id']))
    job=pd.read_csv(base/'data/job_details.csv')
    check('monthly_pay_has_monthly_period_only',job.loc[job.monthly_reported_earnings_egp.notna(),'pay_period_code'].eq(3).all())
    check('suspect_pay_not_in_monthly_analysis',job.loc[job.earnings_needs_review.eq(1),'monthly_reported_earnings_egp'].isna().all())
    check('suspect_pay_original_preserved',job.loc[job.earnings_needs_review.eq(1),'reported_earnings_egp'].notna().all())
    dimensions={'dim_period':'period_key','dim_governorate':'governorate_id','dim_sex':'sex_code','dim_residence':'residence_code','dim_education':'education_code','dim_education_group':'education_group_code','dim_age_group':'age_group_code','dim_employment_status':'employment_status_code'}
    for name,key in dimensions.items():
        dim=pd.read_csv(base/f'dimensions/{name}.csv')
        check(name+'_unique_key',dim[key].is_unique)
        check(name+'_referential_integrity',set(c[key].dropna())<=set(dim[key]))
    with sqlite3.connect(base/'egypt_development_2024.sqlite') as con:
        check('sqlite_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
        check('sqlite_row_count',con.execute('SELECT COUNT(*) FROM labor_force_clean').fetchone()[0]==len(c))
        ur=con.execute('SELECT 100.0*SUM(weight_annual*is_unemployed_15plus)/SUM(weight_annual*is_labor_force_15plus) FROM labor_force_clean').fetchone()[0]
        check('sqlite_weighted_rate',np.isclose(ur,expected_ur,rtol=1e-10))
        check('sqlite_employed_view',con.execute('SELECT COUNT(*) FROM v_employment_details').fetchone()[0]==int(c.is_employed_15plus.sum()))
    bench=pd.read_csv(base/'documentation/benchmark_validation.csv')
    check('all_14_published_benchmarks',len(bench)==14 and bench.passed.eq(1).all())
    check('published_difference_within_declared_tolerances',bench.absolute_difference.le(bench.tolerance).all())
    result={'status':'passed','checks_passed':len(results),'checks':results,'annual_unemployment_pct':expected_ur}
    (base/'documentation/independent_validation.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps({k:v for k,v in result.items() if k!='checks'},indent=2))


if __name__=='__main__':main()
