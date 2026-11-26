-- SQLite. Open education_and_labor_2024.sqlite. Every result must be1.
SELECT '27_unique_governorates' AS check_name, COUNT(*)=27 AND COUNT(DISTINCT governorate_id)=27 AS passed FROM education_governorate_totals
UNION ALL SELECT 'pupils_national', SUM(pupils_total)=28508528 FROM education_governorate_totals
UNION ALL SELECT 'teachers_national', SUM(teachers_total)=1054816 FROM education_governorate_totals
UNION ALL SELECT 'gender_identity', COUNT(*)=0 FROM education_governorate_totals WHERE pupils_total<>pupils_female+pupils_male OR teachers_total<>teachers_female+teachers_male
UNION ALL SELECT 'stage_grain405', COUNT(*)=405 FROM education_governorate_stages
UNION ALL SELECT 'academic_year_preserved', COUNT(*)=0 FROM education_governorate_totals WHERE academic_year<>'2023/2024';
