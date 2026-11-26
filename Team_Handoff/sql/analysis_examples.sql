-- SQLite: egypt_development_team.sqlite
--1. National ratios from sums, with the correct denominators.
SELECT * FROM vw_national_kpis;

--2. Governorate comparison (descriptive; no causal inference).
SELECT governorate_name_ar,population_total,unemployment_rate_pct,
       covered_beds_per10000,directorate_physicians_per10000
FROM vw_governorate_context ORDER BY governorate_id;

--3. Missing labor coverage is visible and is not zero unemployment.
SELECT governorate_name_ar FROM vw_governorate_context
WHERE unemployment_rate_pct IS NULL;

--4. Pupils and class density by education stage; stage totals are not extra pupils.
SELECT d.education_system_ar,d.education_stage_ar,
       SUM(f.pupils_total) AS pupils,
       1.0*SUM(f.pupils_total)/NULLIF(SUM(f.classes),0) AS pupils_per_class
FROM FactEducationStage f JOIN DimEducationStage d USING(stage_key)
GROUP BY d.stage_key,d.education_system_ar,d.education_stage_ar;

--5. Quarter stocks stay separate. Do not SUM them into an annual stock.
SELECT quarter,SUM(labor_force_15plus) AS estimated_labor_force,
       100.0*SUM(unemployed_15plus)/NULLIF(SUM(labor_force_15plus),0) AS unemployment_pct
FROM FactLaborQuarter GROUP BY quarter ORDER BY quarter;

--6. The covered-bed metric scope is retained for interpretation.
SELECT governorate_name_ar,covered_beds_reported_sum,private_detail_response_caveat,staff_scope
FROM vw_governorate_context;
