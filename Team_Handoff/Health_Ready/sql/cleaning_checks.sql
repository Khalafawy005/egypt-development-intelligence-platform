-- SQLite. Open health_and_development_2024.sqlite. Every result must be1.
SELECT '27_unique_governorates' AS check_name, COUNT(*)=27 AND COUNT(DISTINCT governorate_id)=27 AS passed FROM health_governorate_2024
UNION ALL SELECT 'government_hospitals', SUM(gov_hospitals)=677 FROM health_governorate_2024
UNION ALL SELECT 'responding_private_hospitals', SUM(private_reported_hospitals)=1153 FROM health_governorate_2024
UNION ALL SELECT 'covered_beds', SUM(covered_beds_reported_sum)=120239 FROM health_governorate_2024
UNION ALL SELECT 'directorates_only_physicians', SUM(directorate_physicians_total)=88017 FROM health_governorate_2024
UNION ALL SELECT 'bed_components', COUNT(*)=0 FROM health_governorate_2024 WHERE covered_beds_reported_sum<>gov_beds+private_reported_beds;
