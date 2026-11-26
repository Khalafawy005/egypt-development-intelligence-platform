-- Open health_and_development_2024.sqlite.

SELECT governorate_name_ar, gov_hospitals, private_reported_hospitals,
       covered_beds_reported_sum, directorate_physicians_total,
       labor_unemployment_rate_pct
FROM development_governorate_context_2024
ORDER BY governorate_id;

-- Totals refer to reporting coverage, not all private hospitals in the frame.
SELECT SUM(gov_beds) AS government_beds,
       SUM(private_reported_beds) AS responding_private_beds,
       SUM(covered_beds_reported_sum) AS covered_beds
FROM health_governorate_2024;

-- Inspect source missing values without replacing them with zero.
SELECT governorate_name_ar, incubators FROM government_capacity
WHERE incubators IS NULL;
