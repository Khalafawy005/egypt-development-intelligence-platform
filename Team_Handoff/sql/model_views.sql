-- SQLite. Run against egypt_development_team.sqlite.
DROP VIEW IF EXISTS vw_governorate_context;
CREATE VIEW vw_governorate_context AS
SELECT g.governorate_id,g.governorate_name_ar,
 p.population_total,p.population_reference_date,
 e.academic_year,e.pupils_total,e.teachers_total,e.classes,e.education_units,
 h.health_year,h.gov_beds,h.private_reported_beds,h.covered_beds_reported_sum,
 h.directorate_physicians_total,h.private_detail_response_caveat,h.staff_scope,
 l.year AS labor_year,l.population_15plus,l.labor_force_15plus,l.unemployed_15plus,
 100.0*l.unemployed_15plus/NULLIF(l.labor_force_15plus,0) AS unemployment_rate_pct,
 100.0*l.labor_force_15plus/NULLIF(l.population_15plus,0) AS participation_rate_pct,
 10000.0*h.covered_beds_reported_sum/NULLIF(p.population_total,0) AS covered_beds_per10000,
 10000.0*h.directorate_physicians_total/NULLIF(p.population_total,0) AS directorate_physicians_per10000
FROM DimGovernorate g
LEFT JOIN FactPopulation p USING(governorate_id)
LEFT JOIN FactEducation e USING(governorate_id)
LEFT JOIN FactHealth h USING(governorate_id)
LEFT JOIN FactLaborAnnual l USING(governorate_id);

DROP VIEW IF EXISTS vw_national_kpis;
CREATE VIEW vw_national_kpis AS
SELECT SUM(population_total) AS population,
 SUM(pupils_total) AS pupils,
 1.0*SUM(pupils_total)/NULLIF(SUM(teachers_total),0) AS pupils_per_teacher,
 10000.0*SUM(covered_beds_reported_sum)/NULLIF(SUM(population_total),0) AS covered_beds_per10000,
 10000.0*SUM(directorate_physicians_total)/NULLIF(SUM(population_total),0) AS directorate_physicians_per10000,
 100.0*SUM(unemployed_15plus)/NULLIF(SUM(labor_force_15plus),0) AS unemployment_rate_pct,
 100.0*SUM(labor_force_15plus)/NULLIF(SUM(population_15plus),0) AS participation_rate_pct
FROM vw_governorate_context;
