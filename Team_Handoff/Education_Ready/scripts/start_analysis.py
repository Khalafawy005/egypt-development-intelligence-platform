"""Working analysis example using the prepared data, not the original PDF."""
from pathlib import Path
import pandas as pd

base=Path(__file__).resolve().parents[1]
education=pd.read_csv(base/'data/education_governorate_totals.csv')
context=pd.read_csv(base/'data/education_labor_context_2024.csv')
stages=pd.read_csv(base/'data/education_governorate_stages.csv')

print('Governorates:',len(education))
print('\nGovernorate education and labor context:')
print(context[['governorate_name_ar','pupils_per_class','pupils_per_teacher',
               'labor_unemployment_rate_pct','labor_participation_rate_pct']].to_string(index=False))

# Recompute national classroom density from counts, not the mean of ratios.
print('\nNational classroom density:',education.pupils_total.sum()/education.classes.sum())
print('\nStudents by system:')
print(stages.groupby('education_system').pupils_total.sum())

# There are 26 usable governorate pairs, not 27 zero-filled labor rates.
paired=context[context.labor_data_available.eq(1)]
assert len(paired)==26
print('\nAvailable governorate pairs:',len(paired))
print('Academic year 2023/24 versus calendar year 2024: contextual, not causal or a student cohort link.')
