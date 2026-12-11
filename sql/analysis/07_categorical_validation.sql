
-- =====================================================
-- CLEVELAND CLINICS
-- CATEGORICAL VALUE PROFILING
-- =====================================================

SELECT
    'patients' AS table_name,
    'admission' AS column_name,
    admission AS category_value,
    COUNT(*) AS record_count
FROM hospital.patients
GROUP BY admission

UNION ALL

SELECT
    'patients',
    'surgery_underwent',
    surgery_underwent,
    COUNT(*)
FROM hospital.patients
GROUP BY surgery_underwent

UNION ALL

SELECT
    'appointments',
    'followup_required',
    followup_required,
    COUNT(*)
FROM hospital.appointments
GROUP BY followup_required

UNION ALL

SELECT
    'appointments',
    'nutritionist_recommended',
    nutritionist_recommended,
    COUNT(*)
FROM hospital.appointments
GROUP BY nutritionist_recommended

UNION ALL

SELECT
    'branches',
    'ot_available',
    ot_available,
    COUNT(*)
FROM hospital.branches
GROUP BY ot_available

UNION ALL

SELECT
    'branches',
    'inhouse_anesthetician',
    inhouse_anesthetician,
    COUNT(*)
FROM hospital.branches
GROUP BY inhouse_anesthetician

UNION ALL

SELECT
    'branches',
    'inhouse_pharmacy',
    inhouse_pharmacy,
    COUNT(*)
FROM hospital.branches
GROUP BY inhouse_pharmacy

UNION ALL

SELECT
    'branches',
    'inhouse_nutritionist',
    inhouse_nutritionist,
    COUNT(*)
FROM hospital.branches
GROUP BY inhouse_nutritionist

UNION ALL

SELECT
    'branches',
    'luxury_suite_rooms',
    luxury_suite_rooms,
    COUNT(*)
FROM hospital.branches
GROUP BY luxury_suite_rooms

UNION ALL

SELECT
    'branches',
    'prayer_room',
    prayer_room,
    COUNT(*)
FROM hospital.branches
GROUP BY prayer_room

UNION ALL

SELECT
    'branches',
    'kids_play_area',
    kids_play_area,
    COUNT(*)
FROM hospital.branches
GROUP BY kids_play_area

UNION ALL

SELECT
    'branches',
    'inpatient_rooms',
    inhouse_anesthetician,
    COUNT(*)
FROM hospital.branches
GROUP BY inhouse_anesthetician

UNION ALL

SELECT
    'prescriptions',
    'pharmacy_availability',
    pharmacy_availability,
    COUNT(*)
FROM hospital.prescriptions
GROUP BY pharmacy_availability

UNION ALL

SELECT
    'billing',
    'claim_status',
    claim_status,
    COUNT(*)
FROM hospital.billing
GROUP BY claim_status

ORDER BY table_name, column_name, category_value;
