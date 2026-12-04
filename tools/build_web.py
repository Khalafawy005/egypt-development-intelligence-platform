"""Build docs/index.html (English web version of the report) from the CSV files in data/."""
import csv, json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
read = lambda n: list(csv.DictReader(open(ROOT / "data" / f"{n}.csv", encoding="utf-8-sig")))
num = lambda v: None if v in ("", None) else float(v)
pick = lambda row, keys: {k: num(row[k]) for k in keys}

names = {r["governorate_id"]: r["governorate_name_en"] for r in read("DimGovernorate")}
G = {i: {"name": n, "stage": {}, "q": {}, "lab": None} for i, n in names.items()}
for r in read("FactPopulation"):
    G[r["governorate_id"]].update(pick(r, ["population_total", "population_female", "population_male", "population_urban", "population_rural"]))
for r in read("FactEducation"):
    G[r["governorate_id"]].update(pick(r, ["pupils_total", "teachers_total", "classes"]))
for r in read("FactHealth"):
    G[r["governorate_id"]].update(pick(r, ["gov_beds", "private_reported_beds", "phc_primary_care_facilities_total", "ambulance_vehicles"]))
stage = {r["stage_key"]: r["education_stage"] for r in read("DimEducationStage")}
for r in read("FactEducationStage"):
    s = G[r["governorate_id"]]["stage"].setdefault(stage[r["stage_key"]], [0, 0])
    s[0] += num(r["pupils_male"]) or 0
    s[1] += num(r["pupils_female"]) or 0
LAB = ["employed_15plus", "unemployed_15plus", "labor_force_15plus", "population_15plus"]
for r in read("FactLaborAnnual"):
    G[r["governorate_id"]]["lab"] = pick(r, LAB)
for r in read("FactLaborQuarter"):
    G[r["governorate_id"]]["q"][r["quarter"]] = pick(r, LAB)

page = (ROOT / "tools" / "web_template.html").read_text(encoding="utf-8")
(ROOT / "docs" / "index.html").write_text(page.replace("__DATA__", json.dumps(list(G.values()), separators=(",", ":"))), encoding="utf-8")
print("docs/index.html written:", len(G), "governorates")
