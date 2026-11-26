from pathlib import Path
import csv, sqlite3, json
from decimal import Decimal
R=Path(__file__).resolve().parents[1]
checks=[]
def check(name,ok):
    assert ok,name
    checks.append(name)
def read(name):
    with (R/'data'/name).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
for p in (R/'Team_Handoff').rglob('*.py'):compile(p.read_text(encoding='utf-8-sig'),str(p),'exec')
checks.append('all_packaged_python_syntax')
p=read('FactPopulation.csv');e=read('FactEducation.csv');h=read('FactHealth.csv');l=read('FactLaborAnnual.csv');q=read('FactLaborQuarter.csv')
check('population',sum(int(x['population_total']) for x in p)==106556174)
check('pupils',sum(int(x['pupils_total']) for x in e)==28508528)
check('government_beds',sum(int(x['gov_beds']) for x in h)==84225)
check('fact_row_counts',[len(p),len(e),len(h),len(l),len(q)]==[27,27,27,26,104])
check('stage_rows',len(read('FactEducationStage.csv'))==405)
check('north_sinai_absent_from_labor',all(int(x['governorate_id'])!=34 for x in l+q))
rate=sum(Decimal(x['unemployed_15plus']) for x in l)/sum(Decimal(x['labor_force_15plus']) for x in l)
check('weighted_rate',abs(rate-Decimal('0.065938881454'))<Decimal('0.000000001'))
with sqlite3.connect(':memory:') as c:
    c.executescript((R/'Team_Handoff/sql/rebuild_model.sql').read_text(encoding='utf-8-sig'))
    check('sql_integrity',c.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
    check('sql_population',c.execute('SELECT population FROM vw_national_kpis').fetchone()[0]==106556174)
print(json.dumps({'passed':True,'checks':checks,'scope':'packaged syntax, aggregate CSV and SQL; no raw rebuild or native render'},indent=2))
