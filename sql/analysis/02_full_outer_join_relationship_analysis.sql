
-- ================================================================
-- CLEVELAND CLINICS DATA ENGINEERING PROJECT
-- COMPLETE CROSS-DATASET RELATIONSHIP ANALYSIS
--
-- Purpose:
-- Investigate candidate ID relationships across all 8 datasets
-- using FULL OUTER JOIN.
--
-- Important:
-- 1. Original staging records are not modified.
-- 2. Empty identifiers are excluded from comparisons.
-- 3. Duplicate IDs are reduced to distinct IDs for comparison.
-- 4. No relationship is automatically declared valid.
-- ================================================================

WITH

-- ================================================================
-- 1. NORMALIZE AND COLLECT DISTINCT IDENTIFIERS
-- ================================================================

patients_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.patients
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

appointments_patient_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.appointments
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

billing_patient_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.billing
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

lab_patient_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.lab_reports
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

prescription_patient_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.prescriptions
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

surgery_patient_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(patient_id), '') AS id
    FROM staging.surgeries
    WHERE NULLIF(BTRIM(patient_id), '') IS NOT NULL
),

doctors_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(doctor_id), '') AS id
    FROM staging.doctors
    WHERE NULLIF(BTRIM(doctor_id), '') IS NOT NULL
),

requested_doctor_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(requested_doctor_id), '') AS id
    FROM staging.appointments
    WHERE NULLIF(BTRIM(requested_doctor_id), '') IS NOT NULL
),

consulted_doctor_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(consulted_doctor_id), '') AS id
    FROM staging.appointments
    WHERE NULLIF(BTRIM(consulted_doctor_id), '') IS NOT NULL
),

prescription_doctor_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(doctor_id), '') AS id
    FROM staging.prescriptions
    WHERE NULLIF(BTRIM(doctor_id), '') IS NOT NULL
),

surgery_doctor_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(doctor_id), '') AS id
    FROM staging.surgeries
    WHERE NULLIF(BTRIM(doctor_id), '') IS NOT NULL
),

branches_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(branch_id), '') AS id
    FROM staging.branches
    WHERE NULLIF(BTRIM(branch_id), '') IS NOT NULL
),

appointment_branch_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(branch_id), '') AS id
    FROM staging.appointments
    WHERE NULLIF(BTRIM(branch_id), '') IS NOT NULL
),

billing_branch_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(branch_id), '') AS id
    FROM staging.billing
    WHERE NULLIF(BTRIM(branch_id), '') IS NOT NULL
),

lab_branch_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(branch_id), '') AS id
    FROM staging.lab_reports
    WHERE NULLIF(BTRIM(branch_id), '') IS NOT NULL
),

surgery_branch_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(branch_id), '') AS id
    FROM staging.surgeries
    WHERE NULLIF(BTRIM(branch_id), '') IS NOT NULL
),

doctor_branch_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(practicing_branch), '') AS id
    FROM staging.doctors
    WHERE NULLIF(BTRIM(practicing_branch), '') IS NOT NULL
),

appointment_case_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(case_id), '') AS id
    FROM staging.appointments
    WHERE NULLIF(BTRIM(case_id), '') IS NOT NULL
),

billing_case_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(case_id), '') AS id
    FROM staging.billing
    WHERE NULLIF(BTRIM(case_id), '') IS NOT NULL
),

lab_case_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(case_id), '') AS id
    FROM staging.lab_reports
    WHERE NULLIF(BTRIM(case_id), '') IS NOT NULL
),

surgery_case_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(case_id), '') AS id
    FROM staging.surgeries
    WHERE NULLIF(BTRIM(case_id), '') IS NOT NULL
),

billing_claim_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(claim_id), '') AS id
    FROM staging.billing
    WHERE NULLIF(BTRIM(claim_id), '') IS NOT NULL
),

prescription_bill_ids AS (
    SELECT DISTINCT NULLIF(BTRIM(bill_id), '') AS id
    FROM staging.prescriptions
    WHERE NULLIF(BTRIM(bill_id), '') IS NOT NULL
),

-- ================================================================
-- 2. FULL OUTER JOIN ALL 18 CANDIDATE RELATIONSHIPS
-- ================================================================

