
SELECT
    'patients' AS table_name,
    COUNT(*) AS total_records,
    COUNT(DISTINCT patient_id) AS unique_primary_keys,
    COUNT(*) - COUNT(DISTINCT patient_id) AS duplicate_count,
    COUNT(*) FILTER (
        WHERE patient_id IS NULL
    ) AS null_primary_keys
FROM hospital.patients

UNION ALL

SELECT
    'appointments',
    COUNT(*),
    COUNT(DISTINCT serial_no),
    COUNT(*) - COUNT(DISTINCT serial_no),
    COUNT(*) FILTER (WHERE serial_no IS NULL)
FROM hospital.appointments

UNION ALL

SELECT
    'doctors',
    COUNT(*),
    COUNT(DISTINCT doctor_id),
    COUNT(*) - COUNT(DISTINCT doctor_id),
    COUNT(*) FILTER (WHERE doctor_id IS NULL)
FROM hospital.doctors

UNION ALL

SELECT
    'branches',
    COUNT(*),
    COUNT(DISTINCT branch_id),
    COUNT(*) - COUNT(DISTINCT branch_id),
    COUNT(*) FILTER (WHERE branch_id IS NULL)
FROM hospital.branches

UNION ALL

SELECT
    'billing',
    COUNT(*),
    COUNT(DISTINCT claim_id),
    COUNT(*) - COUNT(DISTINCT claim_id),
    COUNT(*) FILTER (WHERE claim_id IS NULL)
FROM hospital.billing

UNION ALL

SELECT
    'lab_reports',
    COUNT(*),
    COUNT(DISTINCT report_id),
    COUNT(*) - COUNT(DISTINCT report_id),
    COUNT(*) FILTER (WHERE report_id IS NULL)
FROM hospital.lab_reports

UNION ALL

SELECT
    'prescriptions',
    COUNT(*),
    COUNT(DISTINCT bill_id),
    COUNT(*) - COUNT(DISTINCT bill_id),
    COUNT(*) FILTER (WHERE bill_id IS NULL)
FROM hospital.prescriptions

UNION ALL

SELECT
    'surgeries',
    COUNT(*),
    COUNT(DISTINCT serial_no),
    COUNT(*) - COUNT(DISTINCT serial_no),
    COUNT(*) FILTER (WHERE serial_no IS NULL)
FROM hospital.surgeries

ORDER BY table_name;
