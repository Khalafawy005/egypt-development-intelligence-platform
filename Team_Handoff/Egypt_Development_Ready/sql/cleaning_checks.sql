-- SQLite. Open egypt_development_2024.sqlite. Every result must be1.
SELECT 'all_observations_retained' AS check_name, COUNT(*)=296724 AS passed FROM labor_force_clean
UNION ALL SELECT 'unique_observation_id', COUNT(DISTINCT observation_id)=COUNT(*) FROM labor_force_clean
UNION ALL SELECT 'observed_governorates_26', COUNT(DISTINCT governorate_id)=26 FROM labor_force_clean
UNION ALL SELECT 'annual_weights_positive', COUNT(*)=0 FROM labor_force_clean WHERE weight_annual IS NULL OR weight_annual<=0
UNION ALL SELECT 'quarter_weight_four_times_annual', COUNT(*)=0 FROM labor_force_clean WHERE ABS(weight_quarter-4*weight_annual)>0.00001
UNION ALL SELECT 'no_added_north_sinai', COUNT(*)=0 FROM labor_force_clean WHERE governorate_id=34;
