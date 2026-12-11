
-- =====================================================
-- CLEVELAND CLINICS DATA ENGINEERING PROJECT
-- Create Eight Staging Tables
-- =====================================================

BEGIN;


-- 1. PATIENTS
CREATE TABLE staging.patients (
    sl_no TEXT,
    patient_id TEXT,
    date_of_registration TEXT,
    date_of_first_consultation TEXT,
    date_of_latest_consultation TEXT,
    overall_satisfaction_rating TEXT,
    admission TEXT,
    surgery_underwent TEXT,
    total_number_of_visits TEXT
);


-- 2. APPOINTMENTS
CREATE TABLE staging.appointments (
    serial_no TEXT,
    case_id TEXT,
    patient_id TEXT,
    branch_id TEXT,
    date_of_consultation TEXT,
    requested_doctor_id TEXT,
    consulted_doctor_id TEXT,
    reason_for_visit TEXT,
    diagnosis TEXT,
    prescribed_medication TEXT,
    followup_required TEXT,
    nutritionist_recommended TEXT
);


-- 3. DOCTORS
CREATE TABLE staging.doctors (
    sl_no TEXT,
    doctor_name TEXT,
    doctor_id TEXT,
    specialization TEXT,
    qualification TEXT,
    surgery_experience TEXT,
    practicing_branch TEXT,
    other_branches_visited TEXT
);


-- 4. BRANCHES
CREATE TABLE staging.branches (
    sl_no TEXT,
    branch_id TEXT,
    location TEXT,
    ot_available TEXT,
    inhouse_anesthetician TEXT,
    no_of_ots TEXT,
    inhouse_pharmacy TEXT,
    inhouse_nutritionist TEXT,
    inpatient_rooms TEXT,
    luxury_suite_rooms TEXT,
    prayer_room TEXT,
    kids_play_area TEXT
);


-- 5. BILLING
CREATE TABLE staging.billing (
    serial_no TEXT,
    claim_id TEXT,
    patient_id TEXT,
    case_id TEXT,
    branch_id TEXT,
    total_bill TEXT,
    insurance_provider TEXT,
    amount_covered TEXT,
    out_of_pocket_expenses TEXT,
    claim_status TEXT
);


-- 6. LAB REPORTS
CREATE TABLE staging.lab_reports (
    serial_no TEXT,
    report_id TEXT,
    case_id TEXT,
    patient_id TEXT,
    branch_id TEXT,
    test_name TEXT,
    test_date TEXT,
    result TEXT
);


-- 7. PRESCRIPTIONS
CREATE TABLE staging.prescriptions (
    serial_no TEXT,
    bill_id TEXT,
    patient_id TEXT,
    doctor_id TEXT,
    medication_name TEXT,
    dosage TEXT,
    quantity TEXT,
    pharmacy_availability TEXT,
    issued_date TEXT
);


-- 8. SURGERIES
CREATE TABLE staging.surgeries (
    serial_no TEXT,
    case_id TEXT,
    patient_id TEXT,
    doctor_id TEXT,
    branch_id TEXT,
    surgery_type TEXT,
    surgery_date TEXT,
    anesthesia_type TEXT,
    surgery_outcome TEXT,
    surgery_duration_hours TEXT,
    recovery_period_days TEXT
);


COMMIT;


-- =====================================================
-- VERIFY STAGING TABLE CREATION
-- =====================================================

SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'staging'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;
