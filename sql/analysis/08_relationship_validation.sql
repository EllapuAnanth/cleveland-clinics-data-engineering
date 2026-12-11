
-- =========================================================
-- CLEVELAND CLINICS
-- CANDIDATE RELATIONSHIP VALIDATION
-- =========================================================

WITH reference_ids AS (

    -- PATIENT REFERENCES
    SELECT 'appointments.patient_id -> patients.patient_id' AS relationship,
           patient_id AS reference_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'billing.patient_id -> patients.patient_id', patient_id
    FROM hospital.billing

    UNION ALL
    SELECT 'lab_reports.patient_id -> patients.patient_id', patient_id
    FROM hospital.lab_reports

    UNION ALL
    SELECT 'prescriptions.patient_id -> patients.patient_id', patient_id
    FROM hospital.prescriptions

    UNION ALL
    SELECT 'surgeries.patient_id -> patients.patient_id', patient_id
    FROM hospital.surgeries

    -- BRANCH REFERENCES
    UNION ALL
    SELECT 'appointments.branch_id -> branches.branch_id', branch_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'billing.branch_id -> branches.branch_id', branch_id
    FROM hospital.billing

    UNION ALL
    SELECT 'lab_reports.branch_id -> branches.branch_id', branch_id
    FROM hospital.lab_reports

    UNION ALL
    SELECT 'surgeries.branch_id -> branches.branch_id', branch_id
    FROM hospital.surgeries

    UNION ALL
    SELECT 'doctors.practicing_branch -> branches.branch_id',
           practicing_branch
    FROM hospital.doctors

    -- DOCTOR REFERENCES
    UNION ALL
    SELECT 'appointments.requested_doctor_id -> doctors.doctor_id',
           requested_doctor_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'appointments.consulted_doctor_id -> doctors.doctor_id',
           consulted_doctor_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'prescriptions.doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.prescriptions

    UNION ALL
    SELECT 'surgeries.doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.surgeries

    -- CASE REFERENCES
    UNION ALL
    SELECT 'billing.case_id -> appointments.case_id', case_id
    FROM hospital.billing

    UNION ALL
    SELECT 'lab_reports.case_id -> appointments.case_id', case_id
    FROM hospital.lab_reports

    UNION ALL
    SELECT 'surgeries.case_id -> appointments.case_id', case_id
    FROM hospital.surgeries
),

valid_ids AS (

    SELECT 'appointments.patient_id -> patients.patient_id' AS relationship,
           patient_id AS valid_id
    FROM hospital.patients

    UNION ALL
    SELECT 'billing.patient_id -> patients.patient_id', patient_id
    FROM hospital.patients

    UNION ALL
    SELECT 'lab_reports.patient_id -> patients.patient_id', patient_id
    FROM hospital.patients

    UNION ALL
    SELECT 'prescriptions.patient_id -> patients.patient_id', patient_id
    FROM hospital.patients

    UNION ALL
    SELECT 'surgeries.patient_id -> patients.patient_id', patient_id
    FROM hospital.patients

    UNION ALL
    SELECT 'appointments.branch_id -> branches.branch_id', branch_id
    FROM hospital.branches

    UNION ALL
    SELECT 'billing.branch_id -> branches.branch_id', branch_id
    FROM hospital.branches

    UNION ALL
    SELECT 'lab_reports.branch_id -> branches.branch_id', branch_id
    FROM hospital.branches

    UNION ALL
    SELECT 'surgeries.branch_id -> branches.branch_id', branch_id
    FROM hospital.branches

    UNION ALL
    SELECT 'doctors.practicing_branch -> branches.branch_id', branch_id
    FROM hospital.branches

    UNION ALL
    SELECT 'appointments.requested_doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.doctors

    UNION ALL
    SELECT 'appointments.consulted_doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.doctors

    UNION ALL
    SELECT 'prescriptions.doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.doctors

    UNION ALL
    SELECT 'surgeries.doctor_id -> doctors.doctor_id', doctor_id
    FROM hospital.doctors

    UNION ALL
    SELECT 'billing.case_id -> appointments.case_id', case_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'lab_reports.case_id -> appointments.case_id', case_id
    FROM hospital.appointments

    UNION ALL
    SELECT 'surgeries.case_id -> appointments.case_id', case_id
    FROM hospital.appointments
),

distinct_references AS (
    SELECT DISTINCT
        relationship,
        NULLIF(BTRIM(reference_id), '') AS reference_id
    FROM reference_ids
    WHERE NULLIF(BTRIM(reference_id), '') IS NOT NULL
),

distinct_valid_ids AS (
    SELECT DISTINCT
        relationship,
        NULLIF(BTRIM(valid_id), '') AS valid_id
    FROM valid_ids
    WHERE NULLIF(BTRIM(valid_id), '') IS NOT NULL
),

relationship_counts AS (
    SELECT
        r.relationship,
        COUNT(*) AS distinct_reference_ids,
        COUNT(v.valid_id) AS matched_distinct_ids,
        COUNT(*) - COUNT(v.valid_id) AS unmatched_distinct_ids
    FROM distinct_references r
    LEFT JOIN distinct_valid_ids v
        ON r.relationship = v.relationship
       AND r.reference_id = v.valid_id
    GROUP BY r.relationship
)

SELECT
    relationship,
    distinct_reference_ids,
    matched_distinct_ids,
    unmatched_distinct_ids
FROM relationship_counts
ORDER BY relationship;
