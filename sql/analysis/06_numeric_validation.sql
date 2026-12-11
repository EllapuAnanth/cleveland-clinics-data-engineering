
-- =====================================================
-- CLEVELAND CLINICS
-- NUMERIC DATA VALIDATION - ALL 8 TABLES
-- =====================================================

SELECT
    'patients' AS table_name,
    'overall_satisfaction_rating' AS column_name,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE overall_satisfaction_rating < 1
           OR overall_satisfaction_rating > 5
    ) AS invalid_records,
    MIN(overall_satisfaction_rating) AS minimum_value,
    MAX(overall_satisfaction_rating) AS maximum_value
FROM hospital.patients

UNION ALL

SELECT
    'patients',
    'total_number_of_visits',
    COUNT(*),
    COUNT(*) FILTER (WHERE total_number_of_visits < 0),
    MIN(total_number_of_visits),
    MAX(total_number_of_visits)
FROM hospital.patients

UNION ALL

SELECT
    'branches',
    'no_of_ots',
    COUNT(*),
    COUNT(*) FILTER (WHERE no_of_ots < 0),
    MIN(no_of_ots),
    MAX(no_of_ots)
FROM hospital.branches

UNION ALL

SELECT
    'branches',
    'inpatient_rooms',
    COUNT(*),
    COUNT(*) FILTER (WHERE inpatient_rooms < 0),
    MIN(inpatient_rooms),
    MAX(inpatient_rooms)
FROM hospital.branches

UNION ALL

SELECT
    'doctors',
    'surgery_experience',
    COUNT(*),
    COUNT(*) FILTER (WHERE surgery_experience < 0),
    MIN(surgery_experience),
    MAX(surgery_experience)
FROM hospital.doctors

UNION ALL

SELECT
    'billing',
    'total_bill',
    COUNT(*),
    COUNT(*) FILTER (WHERE total_bill < 0),
    MIN(total_bill),
    MAX(total_bill)
FROM hospital.billing

UNION ALL

SELECT
    'billing',
    'amount_covered',
    COUNT(*),
    COUNT(*) FILTER (WHERE amount_covered < 0),
    MIN(amount_covered),
    MAX(amount_covered)
FROM hospital.billing

UNION ALL

SELECT
    'billing',
    'out_of_pocket_expenses',
    COUNT(*),
    COUNT(*) FILTER (WHERE out_of_pocket_expenses < 0),
    MIN(out_of_pocket_expenses),
    MAX(out_of_pocket_expenses)
FROM hospital.billing

UNION ALL

SELECT
    'prescriptions',
    'quantity',
    COUNT(*),
    COUNT(*) FILTER (WHERE quantity <= 0),
    MIN(quantity),
    MAX(quantity)
FROM hospital.prescriptions

UNION ALL

SELECT
    'surgeries',
    'surgery_duration_hours',
    COUNT(*),
    COUNT(*) FILTER (WHERE surgery_duration_hours <= 0),
    MIN(surgery_duration_hours),
    MAX(surgery_duration_hours)
FROM hospital.surgeries

UNION ALL

SELECT
    'surgeries',
    'recovery_period_days',
    COUNT(*),
    COUNT(*) FILTER (WHERE recovery_period_days < 0),
    MIN(recovery_period_days),
    MAX(recovery_period_days)
FROM hospital.surgeries

ORDER BY table_name, column_name;
