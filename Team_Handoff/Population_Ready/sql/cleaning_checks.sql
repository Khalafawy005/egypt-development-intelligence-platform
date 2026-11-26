-- SQLite. Open egypt_development_master_2024.sqlite. Every result must be1.
SELECT '27_unique_governorates' AS check_name, COUNT(*)=27 AND COUNT(DISTINCT governorate_id)=27 AS passed FROM population_governorate_2024
UNION ALL SELECT 'national_population', SUM(population_total)=106556174 FROM population_governorate_2024
UNION ALL SELECT 'gender_identity', COUNT(*)=0 FROM population_governorate_2024 WHERE population_total<>population_male+population_female
UNION ALL SELECT 'residence_identity', COUNT(*)=0 FROM population_governorate_2024 WHERE population_total<>population_urban+population_rural
UNION ALL SELECT 'reference_july_not_january', COUNT(*)=0 FROM population_governorate_2024 WHERE population_reference_date<>'2024-07-01'
UNION ALL SELECT 'disjoint108_cells', COUNT(*)=108 AND SUM(population)=106556174 FROM population_by_residence_sex_2024;
