"""Independent checks against the saved CSV, audit and SQLite exports."""
from pathlib import Path
import json
import sqlite3
import numpy as np
import pandas as pd

root=Path(__file__).resolve().parents[1]
checks=[]
def check(name,condition):
    checks.append({'check':name,'passed':bool(condition)})
    if not condition:raise AssertionError(name)
def read(name):return pd.read_csv(root/'data'/f'{name}.csv')
pop=read('population_governorate_2024');long=read('population_by_residence_sex_2024')
national=read('population_national_2024');master=read('development_governorate_master_2024')
catalog=read('indicator_catalog');rates=read('national_service_indicators_2024')
audit=pd.read_csv(root/'documentation/source_cell_audit.csv')
prior=pd.read_csv(root.parent/'Health_Ready/data/development_governorate_context_2024.csv')
check('27_unique_governorates',len(pop)==27 and pop.governorate_id.is_unique)
check('same_governorate_set',set(pop.governorate_id)==set(prior.governorate_id))
check('national_population',pop.population_total.sum()==106556174)
check('reference_date',set(pop.population_reference_date)=={'2024-07-01'})
check('108_disjoint_cells',len(long)==108 and not long.duplicated(['governorate_id','residence','sex']).any())
check('long_totals_match',long.groupby('governorate_id').population.sum().equals(pop.set_index('governorate_id').population_total.sort_index()))
check('audit252_unique',len(audit)==252 and not audit.duplicated(['governorate_id','field']).any())
indexed=pd.concat([pop,national]).set_index('governorate_id')
for field in audit.field.unique():
    entries=audit[audit.field.eq(field)].set_index('governorate_id').value.sort_index()
    check('source_audit_'+field,np.array_equal(entries,indexed[field].sort_index()))
    check('national_sum_'+field,pop[field].sum()==national[field].iloc[0])
for suffix in ['','_urban','_rural']:
    total='population_total' if not suffix else 'population'+suffix
    check('sex_identity'+suffix,(pop[total]==pop['population'+suffix+'_male']+pop['population'+suffix+'_female']).all())
check('urban_rural_identity',(pop.population_total==pop.population_urban+pop.population_rural).all())
check('explicit_cairo_rural_zero',int(pop.loc[pop.governorate_id.eq(1),'population_rural'].iloc[0])==0)
check('master27',len(master)==27 and master.governorate_id.is_unique and master.shape[1]==104)
left=prior.set_index('governorate_id').sort_index();right=master.set_index('governorate_id').sort_index()
for col in prior.select_dtypes(include='number').columns.drop('governorate_id'):
    check('prior_numeric_preserved_'+col,np.allclose(left[col],right[col],equal_nan=True))
check('north_sinai_labor_null',master.loc[master.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
check('academic_year_retained',set(master.academic_year)=={'2023/2024'})
check('labor_denominator_not_population',master.population_is_labor_denominator.eq(0).all())
check('14_metrics',len(catalog)==len(rates)==14)
for _,metric in catalog.iterrows():
    check('governorate_formula_'+metric.indicator,np.allclose(master[metric.indicator],10000*master[metric.numerator]/master.population_total))
    observed=rates.set_index('indicator').loc[metric.indicator,'value']
    check('national_ratio_of_sums_'+metric.indicator,np.isclose(observed,10000*master[metric.numerator].sum()/106556174))
check('beds_national_reconcile',master.covered_beds_reported_sum.sum()==120239)
check('staff_scope_preserved',master.staff_scope.equals(prior.staff_scope))
check('private_scope_preserved',master.private_detail_response_caveat.equals(prior.private_detail_response_caveat))
with sqlite3.connect(root/'egypt_development_master_2024.sqlite') as con:
    check('database_integrity',con.execute('pragma integrity_check').fetchone()[0]=='ok')
    for table in ['population_governorate_2024','population_by_residence_sex_2024','population_national_2024','development_governorate_master_2024','national_service_indicators_2024','indicator_catalog','dim_governorate']:
        check('sqlite_row_count_'+table,con.execute(f'select count(*) from {table}').fetchone()[0]==len(read(table)))
    check('sqlite_population_sum',con.execute('select sum(population_total) from development_governorate_master_2024').fetchone()[0]==106556174)
result={'status':'passed','checks_passed':len(checks),'checks':checks}
(root/'documentation/independent_validation.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'status':'passed','independent_checks':len(checks)}))
