"""Build compact, separated Power BI facts from already-cleaned domain outputs.
No re-reading of SAV/PDF is needed. Run from any working directory.
"""
from pathlib import Path
import json
import sqlite3
import pandas as pd
import numpy as np

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'PowerBI_Model';DATA=OUT/'data'
def load(folder,file):return pd.read_csv(ROOT/folder/file)
def export(df,path):
    path.parent.mkdir(parents=True,exist_ok=True)
    df.to_csv(path,index=False,encoding='utf-8-sig',float_format='%.12g')
def main():
    DATA.mkdir(parents=True,exist_ok=True)
    dims=load('Population_Ready','data/dim_governorate.csv')
    dim=dims[['governorate_id','region_key','governorate_name_ar','governorate_name_en']].copy()
    edu=load('Education_Ready','data/education_governorate_totals.csv')
    health=load('Health_Ready','data/health_governorate_2024.csv')
    pop=load('Population_Ready','data/population_governorate_2024.csv')
    labor=load('Egypt_Development_Ready','aggregates/governorate_annual.csv')
    common=['governorate_name_ar','governorate_name_en','region_key','country_code','source_row_label']
    def fact(df):
        return df.drop(columns=[c for c in common if c in df]).copy()
    health=fact(health).drop(columns=['per_capita_status'])
    stages=load('Education_Ready','data/education_governorate_stages.csv')
    stages['stage_key']=stages.education_system+'|'+stages.education_stage
    stage_dim=stages[['stage_key','education_system','education_system_ar','education_stage','education_stage_ar']].drop_duplicates().sort_values('stage_key')
    stage_fact=stages[['governorate_id','stage_key','academic_year','teachers_total','teachers_female','teachers_male','pupils_total','pupils_female','pupils_male','classes','education_units','source_pdf_page']].copy()
    quarter=fact(load('Egypt_Development_Ready','aggregates/governorate_quarterly.csv'))
    dimquarter=quarter[['period_key','year','quarter']].drop_duplicates().sort_values('period_key')
    dimquarter['quarter_label']='2024 Q'+dimquarter.quarter.astype(str)
    tables={'DimGovernorate':dim,'FactPopulation':fact(pop),'FactEducation':fact(edu),
            'FactHealth':health,'FactLaborAnnual':fact(labor),
            'DimEducationStage':stage_dim,'FactEducationStage':stage_fact,
            'DimQuarter':dimquarter,'FactLaborQuarter':quarter}
    relationships=[]
    for name in ['FactPopulation','FactEducation','FactHealth','FactLaborAnnual','FactEducationStage','FactLaborQuarter']:
        relationships.append({'from_table':'DimGovernorate','from_column':'governorate_id','to_table':name,'to_column':'governorate_id','cardinality':'one_to_many','cross_filter':'Single','active':True})
    relationships.extend([
        {'from_table':'DimEducationStage','from_column':'stage_key','to_table':'FactEducationStage','to_column':'stage_key','cardinality':'one_to_many','cross_filter':'Single','active':True},
        {'from_table':'DimQuarter','from_column':'period_key','to_table':'FactLaborQuarter','to_column':'period_key','cardinality':'one_to_many','cross_filter':'Single','active':True}])
    keys={'DimGovernorate':['governorate_id'],'FactPopulation':['governorate_id'],'FactEducation':['governorate_id'],
          'FactHealth':['governorate_id'],'FactLaborAnnual':['governorate_id'],'DimEducationStage':['stage_key'],
          'FactEducationStage':['governorate_id','stage_key'],'DimQuarter':['period_key'],
          'FactLaborQuarter':['governorate_id','period_key']}
    checks=[]
    def check(name,condition):
        checks.append({'check':name,'passed':bool(condition)})
        if not condition:raise AssertionError(name)
    for name,df in tables.items():
        check('unique_grain_'+name,not df.duplicated(keys[name]).any())
        check('keys_complete_'+name,df[keys[name]].notna().all().all())
        export(df,DATA/f'{name}.csv')
    for r in relationships:
        check('fk_'+r['to_table']+'_'+r['to_column'],set(tables[r['to_table']][r['to_column']])<=set(tables[r['from_table']][r['from_column']]))
    check('all27_population',len(tables['FactPopulation'])==27)
    check('all27_education',len(tables['FactEducation'])==27)
    check('all27_health',len(tables['FactHealth'])==27)
    check('labor26_not27',len(tables['FactLaborAnnual'])==26 and 34 not in set(labor.governorate_id))
    check('population_national',tables['FactPopulation'].population_total.sum()==106556174)
    check('education_national',tables['FactEducation'].pupils_total.sum()==28508528)
    check('covered_beds_national',health.covered_beds_reported_sum.sum()==120239)
    check('education_stage405',len(stage_fact)==405 and len(stage_dim)==15)
    check('quarter104',len(quarter)==104 and len(dimquarter)==4)
    check('quarter_weights_not_annual',np.isclose(quarter.labor_force_15plus.sum()/4,labor.labor_force_15plus.sum()))
    check('unemployment_preserved',np.isclose(100*labor.unemployed_15plus.sum()/labor.labor_force_15plus.sum(),6.593888,atol=.000001))
    for c in ['teachers_total','pupils_total','classes','education_units']:
        a=stage_fact.groupby('governorate_id')[c].sum().sort_index()
        b=edu.set_index('governorate_id')[c].sort_index()
        check('stage_totals_'+c,np.array_equal(a,b))
    export(pd.DataFrame(relationships),OUT/'relationships.csv')
    # Only keyed joins at governorate level; no joining school stages to hospital counts.
    db=ROOT/'egypt_development_team.sqlite'
    with sqlite3.connect(db) as con:
        con.execute('DROP VIEW IF EXISTS vw_governorate_context')
        con.execute('DROP VIEW IF EXISTS vw_national_kpis')
        for name,df in tables.items():
            df.to_sql(name,con,index=False,if_exists='replace')
            columns=','.join('"'+c+'"' for c in keys[name])
            con.execute(f'CREATE UNIQUE INDEX IF NOT EXISTS "uk_{name}" ON "{name}" ({columns})')
        con.executescript((ROOT/'sql/model_views.sql').read_text(encoding='utf-8'))
        check('sql_integrity',con.execute('PRAGMA integrity_check').fetchone()[0]=='ok')
        check('sql_context27',con.execute('SELECT COUNT(*) FROM vw_governorate_context').fetchone()[0]==27)
        check('sql_null_north_sinai',con.execute('SELECT unemployment_rate_pct IS NULL FROM vw_governorate_context WHERE governorate_id=34').fetchone()[0]==1)
        # Portable SQL rebuild of the small model (does not contain person-level survey records).
        (ROOT/'sql/rebuild_model.sql').write_text('\n'.join(con.iterdump())+'\n',encoding='utf-8')
    grains={'DimGovernorate':'one governorate','FactPopulation':'governorate; July1 2024; all ages',
            'FactEducation':'governorate; academic2023/2024','FactHealth':'governorate; health2024; partial/scoped components',
            'FactLaborAnnual':'observed governorate; calendar2024; survey annual weights',
            'DimEducationStage':'education system and stage','FactEducationStage':'governorate and system-stage; academic2023/2024',
            'DimQuarter':'labor survey quarter only','FactLaborQuarter':'observed governorate and quarter; quarter survey weights'}
    inventory=pd.DataFrame([{'table':name,'rows':len(df),'columns':len(df.columns),'grain':grains[name],
                              'unique_key':','.join(keys[name]),'powerbi_import':'core' if name in ['DimGovernorate','FactPopulation','FactEducation','FactHealth','FactLaborAnnual'] else 'optional'} for name,df in tables.items()])
    export(inventory,OUT/'table_inventory.csv')
    dictionary=[]
    for name,df in tables.items():
        for c in df:
            is_rate=c.endswith(('_pct','_10k')) or c in ['pupils_per_teacher','pupils_per_class','kish_effective_n_labor_force']
            is_key=c.endswith(('_id','_key')) or c in ['year','quarter','health_year','population_year','academic_start_year','academic_end_year','source_pdf_page']
            is_flag=c.endswith('_flag')
            numeric=pd.api.types.is_numeric_dtype(df[c])
            default='Do not summarize' if is_rate or is_key or is_flag or not numeric else 'Sum, within the documented grain and scope'
            dictionary.append({'table':name,'column':c,'csv_dtype':str(df[c].dtype),'null_count':int(df[c].isna().sum()),'default_summarization':default,'note':'CSV _pct values are 0-100; DAX rates return 0-1. Never sum ratios.' if is_rate else ''})
    export(pd.DataFrame(dictionary),OUT/'column_types_and_aggregation.csv')
    report={'status':'passed','checks_passed':len(checks),'checks':checks,'rows':{n:len(df) for n,df in tables.items()},
            'powerbi_desktop_executed':False,'note':'Tables, SQL and arithmetic validated. Relationships, DAX and M templates require application in Power BI Desktop.'}
    (ROOT/'documentation/model_validation.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
    print(json.dumps({'status':'passed','checks':len(checks),'tables':report['rows']},indent=2))

if __name__=='__main__':main()
