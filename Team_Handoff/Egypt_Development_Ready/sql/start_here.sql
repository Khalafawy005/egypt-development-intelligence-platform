-- SQLite: open egypt_development_2024.sqlite, then run any query below.
-- Headline indicators: age15+, annual source weight, not simple record counts.
SELECT year,
       SUM(weight_annual * is_labor_force_15plus) AS labor_force,
       SUM(weight_annual * is_unemployed_15plus) AS unemployed,
       100.0 * SUM(weight_annual * is_unemployed_15plus)
         / NULLIF(SUM(weight_annual * is_labor_force_15plus),0) AS unemployment_rate_pct
FROM labor_force_clean
GROUP BY year;

-- Ready quarterly estimates.
SELECT year, quarter, labor_force_15plus, unemployment_rate_pct,
       participation_rate_pct
FROM national_quarterly ORDER BY year, quarter;

-- Education and employment, with a small-sample review flag.
SELECT education_group, sex, unemployment_rate_pct,
       records_labor_force_15plus, low_labor_force_sample_flag
FROM education_sex_annual
ORDER BY education_group_code, sex_code;

-- Work-related insurance: denominator is employed respondents with a valid answer.
-- Not healthcare coverage for the full population.
SELECT c.sex,
       100.0 * SUM(CASE WHEN j.job_health_insurance_code=1 THEN c.weight_annual ELSE 0 END)
       / NULLIF(SUM(CASE WHEN j.job_health_insurance_code IN (1,2) THEN c.weight_annual ELSE 0 END),0)
       AS job_health_insurance_pct
FROM labor_force_clean c
JOIN job_details j USING (observation_id)
WHERE c.is_employed_15plus=1
GROUP BY c.sex;
