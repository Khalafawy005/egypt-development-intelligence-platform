-- Open education_and_labor_2024.sqlite. CSVs contain the same tables.

-- Education and labor indicators next to each other at governorate level.
SELECT governorate_name_ar, pupils_total, pupils_per_class,
       labor_unemployment_rate_pct, labor_participation_rate_pct,
       labor_data_available
FROM education_labor_context_2024
ORDER BY governorate_id;

-- Aggregate counts, then derive ratios. Do not average governorate percentages.
SELECT education_system, education_stage,
       SUM(pupils_total) AS pupils,
       SUM(teachers_total) AS teachers,
       1.0*SUM(pupils_total)/NULLIF(SUM(teachers_total),0) AS pupils_per_teacher
FROM education_governorate_stages
GROUP BY education_system,education_stage;

-- Missing labor data stays NULL for North Sinai.
SELECT * FROM education_labor_context_2024 WHERE labor_data_available=0;
