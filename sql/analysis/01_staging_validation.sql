
-- ==========================================================
-- CLEVELAND CLINICS DATA ENGINEERING PROJECT
-- STAGING TABLE VALIDATION
-- ==========================================================


-- 1. RECORD COUNTS AND COLUMN COUNTS

SELECT
    t.table_name,
    (
        SELECT COUNT(*)
        FROM information_schema.columns c
        WHERE c.table_schema = 'staging'
          AND c.table_name = t.table_name
    ) AS column_count,
    CASE t.table_name
        WHEN 'patients' THEN (SELECT COUNT(*) FROM staging.patients)
        WHEN 'appointments' THEN (SELECT COUNT(*) FROM staging.appointments)
        WHEN 'doctors' THEN (SELECT COUNT(*) FROM staging.doctors)
        WHEN 'branches' THEN (SELECT COUNT(*) FROM staging.branches)
        WHEN 'billing' THEN (SELECT COUNT(*) FROM staging.billing)
        WHEN 'lab_reports' THEN (SELECT COUNT(*) FROM staging.lab_reports)
        WHEN 'prescriptions' THEN (SELECT COUNT(*) FROM staging.prescriptions)
        WHEN 'surgeries' THEN (SELECT COUNT(*) FROM staging.surgeries)
    END AS record_count
FROM information_schema.tables t
WHERE t.table_schema = 'staging'
  AND t.table_type = 'BASE TABLE'
ORDER BY t.table_name;


-- 2. PRIMARY IDENTIFIER UNIQUENESS

SELECT
    'patients' AS table_name,
    'patient_id' AS identifier,
    COUNT(*) AS total_records,
    COUNT(DISTINCT patient_id) AS unique_identifiers
FROM staging.patients

UNION ALL

SELECT
    'appointments',
    'case_id',
    COUNT(*),
    COUNT(DISTINCT case_id)
FROM staging.appointments

UNION ALL

SELECT
    'doctors',
    'doctor_id',
    COUNT(*),
    COUNT(DISTINCT doctor_id)
FROM staging.doctors

UNION ALL

SELECT
    'branches',
    'branch_id',
    COUNT(*),
    COUNT(DISTINCT branch_id)
FROM staging.branches

UNION ALL

SELECT
    'billing',
    'claim_id',
    COUNT(*),
    COUNT(DISTINCT claim_id)
FROM staging.billing

UNION ALL

SELECT
    'lab_reports',
    'report_id',
    COUNT(*),
    COUNT(DISTINCT report_id)
FROM staging.lab_reports

UNION ALL

SELECT
    'prescriptions',
    'bill_id',
    COUNT(*),
    COUNT(DISTINCT bill_id)
FROM staging.prescriptions

UNION ALL

SELECT
    'surgeries',
    'case_id',
    COUNT(*),
    COUNT(DISTINCT case_id)
FROM staging.surgeries

ORDER BY table_name;


-- 3. EMPTY IDENTIFIER CHECKS

SELECT
    'patients' AS table_name,
    COUNT(*) FILTER (
        WHERE patient_id IS NULL OR BTRIM(patient_id) = ''
    ) AS empty_identifier_count
FROM staging.patients

UNION ALL

SELECT
    'appointments',
    COUNT(*) FILTER (
        WHERE case_id IS NULL OR BTRIM(case_id) = ''
    )
FROM staging.appointments

UNION ALL

SELECT
    'doctors',
    COUNT(*) FILTER (
        WHERE doctor_id IS NULL OR BTRIM(doctor_id) = ''
    )
FROM staging.doctors

UNION ALL

SELECT
    'branches',
    COUNT(*) FILTER (
        WHERE branch_id IS NULL OR BTRIM(branch_id) = ''
    )
FROM staging.branches

UNION ALL

SELECT
    'billing',
    COUNT(*) FILTER (
        WHERE claim_id IS NULL OR BTRIM(claim_id) = ''
    )
FROM staging.billing

UNION ALL

SELECT
    'lab_reports',
    COUNT(*) FILTER (
        WHERE report_id IS NULL OR BTRIM(report_id) = ''
    )
FROM staging.lab_reports

UNION ALL

SELECT
    'prescriptions',
    COUNT(*) FILTER (
        WHERE bill_id IS NULL OR BTRIM(bill_id) = ''
    )
FROM staging.prescriptions

UNION ALL

SELECT
    'surgeries',
    COUNT(*) FILTER (
        WHERE case_id IS NULL OR BTRIM(case_id) = ''
    )
FROM staging.surgeries

ORDER BY table_name;


-- 4. VERIFY ALL STAGING COLUMNS USE TEXT

SELECT
    COUNT(*) AS total_columns,
    COUNT(*) FILTER (
        WHERE data_type = 'text'
    ) AS text_columns,
    COUNT(*) FILTER (
        WHERE data_type <> 'text'
    ) AS non_text_columns
FROM information_schema.columns
WHERE table_schema = 'staging';
    