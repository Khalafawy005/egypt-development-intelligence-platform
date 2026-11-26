"""Start from the ready governorate table; output national descriptive indicators."""
from pathlib import Path
import pandas as pd

root=Path(__file__).resolve().parents[1]
df=pd.read_csv(root/'data/development_governorate_master_2024.csv')
catalog=pd.read_csv(root/'data/indicator_catalog.csv')
rows=[{'indicator':'population_total','value':df.population_total.sum(),'unit':'persons'}]
for _,r in catalog.iterrows():
    rows.append({'indicator':r.indicator,'value':10000*df[r.numerator].sum()/df.population_total.sum(),'unit':'per10000 residents'})
rows.append({'indicator':'labor_unemployment_rate_pct','value':100*df.labor_unemployed_15plus.sum()/df.labor_labor_force_15plus.sum(),'unit':'percent; supplied 26 governorates'})
rows.append({'indicator':'labor_participation_rate_pct','value':100*df.labor_labor_force_15plus.sum()/df.labor_population_15plus.sum(),'unit':'percent; supplied 26 governorates'})
result=pd.DataFrame(rows)
result.to_csv(root/'data/analysis_national_summary.csv',index=False,encoding='utf-8-sig')
print(result.to_string(index=False))
