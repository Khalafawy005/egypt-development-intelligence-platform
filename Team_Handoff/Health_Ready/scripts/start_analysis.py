"""Start analysis from ready CSVs, without reading the source PDF."""
from pathlib import Path
import pandas as pd

base=Path(__file__).resolve().parents[1]
df=pd.read_csv(base/'data/development_governorate_context_2024.csv')
print(df[['governorate_name_ar','gov_hospitals','private_reported_hospitals',
          'covered_beds_reported_sum','directorate_physicians_total',
          'ambulance_centers','labor_unemployment_rate_pct']].to_string(index=False))
print('\nGovernorates:',len(df))
print('Reported covered beds:',int(df.covered_beds_reported_sum.sum()))
print('Doctors in Health Affairs Directorates only:',int(df.directorate_physicians_total.sum()))
print('Private details cover responding hospitals only:1153 of1529 frame.')
print('Missing values are unknown, not zero. Population-based rates await governorate population data.')
