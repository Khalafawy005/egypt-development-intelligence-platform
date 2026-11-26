"""Independent checks of exported files and their PDF cell audit."""
from pathlib import Path
import json
import sqlite3
import numpy as np
import pandas as pd


def main():
    base=Path(__file__).resolve().parents[1];checks=[]
    def check(name,result):
        checks.append({'check':name,'passed':bool(result)})
        assert result,name
    fields=['teachers_total','teachers_female','teachers_male','pupils_total','pupils_female','pupils_male','classes','education_units']
    totals=pd.read_csv(base/'data/education_governorate_totals.csv')
    systems=pd.read_csv(base/'data/education_governorate_systems.csv')
    stages=pd.read_csv(base/'data/education_governorate_stages.csv')
    national=pd.read_csv(base/'data/education_national_total.csv').iloc[0]
    context=pd.read_csv(base/'data/education_labor_context_2024.csv')
    audit=pd.read_csv(base/'documentation/source_cell_audit.csv',dtype={'source_text':'string'})
    check('27_unique_governorates',len(totals)==27 and totals.governorate_id.is_unique)
    check('81_system_rows',len(systems)==81)
    check('405_stage_rows',len(stages)==405)
    check('source_cell_audit_complete',len(audit)==18*28*8)
    for name,df in [('totals',totals),('systems',systems),('stages',stages)]:
        check(name+'_pupils_gender_sum',df.pupils_total.eq(df.pupils_male+df.pupils_female).all())
        check(name+'_teachers_gender_sum',df.teachers_total.eq(df.teachers_male+df.teachers_female).all())
        check(name+'_class_density',np.allclose(df.pupils_per_class,df.pupils_total/df.classes.replace(0,np.nan),equal_nan=True))
        check(name+'_teacher_ratio',np.allclose(df.pupils_per_teacher,df.pupils_total/df.teachers_total.replace(0,np.nan),equal_nan=True))
        check(name+'_nonnegative_counts',df[fields].ge(0).all().all())
    for field in fields:
        check(field+'_national_reconcile',totals[field].sum()==national[field])
        check(field+'_system_reconcile',systems.groupby('governorate_id')[field].sum().equals(totals.set_index('governorate_id')[field].sort_index()))
        check(field+'_stage_reconcile',stages.groupby(['governorate_id','education_system'])[field].sum().equals(systems.set_index(['governorate_id','education_system'])[field].sort_index()))
    raw=audit.pivot(index=['source_pdf_page','governorate_id'],columns='field',values='value')
    for df in [systems,stages]:
        actual=df.set_index(['source_pdf_page','governorate_id'])[fields].sort_index()
        expected=raw.reindex(actual.index)[fields]
        check('csv_matches_pdf_cell_audit_'+str(len(df)),np.array_equal(actual.to_numpy(),expected.to_numpy()))
    check('27_context_rows_no_join_explosion',len(context)==27 and context.governorate_id.is_unique)
    check('26_context_labor_matches',context.labor_data_available.sum()==26)
    check('north_sinai_is_missing_not_zero',context.loc[context.governorate_id.eq(34),'labor_unemployment_rate_pct'].isna().all())
    check('academic_period_preserved',set(context.academic_year)=={'2023/2024'})
    check('labor_period_preserved',set(context.labor_calendar_year.dropna())=={2024})
    with sqlite3.connect(base/'education_and_labor_2024.sqlite') as con:
        check('sqlite_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
        check('sqlite_rows',con.execute('SELECT COUNT(*) FROM education_governorate_stages').fetchone()[0]==405)
        check('sqlite_national_total',con.execute('SELECT SUM(pupils_total) FROM education_governorate_totals').fetchone()[0]==28508528)
    result={'status':'passed','checks_passed':len(checks),'checks':checks}
    (base/'documentation/independent_validation.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps({'status':result['status'],'checks_passed':result['checks_passed']},indent=2))


if __name__=='__main__':main()
