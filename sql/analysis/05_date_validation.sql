
-- =====================================================
-- CLEVELAND CLINICS
-- DATE VALIDATION FOR ALL 8 TABLES
-- =====================================================

-- 1. PATIENTS
SELECT
    'patients' AS table_name,
    'date_of_registration' AS date_column,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE date_of_registration IS NULL
    ) AS null_dates,
    COUNT(*) FILTER (
        WHERE date_of_registration > CURRENT_DATE
    ) AS future_dates
FROM hospital.patients

UNION ALL

SELECT
    'patients',
    'date_of_first_consultation',
    COUNT(*),
    COUNT(*) FILTER (
        WHERE date_of_first_consultation IS NULL
    ),
    COUNT(*) FILTER (
        WHERE date_of_first_consultation > CURRENT_DATE
    )
FROM hospital.patients

UNION ALL

SELECT
    'patients',
    'date_of_latest_consultation',
    COUNT(*),
    COUNT(*) FILTER (
        WHERE date_of_latest_consultation IS NULL
    ),
    COUNT(*) FILTER (
        WHERE date_of_latest_consultation > CURRENT_DATE
    )
FROM hospital.patients

UNION ALL

-- 2. APPOINTMENTS
SELECT
    'appointments',
    'date_of_consultation',
    COUNT(*),
    COUNT(*) FILTER (
        WHERE date_of_consultation IS NULL
    ),
    COUNT(*) FILTER (
        WHERE date_of_consultation > CURRENT_DATE
    )
FROM hospital.appointments

UNION ALL

-- 3. DOCTORS
SELECT
    'doctors',
    'no date column',
    COUNT(*),
    0,
    0
FROM hospital.doctors

UNION ALL

-- 4. BRANCHES
SELECT
    'branches',
    'no date column',
    COUNT(*),
    0,
    0
FROM hospital.branches

UNION ALL

-- 5. BILLING
SELECT
    'billing',
    'no date column',
    COUNT(*),
    0,
    0
FROM hospital.billing

UNION ALL

-- 6. LAB REPORTS
SELECT
    'lab_reports',
    'test_date',
    COUNT(*),
    COUNT(*) FILTER (WHERE test_date IS NULL),
    COUNT(*) FILTER (WHERE test_date > CURRENT_DATE)
FROM hospital.lab_reports

UNION ALL

-- 7. PRESCRIPTIONS
SELECT
    'prescriptions',
    'issued_date',
    COUNT(*),
    COUNT(*) FILTER (WHERE issued_date IS NULL),
    COUNT(*) FILTER (WHERE issued_date > CURRENT_DATE)
FROM hospital.prescriptions

UNION ALL

-- 8. SURGERIES
SELECT
    'surgeries',
    'surgery_date',
    COUNT(*),
    COUNT(*) FILTER (WHERE surgery_date IS NULL),
    COUNT(*) FILTER (WHERE surgery_date > CURRENT_DATE)
FROM hospital.surgeries

ORDER BY table_name, date_column;


-- =====================================================
-- PATIENT DATE SEQUENCE VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS total_patients,

    COUNT(*) FILTER (
        WHERE date_of_first_consultation >
              date_of_latest_consultation
    ) AS invalid_consultation_sequences,

    COUNT(*) FILTER (
        WHERE date_of_registration >
              date_of_first_consultation
    ) AS registration_after_first_consultation

FROM hospital.patients;
