
-- ============================================================
-- PROJECT: Cleveland Clinics Data Engineering
-- FILE: 01_create_final_tables.sql
-- PURPOSE: Create the eight final hospital tables
-- SCHEMA: hospital
-- ============================================================

BEGIN;

-- 1. PATIENTS
CREATE TABLE IF NOT EXISTS hospital.patients (
    sl_no INTEGER,
    patient_id VARCHAR(20) PRIMARY KEY,
    date_of_registration DATE,
    date_of_first_consultation DATE,
    date_of_latest_consultation DATE,
    overall_satisfaction_rating SMALLINT,
    admission TEXT,
    surgery_underwent TEXT,
    total_number_of_visits INTEGER
);

-- 2. BRANCHES
CREATE TABLE IF NOT EXISTS hospital.branches (
    sl_no INTEGER,
    branch_id VARCHAR(20) PRIMARY KEY,
    location TEXT,
    ot_available TEXT,
    inhouse_anesthetician TEXT,
    no_of_ots INTEGER,
    inhouse_pharmacy TEXT,
    inhouse_nutritionist TEXT,
    inpatient_rooms INTEGER,
    luxury_suite_rooms TEXT,
    prayer_room TEXT,
    kids_play_area TEXT
);

-- 3. DOCTORS
CREATE TABLE IF NOT EXISTS hospital.doctors (
    sl_no INTEGER,
    doctor_name TEXT,
    doctor_id VARCHAR(20) PRIMARY KEY,
    specialization TEXT,
    qualification TEXT,
    surgery_experience INTEGER,
    practicing_branch VARCHAR(20),
    other_branches_visited TEXT,

    CONSTRAINT fk_doctors_practicing_branch
        FOREIGN KEY (practicing_branch)
        REFERENCES hospital.branches (branch_id)
);

-- 4. APPOINTMENTS
CREATE TABLE IF NOT EXISTS hospital.appointments (
    serial_no INTEGER PRIMARY KEY,
    case_id VARCHAR(30),
    patient_id VARCHAR(20),
    branch_id VARCHAR(20),
    date_of_consultation DATE,
    requested_doctor_id VARCHAR(20),
    consulted_doctor_id VARCHAR(20),
    reason_for_visit TEXT,
    diagnosis TEXT,
    prescribed_medication TEXT,
    followup_required TEXT,
    nutritionist_recommended TEXT
);

-- 5. BILLING
CREATE TABLE IF NOT EXISTS hospital.billing (
    serial_no INTEGER,
    claim_id VARCHAR(30) PRIMARY KEY,
    patient_id VARCHAR(20),
    case_id VARCHAR(30),
    branch_id VARCHAR(20),
    total_bill NUMERIC(12,2),
    insurance_provider TEXT,
    amount_covered NUMERIC(12,2),
    out_of_pocket_expenses NUMERIC(12,2),
    claim_status TEXT
);

-- 6. LAB REPORTS
CREATE TABLE IF NOT EXISTS hospital.lab_reports (
    serial_no INTEGER,
    report_id VARCHAR(30) PRIMARY KEY,
    case_id VARCHAR(30),
    patient_id VARCHAR(20),
    branch_id VARCHAR(20),
    test_name TEXT,
    test_date DATE,
    result TEXT
);

-- 7. PRESCRIPTIONS
CREATE TABLE IF NOT EXISTS hospital.prescriptions (
    serial_no INTEGER,
    bill_id VARCHAR(30) PRIMARY KEY,
    patient_id VARCHAR(20),
    doctor_id VARCHAR(20),
    medication_name TEXT,
    dosage TEXT,
    quantity INTEGER,
    pharmacy_availability TEXT,
    issued_date DATE
);

-- 8. SURGERIES
CREATE TABLE IF NOT EXISTS hospital.surgeries (
    serial_no INTEGER PRIMARY KEY,
    case_id VARCHAR(30),
    patient_id VARCHAR(20),
    doctor_id VARCHAR(20),
    branch_id VARCHAR(20),
    surgery_type TEXT,
    surgery_date DATE,
    anesthesia_type TEXT,
    surgery_outcome TEXT,
    surgery_duration_hours INTEGER,
    recovery_period_days INTEGER
);

COMMIT;

-- ============================================================
-- END OF SCRIPT
-- ============================================================
