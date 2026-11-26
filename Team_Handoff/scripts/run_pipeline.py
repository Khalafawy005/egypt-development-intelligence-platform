"""Validate prepared domains and rebuild the small Power BI model.
Default never re-reads originals. --rebuild-raw deliberately refreshes prepared outputs.
Python 3.12+; pip install -r requirements.txt
"""
from pathlib import Path
import argparse
import json
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]
def run(relative,*args):
    print('Running '+relative,flush=True)
    subprocess.run([sys.executable,str(ROOT/relative),*map(str,args)],cwd=ROOT,check=True)
def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--rebuild-raw',action='store_true')
    ap.add_argument('--sources',type=Path,default=ROOT/'sources.json')
    args=ap.parse_args()
    if args.rebuild_raw:
        src=json.loads(args.sources.read_text(encoding='utf-8-sig'))
        for key,path in src.items():
            if not Path(path).is_file():raise FileNotFoundError(f'Missing {key}: update sources.json')
        # Build in dependency order, keeping domain folders side by side.
        run('Egypt_Development_Ready/scripts/build_dataset.py',src['labor_sav'])
        run('Education_Ready/scripts/prepare_education.py',src['education_pdf'])
        run('Health_Ready/scripts/prepare_health.py',src['health_pdf'])
        run('Population_Ready/scripts/prepare_population.py',src['population_pdf'])
    for script in ['Egypt_Development_Ready/scripts/validate_package.py','Education_Ready/scripts/validate_education.py',
                   'Health_Ready/scripts/validate_health.py','Population_Ready/scripts/validate_exports.py']:
        run(script)
    run('scripts/build_powerbi_model.py')
    run('scripts/validate_handoff.py')
    print('All checks passed. Import PowerBI_Model/data tables as described in POWER_BI_AR.md.',flush=True)

if __name__=='__main__':main()