comparisons AS (

    -- PATIENT RELATIONSHIPS

    SELECT 'patients - appointments (patient_id)' AS relationship,
           l.id AS left_id, r.id AS right_id
    FROM patients_ids l
    FULL OUTER JOIN appointments_patient_ids r ON l.id = r.id

    UNION ALL

    SELECT 'patients - billing (patient_id)',
           l.id, r.id
    FROM patients_ids l
    FULL OUTER JOIN billing_patient_ids r ON l.id = r.id

    UNION ALL

    SELECT 'patients - lab_reports (patient_id)',
           l.id, r.id
    FROM patients_ids l
    FULL OUTER JOIN lab_patient_ids r ON l.id = r.id

    UNION ALL

    SELECT 'patients - prescriptions (patient_id)',
           l.id, r.id
    FROM patients_ids l
    FULL OUTER JOIN prescription_patient_ids r ON l.id = r.id

    UNION ALL

    SELECT 'patients - surgeries (patient_id)',
           l.id, r.id
    FROM patients_ids l
    FULL OUTER JOIN surgery_patient_ids r ON l.id = r.id


    -- DOCTOR RELATIONSHIPS

    UNION ALL

    SELECT 'doctors - appointments (requested_doctor_id)',
           l.id, r.id
    FROM doctors_ids l
    FULL OUTER JOIN requested_doctor_ids r ON l.id = r.id

    UNION ALL

    SELECT 'doctors - appointments (consulted_doctor_id)',
           l.id, r.id
    FROM doctors_ids l
    FULL OUTER JOIN consulted_doctor_ids r ON l.id = r.id

    UNION ALL

    SELECT 'doctors - prescriptions (doctor_id)',
           l.id, r.id
    FROM doctors_ids l
    FULL OUTER JOIN prescription_doctor_ids r ON l.id = r.id

    UNION ALL

    SELECT 'doctors - surgeries (doctor_id)',
           l.id, r.id
    FROM doctors_ids l
    FULL OUTER JOIN surgery_doctor_ids r ON l.id = r.id


    -- BRANCH RELATIONSHIPS

    UNION ALL

    SELECT 'branches - appointments (branch_id)',
           l.id, r.id
    FROM branches_ids l
    FULL OUTER JOIN appointment_branch_ids r ON l.id = r.id

    UNION ALL

    SELECT 'branches - billing (branch_id)',
           l.id, r.id
    FROM branches_ids l
    FULL OUTER JOIN billing_branch_ids r ON l.id = r.id

    UNION ALL

    SELECT 'branches - lab_reports (branch_id)',
           l.id, r.id
    FROM branches_ids l
    FULL OUTER JOIN lab_branch_ids r ON l.id = r.id

    UNION ALL

    SELECT 'branches - surgeries (branch_id)',
           l.id, r.id
    FROM branches_ids l
    FULL OUTER JOIN surgery_branch_ids r ON l.id = r.id

    UNION ALL

    SELECT 'branches - doctors (practicing_branch)',
           l.id, r.id
    FROM branches_ids l
    FULL OUTER JOIN doctor_branch_ids r ON l.id = r.id


    -- CASE ID RELATIONSHIPS

    UNION ALL

    SELECT 'appointments - billing (case_id)',
           l.id, r.id
    FROM appointment_case_ids l
    FULL OUTER JOIN billing_case_ids r ON l.id = r.id

    UNION ALL

    SELECT 'appointments - lab_reports (case_id)',
           l.id, r.id
    FROM appointment_case_ids l
    FULL OUTER JOIN lab_case_ids r ON l.id = r.id

    UNION ALL

    SELECT 'appointments - surgeries (case_id)',
           l.id, r.id
    FROM appointment_case_ids l
    FULL OUTER JOIN surgery_case_ids r ON l.id = r.id


    -- BILLING / PRESCRIPTION RELATIONSHIP
    -- This is an exploratory candidate, not a confirmed relationship.

    UNION ALL

    SELECT 'billing - prescriptions (claim_id / bill_id)',
           l.id, r.id
    FROM billing_claim_ids l
    FULL OUTER JOIN prescription_bill_ids r ON l.id = r.id
),

-- ================================================================
-- 3. SUMMARIZE MATCHED AND UNMATCHED IDENTIFIERS
-- ================================================================

relationship_summary AS (

    SELECT
        relationship,

        COUNT(*) FILTER (
            WHERE left_id IS NOT NULL
              AND right_id IS NOT NULL
        ) AS matched_ids,

        COUNT(*) FILTER (
            WHERE left_id IS NOT NULL
              AND right_id IS NULL
        ) AS left_only_ids,

        COUNT(*) FILTER (
            WHERE left_id IS NULL
              AND right_id IS NOT NULL
        ) AS right_only_ids,

        COUNT(left_id) AS left_distinct_ids,
        COUNT(right_id) AS right_distinct_ids

    FROM comparisons
    GROUP BY relationship
)

-- ================================================================
-- 4. FINAL CONSOLIDATED RESULT
-- ================================================================

SELECT
    relationship,
    matched_ids,
    left_only_ids,
    right_only_ids,
    left_distinct_ids,
    right_distinct_ids,

    ROUND(
        100.0 * matched_ids /
        NULLIF(left_distinct_ids, 0),
        2
    ) AS left_match_percentage,

    ROUND(
        100.0 * matched_ids /
        NULLIF(right_distinct_ids, 0),
        2
    ) AS right_match_percentage,

    CASE
        WHEN matched_ids = 0
            THEN 'NO MATCHES'

        WHEN left_only_ids = 0
         AND right_only_ids = 0
            THEN 'COMPLETE ID MATCH'

        ELSE 'PARTIAL ID MATCH'
    END AS initial_assessment

FROM relationship_summary
ORDER BY relationship;
