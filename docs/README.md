
# Cleveland Clinics Data Engineering Project

## End-to-End Data Engineering Pipeline, Data Quality Analysis and Automated Excel Reporting

**Technology Stack:** Python 3.13, Pandas, PostgreSQL, pgAdmin 4, Psycopg2, Python-dotenv, Openpyxl, VS Code and Windows Task Scheduler.

---

# Table of Contents

1. [Introduction](#1-introduction)
2. [Problem Statement](#2-problem-statement)
3. [Project Objectives](#3-project-objectives)
4. [Technology Stack](#4-technology-stack)
5. [Dataset Overview](#5-dataset-overview)
6. [Project Architecture](#6-project-architecture)
7. [Dataset Inspection and Profiling](#7-dataset-inspection-and-profiling)
8. [Identifier Inconsistency Analysis](#8-identifier-inconsistency-analysis)
9. [FULL OUTER JOIN Analysis](#9-full-outer-join-analysis)
10. [PostgreSQL Database Design](#10-postgresql-database-design)
11. [ETL Pipeline Implementation](#11-etl-pipeline-implementation)
12. [Data Quality Validation](#12-data-quality-validation)
13. [Automated Excel Reporting](#13-automated-excel-reporting)
14. [Date-wise Logging](#14-date-wise-logging)
15. [Windows Task Scheduler](#15-windows-task-scheduler)
16. [Execution Guide](#16-execution-guide)
17. [Troubleshooting](#17-troubleshooting)
18. [Project Limitations and Future Enhancements](#18-project-limitations-and-future-enhancements)
19. [Final Results and Conclusion](#19-final-results-and-conclusion)
20. [Appendix: Important SQL Queries](#20-appendix-important-sql-queries)

---

# 1. Introduction

The Cleveland Clinics Data Engineering Project is an end-to-end data engineering solution developed using an original hospital dataset containing eight CSV files.

The project focuses on inspecting, profiling, integrating, transforming, storing and analysing hospital-related data using Python and PostgreSQL.

The original dataset contains inconsistent identifiers and relationships between different CSV files. Therefore, an important part of this project is investigating these inconsistencies before designing database relationships.

The project implements a complete ETL workflow:

**CSV Files → Data Profiling → Staging Tables → Data Transformation → Final PostgreSQL Tables → Data Validation → Excel Reports**

The final system generates three automated Excel reports:

1. Patient Visits Report
2. Hospital Revenue Report
3. Common Diagnoses Report

The project also includes date-wise report generation, execution logging and Windows Task Scheduler integration.

---

# 2. Problem Statement

The hospital dataset contains information about patients, appointments, doctors, branches, billing, laboratory reports, prescriptions and surgeries.

However, the original CSV files contain inconsistent identifiers and relationships.

For example:

- Patient IDs in the patients file do not consistently match patient IDs in appointments.
- Doctor IDs in appointments do not match the doctor master table.
- Branch IDs in appointments have several unmatched values.
- Case IDs in appointments do not consistently match case IDs in billing, laboratory reports and surgeries.

These inconsistencies make direct data integration unreliable.

The project investigates these relationships, designs an appropriate relational database, builds an ETL pipeline and generates meaningful analytical reports.

---

# 3. Project Objectives

The main objectives are:

1. Inspect and understand all eight original CSV files.
2. Perform data profiling and identify inconsistencies.
3. Investigate primary keys and candidate foreign-key relationships.
4. Understand and implement FULL OUTER JOIN for relationship analysis.
5. Design staging and final database schemas in PostgreSQL.
6. Develop a reusable Python ETL pipeline.
7. Perform data quality checks and validation.
8. Generate three automated Excel reports.
9. Implement date-wise report storage and execution logging.
10. Configure automated report generation using Windows Task Scheduler.
11. Prepare comprehensive project documentation.

---

# 4. Technology Stack

| Technology | Purpose |
|---|---|
| Python 3.13 | ETL development and report automation |
| Pandas | Data inspection, profiling and transformation |
| PostgreSQL | Relational database |
| pgAdmin 4 | Database management and SQL execution |
| Psycopg2 | Python-PostgreSQL connectivity |
| Python-dotenv | Secure environment configuration |
| Openpyxl | Excel report generation |
| VS Code | Development environment |
| PowerShell | Command execution |
| Windows Task Scheduler | Automated report scheduling |

## 4.1 Environment and Security

Database connection details are maintained in the `.env` file.

The database password must never be hardcoded in Python scripts or committed to GitHub.

The `.gitignore` file excludes sensitive and generated files, including:

- `.env`
- Python cache files
- Virtual environment files, if used
- Generated reports
- Execution logs

---

# 5. Dataset Overview

The project uses the original Cleveland Clinics dataset containing eight CSV files.

## 5.1 Dataset Inventory

| CSV File | Records | Columns |
|---|---:|---:|
| patients.csv | 2,300 | 9 |
| appointments.csv | 12,000 | 12 |
| doctors.csv | 200 | 8 |
| branches.csv | 100 | 12 |
| billing.csv | 5,000 | 10 |
| lab_reports.csv | 7,500 | 8 |
| prescriptions.csv | 9,000 | 9 |
| surgeries.csv | 1,500 | 11 |
| **Total** | **37,600** | **79** |

The original ZIP also contained:

- Problem Statement.docx
- hospital_metadata.docx

The actual CSV headers were inspected and normalized into snake_case naming conventions.

## 5.2 Patients

Contains patient registration and consultation information.

Important columns:

- patient_id
- date_of_registration
- date_of_first_consultation
- date_of_latest_consultation
- overall_satisfaction_rating
- admission
- surgery_underwent
- total_number_of_visits

## 5.3 Appointments

Contains appointment and consultation information.

Important columns:

- serial_no
- case_id
- patient_id
- branch_id
- date_of_consultation
- requested_doctor_id
- consulted_doctor_id
- reason_for_visit
- diagnosis
- prescribed_medication
- followup_required
- nutritionist_recommended

## 5.4 Doctors

Contains doctor information.

Important columns:

- doctor_name
- doctor_id
- specialization
- qualification
- surgery_experience
- practicing_branch
- other_branches_visited

## 5.5 Branches

Contains hospital branch information and available facilities.

Important columns:

- branch_id
- location
- ot_available
- inhouse_anesthetician
- no_of_ots
- inhouse_pharmacy
- inhouse_nutritionist
- inpatient_rooms
- luxury_suite_rooms
- prayer_room
- kids_play_area

## 5.6 Billing

Contains financial and insurance claim information.

Important columns:

- claim_id
- patient_id
- case_id
- branch_id
- total_bill
- insurance_provider
- amount_covered
- out_of_pocket_expenses
- claim_status

## 5.7 Laboratory Reports

Contains laboratory test information.

Important columns:

- report_id
- case_id
- patient_id
- branch_id
- test_name
- test_date
- result

## 5.8 Prescriptions

Contains medication and prescription information.

Important columns:

- bill_id
- patient_id
- doctor_id
- medication_name
- dosage
- quantity
- pharmacy_availability
- issued_date

## 5.9 Surgeries

Contains surgery-related information.

Important columns:

- case_id
- patient_id
- doctor_id
- branch_id
- surgery_type
- surgery_date
- anesthesia_type
- surgery_outcome
- surgery_duration_hours
- recovery_period_days

---

# 6. Project Architecture

The project follows a structured architecture that separates source files, database operations, ETL scripts, reporting scripts and documentation.

## 6.1 Project Folder Structure

```text
cleveland_clinics_project/
│
├── raw_data/
│   ├── patients.csv
│   ├── appointments.csv
│   ├── doctors.csv
│   ├── branches.csv
│   ├── billing.csv
│   ├── lab_reports.csv
│   ├── prescriptions.csv
│   ├── surgeries.csv
│   ├── Problem Statement.docx
│   └── hospital_metadata.docx
│
├── src/
│   ├── profiling/
│   │   ├── dataset_overview.py
│   │   ├── id_profile.py
│   │   └── relationship_profile.py
│   │
│   ├── loading/
│   │   ├── db_connection.py
│   │   └── load_csv_to_postgres.py
│   │
│   ├── etl/
│   │   └── extract.py
│   │
│   └── reporting/
│       ├── patient_visits.py
│       ├── hospital_revenue.py
│       ├── common_diagnoses.py
│       └── generate_reports.py
│
├── sql/
│   ├── database/
│   │   └── 01_create_final_tables.sql
│   │   └── 01_create_schemas.sql
|   |
│   ├── staging/
│   │   └── 01_create_staging_tables.sql
│   │
│   └── analysis/
│       ├── 01_staging_validation.sql
│       ├── 02_full_outer_join_relationship_analysis.sql
│       ├── 03_primary_key_validation.sql
│       ├── 04_null_validation.sql
│       ├── 05_date_validation.sql
│       ├── 06_numeric_validation.sql
│       ├── 07_categorical_validation.sql
│       ├── 08_relationship_validation.sql
│       └── 09_billing_reconciliation.sql
│
├── reports/
│
├── logs/
│
├── docs/
│   └── README.md
│
├── .env
└── .gitignore
```

## 6.2 Database Architecture

Database name:

`cleveland_clinics`

Two schemas were created:

| Schema | Purpose |
|---|---|
| staging | Stores the original imported CSV values |
| hospital | Stores transformed and structured final data |

The staging schema acts as an intermediate landing area between CSV files and final database tables.

---

# 7. Dataset Inspection and Profiling

Data profiling is the process of examining a dataset before integrating or transforming it.

It helps understand:

- Number of records and columns
- Data types
- Missing values
- Duplicate records
- Unique identifiers
- Possible relationships
- Unusual values

## 7.1 Initial Findings

The initial inspection produced the following results:

- Eight CSV files were successfully inspected.
- Total records: 37,600.
- Total columns: 79.
- No fully duplicated rows were identified.
- No missing values were identified in the initial CSV-level null profiling.
- Date columns were initially read as strings.
- Several identifier columns contained repeated or unmatched values.

## 7.2 Identifier Profiling

The following identifier statistics were observed:

| Dataset | Identifier | Total Values | Distinct Values |
|---|---|---:|---:|
| Patients | patient_id | 2,300 | 2,300 |
| Appointments | case_id | 12,000 | 11,994 |
| Appointments | patient_id | 12,000 | 11,986 |
| Appointments | branch_id | 12,000 | 360 |
| Appointments | requested_doctor_id | 12,000 | 12,000 |
| Appointments | consulted_doctor_id | 12,000 | 11,999 |
| Doctors | doctor_id | 200 | 200 |
| Branches | branch_id | 100 | 100 |
| Billing | claim_id | 5,000 | 5,000 |
| Lab Reports | report_id | 7,500 | 7,500 |
| Prescriptions | bill_id | 9,000 | 9,000 |
| Surgeries | serial_no | 1,500 | 1,500 |

These results indicated that several candidate relationships required further investigation.

---

# 8. Identifier Inconsistency Analysis

A relational database uses primary keys and foreign keys to connect tables.

However, matching column names do not automatically guarantee matching identifiers.

For example:

- patients.patient_id
- appointments.patient_id
- billing.patient_id
- lab_reports.patient_id

Although these columns have the same name, their values do not consistently match.

Therefore, relationships were investigated before creating foreign-key constraints.

## 8.1 Relationship Investigation Results

The following 17 candidate relationships were evaluated.

| Candidate Relationship | Distinct Child IDs | Matched | Unmatched |
|---|---:|---:|---:|
| appointments.branch_id → branches.branch_id | 360 | 43 | 317 |
| appointments.consulted_doctor_id → doctors.doctor_id | 11,999 | 0 | 11,999 |
| appointments.patient_id → patients.patient_id | 11,986 | 5 | 11,981 |
| appointments.requested_doctor_id → doctors.doctor_id | 12,000 | 0 | 12,000 |
| billing.branch_id → branches.branch_id | 10 | 1 | 9 |
| billing.case_id → appointments.case_id | 1,445 | 0 | 1,445 |
| billing.patient_id → patients.patient_id | 3,193 | 2 | 3,191 |
| doctors.practicing_branch → branches.branch_id | 87 | 87 | 0 |
| lab_reports.branch_id → branches.branch_id | 10 | 1 | 9 |
| lab_reports.case_id → appointments.case_id | 1,493 | 0 | 1,493 |
| lab_reports.patient_id → patients.patient_id | 3,859 | 1 | 3,858 |
| prescriptions.doctor_id → doctors.doctor_id | 500 | 0 | 500 |
| prescriptions.patient_id → patients.patient_id | 4,167 | 2 | 4,165 |
| surgeries.branch_id → branches.branch_id | 10 | 1 | 9 |
| surgeries.case_id → appointments.case_id | 1,500 | 0 | 1,500 |
| surgeries.doctor_id → doctors.doctor_id | 469 | 0 | 469 |
| surgeries.patient_id → patients.patient_id | 1,292 | 0 | 1,292 |

## 8.2 Final Relationship Decision

Only one relationship was supported across all distinct values tested:

`doctors.practicing_branch → branches.branch_id`

All 87 distinct practicing branch values matched the branch master table.

Therefore, this was the only foreign-key relationship implemented.

Other candidate relationships were not enforced because their matching rates were insufficient.

**Important:** A few matching IDs do not prove that two records represent the same real-world entity. No automatic ID mapping was invented.

---

# 9. FULL OUTER JOIN Analysis

## 9.1 What is FULL OUTER JOIN?

FULL OUTER JOIN is an SQL operation that returns:

1. All matching records from both tables.
2. Records that exist only in the left table.
3. Records that exist only in the right table.

When a record has no match on the opposite side, the missing columns contain NULL.

It is particularly useful for investigating inconsistent identifiers.

## 9.2 Real-Life Example

Imagine two tables.

**Patients table**

| patient_id |
|---|
| P001 |
| P002 |
| P003 |

**Appointments table**

| patient_id |
|---|
| P001 |
| P003 |
| P004 |

A FULL OUTER JOIN produces:

| Patients ID | Appointments ID | Result |
|---|---|---|
| P001 | P001 | Matched |
| P002 | NULL | Patient only |
| P003 | P003 | Matched |
| NULL | P004 | Appointment only |

This tells us:

- P001 and P003 exist in both tables.
- P002 exists only in patients.
- P004 exists only in appointments.

## 9.3 SQL Implementation

```sql
SELECT
    p.patient_id AS patient_master_id,
    a.patient_id AS appointment_patient_id,

    CASE
        WHEN p.patient_id IS NOT NULL
         AND a.patient_id IS NOT NULL
            THEN 'MATCHED'

        WHEN p.patient_id IS NOT NULL
            THEN 'PATIENT_ONLY'

        ELSE 'APPOINTMENT_ONLY'
    END AS match_status

FROM hospital.patients AS p

FULL OUTER JOIN hospital.appointments AS a
    ON p.patient_id = a.patient_id;
```

## 9.4 Why FULL OUTER JOIN Was Important

A normal INNER JOIN would return only matching records.

It would hide unmatched records from both datasets.

FULL OUTER JOIN helped identify:

- Matched identifiers
- Patient-only identifiers
- Appointment-only identifiers
- Potential relationship problems

It is important to understand that FULL OUTER JOIN identifies inconsistencies; it does not automatically correct them.

## 9.5 Important One-to-Many Behaviour

A patient can have multiple appointments.

Therefore, joining patients directly to appointments can return multiple rows for one patient.

This is normal one-to-many behaviour.

For relationship-quality statistics, distinct identifier sets should be compared to avoid confusing repeated appointment rows with unique patient IDs.

---

# 10. PostgreSQL Database Design

PostgreSQL was selected as the relational database for the project.

Database:

`cleveland_clinics`

Schemas:

- staging
- hospital

## 10.1 Staging Schema

The staging schema contains eight tables corresponding to the original CSV files.

All staging columns use TEXT data types.

Reasons:

1. Preserve incoming source values.
2. Avoid premature type-conversion errors.
3. Allow validation before final loading.
4. Keep the original source representation available.

No primary-key or foreign-key constraints were applied to staging tables.

## 10.2 Final Schema

The hospital schema contains eight structured tables.

| Table | Primary Key |
|---|---|
| patients | patient_id |
| appointments | serial_no |
| doctors | doctor_id |
| branches | branch_id |
| billing | claim_id |
| lab_reports | report_id |
| prescriptions | bill_id |
| surgeries | serial_no |

### Why appointments.serial_no?

The appointments table contains 12,000 rows but only 11,994 distinct case IDs.

Therefore, case_id cannot uniquely identify every appointment row.

serial_no was selected as the primary key.

## 10.3 Data Type Selection

| Data | PostgreSQL Type |
|---|---|
| Identifiers | VARCHAR |
| Dates | DATE |
| Counts | INTEGER / SMALLINT |
| Billing amounts | NUMERIC(12,2) |
| Yes/No fields | TEXT |
| Descriptive fields | TEXT |

Identifiers were stored as VARCHAR to preserve their original string representation.

Billing values use NUMERIC(12,2) to avoid floating-point precision problems.

## 10.4 Foreign-Key Decision

Only the following foreign key was created:

```sql
FOREIGN KEY (practicing_branch)
REFERENCES hospital.branches(branch_id)
```

No other relationships were enforced because the identifier investigation did not support them.

---

# 11. ETL Pipeline Implementation

ETL stands for:

- Extract
- Transform
- Load

Our project uses two major loading stages.

```text
Original CSV Files
       |
       v
CSV Extraction
       |
       v
Staging Tables
       |
       v
Data Transformation
       |
       v
Final PostgreSQL Tables
       |
       v
Data Validation
```

## 11.1 Stage 1: CSV to Staging

File:

`src/loading/load_csv_to_postgres.py`

This module:

1. Reads all eight CSV files using Pandas.
2. Reads values as strings.
3. Preserves empty strings during ingestion.
4. Normalizes column names into snake_case.
5. Connects to PostgreSQL using Psycopg2.
6. Loads records into staging tables.

Important Pandas settings:

```python
pd.read_csv(
    file_path,
    dtype=str,
    keep_default_na=False
)
```

`dtype=str` prevents Pandas from automatically interpreting identifier columns as numeric values.

`keep_default_na=False` helps preserve source empty strings instead of automatically converting them to missing values.

### Execution Command

Run from the project root:

```powershell
python -m src.loading.load_csv_to_postgres
```

## 11.2 Database Connection

File:

`src/loading/db_connection.py`

This module handles PostgreSQL connectivity.

Database credentials are loaded from `.env` using Python-dotenv.

The password is never hardcoded into the Python scripts.

## 11.3 Stage 2: Staging to Final Tables

File:

`src/etl/extract.py`

This is the central ETL script.

Responsibilities:

1. Connect to PostgreSQL.
2. Read records from staging tables.
3. Transform date columns.
4. Convert numeric columns.
5. Load records into final hospital tables.
6. Verify record counts.
7. Commit successful transactions.
8. Roll back if an error occurs.

The branches table is loaded before doctors because the doctors table references branches.

### Execution Command

```powershell
python -m src.etl.extract
```

## 11.4 Verified ETL Results

| Table | Records Loaded |
|---|---:|
| appointments | 12,000 |
| billing | 5,000 |
| branches | 100 |
| doctors | 200 |
| lab_reports | 7,500 |
| patients | 2,300 |
| prescriptions | 9,000 |
| surgeries | 1,500 |
| **Total** | **37,600** |

All eight final table counts were independently verified in PostgreSQL.

A Pandas warning appeared when using a Psycopg2 connection directly with `read_sql_query`. It was non-fatal, and the ETL completed successfully with verified record counts.

---

# 12. Data Quality Validation

Data quality validation ensures that the transformed database contains reliable and consistent information.

The following SQL scripts were created under:

`sql/analysis/`

| Script | Purpose |
|---|---|
| 01_staging_validation.sql | Validate staging tables |
| 02_full_outer_join_relationship_analysis.sql | Investigate candidate relationships |
| 03_primary_key_validation.sql | Check primary-key uniqueness |
| 04_null_validation.sql | Identify NULL values |
| 05_date_validation.sql | Validate dates |
| 06_numeric_validation.sql | Validate numeric values |
| 07_categorical_validation.sql | Validate categorical values |
| 08_relationship_validation.sql | Validate candidate relationships |
| 09_billing_reconciliation.sql | Reconcile billing amounts |

## 12.1 Primary-Key Validation

All eight final tables passed primary-key validation.

Results:

- Duplicate primary-key values: 0
- NULL primary-key values: 0

## 12.2 NULL Validation

The final SQL NULL validation returned:

**Total NULL values across all eight final tables: 0**

SQL NULL and an empty string are different concepts and should be checked separately when necessary.

## 12.3 Date Validation

Date columns were identified in:

- patients
- appointments
- lab_reports
- prescriptions
- surgeries

Validation results:

| Check | Result |
|---|---:|
| NULL dates | 0 |
| Future latest-consultation dates | 109 |
| Other future dates | 0 |
| First consultation after latest consultation | 0 |
| Registration after first consultation | 0 |

### Future Date Anomalies

There were 109 future values in:

`patients.date_of_latest_consultation`

These dates extended from November 2026 through June 2028, relative to the validation date of November 17, 2026.

The values were preserved.

We did not automatically update or delete them because the source does not establish whether they represent planned consultations, generated dates or errors.

## 12.4 Numeric Validation

Eleven numeric columns containing 37,100 values were checked.

Rules included:

- Satisfaction rating between 1 and 5.
- Visit counts greater than or equal to zero.
- Room counts greater than or equal to zero.
- Surgery experience greater than or equal to zero.
- Billing amounts greater than or equal to zero.
- Prescription quantity greater than zero.
- Surgery duration greater than zero.
- Recovery days greater than or equal to zero.

Result:

**Invalid numeric values: 0**

## 12.5 Categorical Validation

The Yes/No fields contained only:

- Yes
- No

Billing claim statuses:

| Claim Status | Records |
|---|---:|
| Approved | 1,708 |
| Pending | 1,565 |
| Rejected | 1,727 |
| **Total** | **5,000** |

No unexpected categories were identified in the final validation.

## 12.6 Relationship Validation

Seventeen candidate relationships were evaluated.

Only:

`doctors.practicing_branch → branches.branch_id`

was supported across all distinct values tested.

No unsupported foreign keys were created.

## 12.7 Billing Reconciliation

The billing table contains three important financial columns:

- total_bill
- amount_covered
- out_of_pocket_expenses

The business rule is:

```text
Total Bill = Amount Covered + Out-of-Pocket Expenses
```

Verified results:

| Metric | Value |
|---|---:|
| Total billing records | 5,000 |
| Reconciled records | 5,000 |
| Mismatched records | 0 |
| Total billed amount | 128,137,627.30 |
| Amount covered | 76,698,225.54 |
| Out-of-pocket expenses | 51,439,401.76 |

All 5,000 billing records reconciled successfully.

---

# 13. Automated Excel Reporting

The reporting layer generates exactly three Excel reports.

The reporting modules are stored in:

`src/reporting/`

Files:

```text
src/reporting/
├── patient_visits.py
├── hospital_revenue.py
├── common_diagnoses.py
└── generate_reports.py
```

## 13.1 Patient Visits Report

File:

`patient_visits.py`

Output:

`patient_visits.xlsx`

The report retrieves:

- patient_id
- date_of_registration
- date_of_first_consultation
- date_of_latest_consultation
- overall_satisfaction_rating
- admission
- surgery_underwent
- total_number_of_visits

The records are sorted by:

1. total_number_of_visits in descending order.
2. patient_id.

Verified output:

- Patient records: 2,300
- Columns: 8
- Worksheet: Patient Visits

### Important Reporting Interpretation

This report is a historical patient-level summary.

It is not a report of only the appointments that happened on the report generation date.

The appointment dataset contains records from January 1, 2020, to December 28, 2023.

Because the supplied dataset is fixed and no new daily records are received, daily execution generates a fresh report snapshot of the available historical data.

## 13.2 Hospital Revenue Report

File:

`hospital_revenue.py`

Output:

`hospital_revenue.xlsx`

The workbook contains three worksheets.

### Worksheet 1: Revenue Summary

Contains:

- Total claims
- Total billed amount
- Total amount covered
- Total out-of-pocket expenses

### Worksheet 2: Claim Status

Contains:

- Claim status
- Claim count
- Total billed amount grouped by status

### Worksheet 3: Billing Details

Contains individual billing records:

- claim_id
- patient_id
- branch_id
- total_bill
- insurance_provider
- amount_covered
- out_of_pocket_expenses
- claim_status

Verified billing details:

5,000 records.

## 13.3 Common Diagnoses Report

File:

`common_diagnoses.py`

Output:

`common_diagnoses.xlsx`

The report groups appointments by diagnosis and calculates:

- diagnosis
- appointment_count
- unique_patients

NULL and blank diagnosis values are excluded.

The records are sorted by appointment_count in descending order.

Important: The number of diagnosis categories is different from the number of appointments. The report function returns the number of diagnosis groups, not the total appointment count.

The current implementation groups exact diagnosis text. It does not perform additional case, spelling or terminology standardization.

## 13.4 Central Reporting Controller

File:

`generate_reports.py`

This module coordinates all three reporting functions.

Responsibilities:

1. Resolve the project root directory.
2. Create date-wise report directories.
3. Create date-wise log files.
4. Execute all three report functions.
5. Record successful report generation.
6. Capture exceptions.
7. Calculate execution duration.
8. Display a final execution summary.

### Execution Command

```powershell
python -m src.reporting.generate_reports
```

### Expected Output Structure

```text
reports/
│
├── 2026-11-17/
│   ├── patient_visits.xlsx
│   ├── hospital_revenue.xlsx
│   └── common_diagnoses.xlsx
│
├── 2026-11-18/
│   ├── patient_visits.xlsx
│   ├── hospital_revenue.xlsx
│   └── common_diagnoses.xlsx
│
└── 2026-11-19/
    ├── patient_visits.xlsx
    ├── hospital_revenue.xlsx
    └── common_diagnoses.xlsx
```

Each execution date has its own folder.

The three Excel files are stored directly inside that date folder.

If the script runs more than once on the same date, the existing three Excel files will be overwritten by the later execution. The log file retains entries from multiple executions.

This behaviour follows the selected once-per-day reporting assumption.

---

# 14. Date-wise Logging

Logging records what happens during pipeline execution.

The project uses Python's logging module.

Log directory:

`logs/`

Each execution date has a separate log file.

Example:

```text
logs/
├── 2026-11-17.log
├── 2026-11-18.log
└── 2026-11-19.log
```

## 14.1 Information Recorded

The logging system records:

- Execution timestamp
- Report generation start
- Report name
- Report generation success or failure
- Records processed
- Output file path
- Exceptions and error details
- Number of successful reports
- Number of failed reports
- Overall execution status
- Execution duration

## 14.2 Logging Example

```text
2026-11-17 17:30:00 | INFO | CLEVELAND CLINICS REPORT GENERATION STARTED

2026-11-17 17:30:01 | INFO | Starting report: Patient Visits

2026-11-17 17:30:02 | INFO | SUCCESS | Report: Patient Visits | Records processed: 2300

2026-11-17 17:30:03 | INFO | Starting report: Hospital Revenue

2026-11-17 17:30:04 | INFO | SUCCESS | Report: Hospital Revenue | Records processed: 5000

2026-11-17 17:30:05 | INFO | Starting report: Common Diagnoses

2026-11-17 17:30:06 | INFO | SUCCESS | Report: Common Diagnoses

2026-11-17 17:30:07 | INFO | OVERALL STATUS: SUCCESS

2026-11-17 17:30:07 | INFO | Successful reports: 3

2026-11-17 17:30:07 | INFO | Failed reports: 0
```

The above is an illustrative example of the log structure, not a copied execution log.

## 14.3 Log File Behaviour

The log file is opened in append mode.

Therefore, multiple executions on the same date are recorded in the same date-wise log file.

Logging handlers are closed after execution to prevent duplicate handlers during repeated execution.

---


# 15. Windows Task Scheduler

Windows Task Scheduler is a Windows utility used to execute programs automatically at predefined times or intervals.

In this project, Windows Task Scheduler is used to execute the Python reporting controller automatically once every day.

This removes the need to manually run the report-generation command each day.

## 15.1 Objective

The main objective of scheduling is to automate the daily generation of the three hospital Excel reports.

The scheduled process executes the Python reporting controller, connects to PostgreSQL, retrieves the required data, generates the Excel reports, and records execution details in the corresponding date-wise log file.

## 15.2 Automation Workflow

The automated reporting workflow is:

```text
Windows Task Scheduler
          |
          v
Daily Scheduled Trigger
          |
          v
Start Python Interpreter
          |
          v
Execute Reporting Controller
          |
          v
Connect to PostgreSQL
          |
          v
Retrieve Required Data
          |
          v
Generate Three Excel Reports
          |
          v
Save Reports in Date-wise Folder
          |
          v
Record Execution Details in Log
```

## 15.3 Task Configuration

A daily task was created in Windows Task Scheduler for the Cleveland Clinics reporting process.

The task was configured with the following settings:

| Setting | Configuration |
|---|---|
| Task Name | Cleveland Clinics Daily Report Generation |
| Trigger | Daily |
| Schedule | Once per day at a fixed configured time |
| Action | Start a program |
| Program | Python 3.13 executable |
| Arguments | `-m src.reporting.generate_reports` |
| Start In | Cleveland Clinics project root directory |

The Python executable path and project directory were configured according to the development environment.

The `Start In` directory points to the project root, which contains the `src` directory and `.env` configuration file.

This is important because the reporting modules use Python package imports and require access to the project configuration.

## 15.4 Scheduled Execution Requirements

The following requirements must be satisfied for successful execution:

1. PostgreSQL must be running and accepting connections.
2. The configured Python executable must be accessible.
3. Required Python packages must be installed.
4. The project directory must be accessible.
5. The `.env` file must contain valid database connection settings.
6. The scheduled task must have permission to access the project files and generate reports.

## 15.5 Automation Verification

The Windows Task Scheduler configuration was tested.

The scheduled process successfully executes the report-generation controller and generates the expected report files.

The generated files are stored in date-wise folders under the `reports/` directory.

The corresponding execution details are recorded in date-wise log files under the `logs/` directory.

The following outputs are expected after a successful scheduled execution:

```text
reports/
└── YYYY-MM-DD/
    ├── patient_visits.xlsx
    ├── hospital_revenue.xlsx
    └── common_diagnoses.xlsx

logs/
└── YYYY-MM-DD.log
```

The three Excel reports are generated automatically according to the configured daily schedule.

## 15.6 Benefits of Task Scheduler Integration

The integration provides the following benefits:

- Eliminates the need for manual daily report execution.
- Supports consistent report generation.
- Reduces repetitive manual work.
- Maintains date-wise report organization.
- Maintains date-wise execution logs.
- Helps identify report-generation failures through execution logs.

## 15.7 Final Outcome

Windows Task Scheduler successfully automates the daily execution of the Cleveland Clinics reporting pipeline.

The scheduled task works together with the Python reporting controller and PostgreSQL database to generate the three required Excel reports and maintain execution logs.

This completes the scheduling and automation component of the project.

----


# 16. Execution Guide

This section explains how to set up and execute the Cleveland Clinics Data Engineering Project.

The instructions are organized in the same order as the project workflow, starting with the environment setup and ending with automated Excel report generation.

## 16.1 Prerequisites

Before executing the project, ensure that the following software is installed:

| Software | Purpose |
|---|---|
| Python 3.13 | Execute Python scripts |
| PostgreSQL | Store hospital datasets |
| pgAdmin 4 | Manage the PostgreSQL database |
| VS Code | View and modify project files |
| Windows PowerShell | Execute Python commands |

The following Python libraries are required:

- pandas
- psycopg2-binary
- python-dotenv
- openpyxl

Install the required packages using PowerShell:

```powershell
pip install pandas psycopg2-binary python-dotenv openpyxl
```

## 16.2 Configure Database Credentials

Create a `.env` file in the project root directory.

Add the PostgreSQL connection settings:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=cleveland_clinics
DB_USER=your_database_username
DB_PASSWORD=your_database_password
```

Replace the placeholder values with the appropriate PostgreSQL configuration.

The actual `.env` file must remain private and must not be included in the project submission or committed to a public Git repository.

Use `.env.example` to share the required environment variable names without exposing actual credentials.

## 16.3 Create the PostgreSQL Database

Open pgAdmin 4 and create the database:

```text
cleveland_clinics
```

Connect to the database and ensure that the following schemas are available:

```text
staging
hospital
```

The staging schema stores the original imported CSV values, while the hospital schema stores the transformed final tables.

## 16.4 Create Staging Tables

Open the SQL file:

```text
sql/staging/01_create_staging_tables.sql
```

Execute the script in pgAdmin 4.

This creates eight staging tables corresponding to the original CSV files.

The staging columns use TEXT data types to preserve incoming source values before transformation.

Verify that all eight staging tables have been created successfully.

## 16.5 Create Final Tables

Open the SQL file:

```text
sql/database/01_create_final_tables.sql
```

Execute the script in pgAdmin 4 after ensuring that the required schemas exist.

This creates the eight structured final tables under the `hospital` schema.

The final tables contain appropriate data types, primary keys, and the supported foreign-key relationship.

## 16.6 Load Original CSV Files into Staging

Ensure that all eight original CSV files are available in the `raw_data/` directory.

Open PowerShell in the project root directory.

Execute:

```powershell
python -m src.loading.load_csv_to_postgres
```

The Python loading module:

1. Reads the original CSV files using Pandas.
2. Preserves identifier values as strings.
3. Normalizes column names into snake_case.
4. Connects to PostgreSQL.
5. Loads the records into their corresponding staging tables.

After execution, verify the staging table record counts in pgAdmin 4.

Expected total:

**37,600 records across eight staging tables.**

## 16.7 Execute the ETL Pipeline

After verifying the staging data, execute the central ETL script:

```powershell
python -m src.etl.extract
```

The ETL process:

1. Connects to PostgreSQL.
2. Extracts records from staging tables.
3. Transforms date and numeric columns.
4. Loads transformed records into final hospital tables.
5. Loads branches before doctors to satisfy the supported foreign-key relationship.
6. Verifies final table record counts.
7. Commits successful transactions.
8. Rolls back when an exception occurs.

After execution, verify the final table counts in pgAdmin 4.

Expected total:

**37,600 records across eight final tables.**

## 16.8 Execute Data Quality Validation

Open pgAdmin 4 and connect to the `cleveland_clinics` database.

Navigate to:

```text
sql/analysis/
```

Execute the validation scripts to check:

- Staging table structure and record counts.
- Identifier relationships.
- Primary-key uniqueness.
- NULL values.
- Date validity.
- Numeric values.
- Categorical values.
- Relationship integrity.
- Billing reconciliation.

Compare the results with the documented validation findings in Section 12.

## 16.9 Generate Excel Reports

After confirming that the final hospital tables are available, execute:

```powershell
python -m src.reporting.generate_reports
```

The reporting controller generates exactly three Excel files:

1. `patient_visits.xlsx`
2. `hospital_revenue.xlsx`
3. `common_diagnoses.xlsx`

The reports are saved inside a folder named using the execution date in YYYY-MM-DD format.

Example:

```text
reports/
└── YYYY-MM-DD/
    ├── patient_visits.xlsx
    ├── hospital_revenue.xlsx
    └── common_diagnoses.xlsx
```

The execution log is saved separately:

```text
logs/
└── YYYY-MM-DD.log
```

Verify that all three Excel files have been generated successfully and inspect the corresponding log file.

## 16.10 Automated Daily Execution

The reporting controller has been configured in Windows Task Scheduler.

The task runs once every day at its configured fixed time.

It automatically executes:

```powershell
python -m src.reporting.generate_reports
```

The scheduled process generates the three Excel reports and records the execution details in the corresponding date-wise log file.

The scheduled execution has been tested, and daily report generation has been confirmed.

Refer to Section 15 for the Task Scheduler configuration and automation workflow.

## 16.11 Complete Execution Workflow

The complete execution sequence is:

```text
1. Install Required Software and Python Packages
                     |
                     v
2. Configure PostgreSQL Credentials
                     |
                     v
3. Create PostgreSQL Database
                     |
                     v
4. Create Staging and Hospital Schemas
                     |
                     v
5. Create Staging Tables
                     |
                     v
6. Create Final Tables
                     |
                     v
7. Load CSV Files into Staging
                     |
                     v
8. Execute ETL Pipeline
                     |
                     v
9. Perform Data Quality Validation
                     |
                     v
10. Generate Three Excel Reports
                     |
                     v
11. Verify Date-wise Logs
                     |
                     v
12. Execute Reports Automatically
    Using Windows Task Scheduler
```

Following this sequence allows another user to reproduce the complete data engineering workflow.

---

# 17. Troubleshooting

| Problem | Possible Cause | Solution |
|---|---|---|
| ModuleNotFoundError: No module named 'src' | Script executed directly or command run outside project root | Run using `python -m` from the project root |
| Database connection failure | PostgreSQL stopped or incorrect environment configuration | Verify PostgreSQL service and `.env` variable names |
| Foreign-key violation | Referenced branch not loaded | Load branches before doctors |
| Empty previous-day report | No appointment exists for the requested date | Check the actual date range and reporting requirement |
| Pandas connection warning | Psycopg2 connection passed directly to Pandas | Verify results; consider SQLAlchemy as a future improvement |
| Excel report overwritten | Same date folder reused | Expected with date-only output folders; preserve separate runs if required |
| Future consultation dates | Source contains future date values | Preserve and investigate before correcting |

---


# 18. Project Limitations and Future Enhancements

Although the Cleveland Clinics Data Engineering Project implements an end-to-end data processing and automated reporting workflow, certain limitations exist because of the structure and availability of the original dataset.

## 18.1 Fixed Historical Dataset

The project uses eight original CSV files containing a fixed set of historical hospital records.

No new appointment, billing or other hospital records are automatically received after the initial dataset is loaded.

The verified appointment date range is:

- Earliest appointment: 2020-01-01
- Latest appointment: 2023-12-28
- Total appointments: 12,000

As a result, the scheduled reporting process generates fresh reports from the existing historical database.

These reports represent snapshots of the available data and do not represent newly occurring hospital activity.

## 18.2 Daily Reporting vs. Daily Data Ingestion

Daily report generation and daily data ingestion are two different processes.

**Daily report generation:**

Executes the reporting modules on a scheduled basis and generates three Excel reports using the records currently available in PostgreSQL.

**Daily data ingestion:**

Receives new or modified source records and loads them into the database through an ETL process.

The current project implements scheduled daily report generation. It does not implement continuous or daily ingestion of new hospital records.

A genuine previous-day appointment report would require new appointment records to be received regularly.

Similarly, a genuine daily hospital revenue report would require a verified billing or transaction date. The current dataset does not provide a verified transaction date that can be used for this purpose.

## 18.3 Identifier and Relationship Limitations

The original CSV files contain inconsistent identifiers across several datasets.

The project investigated 17 candidate relationships using FULL OUTER JOIN and identified matched and unmatched identifiers.

Only relationships supported by the investigation were implemented as database foreign-key constraints.

The remaining unmatched identifiers were not automatically corrected or mapped because the original dataset does not provide sufficient evidence to establish their correct relationships.

Resolving these inconsistencies would require reliable source-system information or an approved identifier mapping.

## 18.4 Incremental ETL

Incremental ETL is a technique that loads only new or modified records instead of processing the entire dataset repeatedly.

It is not necessary for the current fixed dataset because no new source records are received automatically.

It could be implemented as a future enhancement when a reliable source of new or updated records becomes available.

For demonstration purposes, synthetic records could be used, but they must be clearly labelled as synthetic and must never be presented as actual hospital records.

## 18.5 Reporting Limitations

The three Excel reports are generated from the available historical records.

Some reporting improvements may require additional business information that is not available in the original dataset.

Examples include:

- Actual daily revenue analysis requires a verified billing or transaction date.
- More accurate patient-level reporting requires reliable patient identifier relationships.
- Standardized diagnosis analysis requires an approved diagnosis mapping or standard coding system.

The current reports therefore reflect the available source data and the relationships that could be reliably established.

## 18.6 Future Enhancements

The following improvements could be considered in future versions:

- Professional Excel formatting and visual summaries.
- Additional historical date-range filters.
- Diagnosis standardization using an approved mapping.
- Incremental ETL when new source records become available.
- Improved database connection handling using SQLAlchemy.
- More detailed execution monitoring and failure notifications.
- Report-period metadata and additional analytical summaries.
- Improved identifier mapping when reliable source-system information becomes available.

These enhancements are outside the scope of the current implementation.

---


# 19. Final Results and Conclusion

The Cleveland Clinics Data Engineering Project successfully implemented an end-to-end data engineering workflow using Python, Pandas and PostgreSQL.

The project started with eight original CSV files containing inconsistent identifiers and relationships. Through systematic dataset inspection, data profiling and relationship investigation, a structured database and automated reporting workflow were developed.

## 19.1 Major Project Accomplishments

The major accomplishments include:

1. Inspected all eight original CSV files.
2. Analysed 37,600 records and 79 columns.
3. Identified inconsistent identifiers and investigated 17 candidate relationships.
4. Used FULL OUTER JOIN to identify matched and unmatched identifiers.
5. Designed staging and final PostgreSQL schemas.
6. Loaded all 37,600 records into PostgreSQL.
7. Implemented a reusable Python ETL pipeline.
8. Performed data quality checks covering primary keys, NULL values, dates, numeric values and categorical values.
9. Investigated relationship integrity and implemented only the supported foreign-key relationship.
10. Successfully reconciled all 5,000 billing records.
11. Developed three automated Excel reporting modules.
12. Implemented date-wise report folders and execution logging.
13. Configured Windows Task Scheduler for daily report generation and verified that the reports are generated by the scheduled process.
14. Prepared comprehensive project documentation.

## 19.2 Final Verified Statistics

| Metric | Result |
|---|---:|
| Original CSV files | 8 |
| Total source records | 37,600 |
| Total source columns | 79 |
| Final PostgreSQL tables | 8 |
| Candidate relationships evaluated | 17 |
| Supported foreign-key relationships | 1 |
| Duplicate primary-key values | 0 |
| NULL values in final tables | 0 |
| Invalid numeric values under tested rules | 0 |
| Billing records reconciled | 5,000 |
| Billing mismatches | 0 |
| Excel reports generated | 3 |
| Scheduled report generation | Implemented |

## 19.3 Final Project Outcome

The project demonstrates how raw hospital data can be transformed into structured, validated and report-ready information.

One of the most important outcomes was understanding that matching column names do not guarantee matching identifiers.

FULL OUTER JOIN helped investigate the relationships between datasets and identify unmatched records. Instead of blindly merging records or inventing relationships, only the relationship supported by the investigation was implemented as a foreign key.

The project also demonstrates the importance of separating raw staging data from transformed final data, validating records after ETL, maintaining execution logs and automating recurring reporting tasks.

The three Excel reports provide analytical outputs based on the available historical dataset:

- Patient Visits Report
- Hospital Revenue Report
- Common Diagnoses Report

The Windows Task Scheduler integration automates the daily generation of these reports without requiring manual execution each day.

## 19.4 Conclusion

The Cleveland Clinics Data Engineering Project provided practical experience in the complete data engineering lifecycle, from raw dataset inspection to automated analytical reporting.

It strengthened practical understanding of Python, Pandas, SQL, PostgreSQL, ETL development, FULL OUTER JOIN, data quality validation, Excel automation and Windows Task Scheduler.

Most importantly, the project demonstrates an evidence-based approach to data engineering: investigate the source data, understand its limitations, make justified integration decisions, validate the results and document the implementation.

The local data engineering implementation is complete, with cloud-based extensions intentionally excluded from the current project scope.

---

# 20. Appendix: Important SQL Queries

## 20.1 Verify Appointment Date Range

```sql
SELECT
    MIN(date_of_consultation) AS earliest_appointment,
    MAX(date_of_consultation) AS latest_appointment,
    COUNT(*) AS total_appointments
FROM hospital.appointments;
```

Verified result:

| Earliest | Latest | Total |
|---|---|---:|
| 2020-01-01 | 2023-12-28 | 12,000 |

## 20.2 Verify Billing Reconciliation

```sql
SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE total_bill =
              amount_covered + out_of_pocket_expenses
    ) AS reconciled_records,

    COUNT(*) FILTER (
        WHERE total_bill <>
              amount_covered + out_of_pocket_expenses
    ) AS mismatched_records,

    SUM(total_bill) AS total_billed,

    SUM(amount_covered) AS total_covered,

    SUM(out_of_pocket_expenses) AS total_out_of_pocket

FROM hospital.billing;
```
**Verified Result:**

| Metric | Result |
|---|---:|
| Total billing records | 5,000 |
| Reconciled records | 5,000 |
| Mismatched records | 0 |
| Total billed | 128,137,627.30 |
| Total covered | 76,698,225.54 |
| Total out-of-pocket | 51,439,401.76 |

## 20.3 Verify Patient and Appointment Relationship

```sql
SELECT
    p.patient_id AS patient_master_id,
    a.patient_id AS appointment_patient_id,

    CASE
        WHEN p.patient_id IS NOT NULL
         AND a.patient_id IS NOT NULL
            THEN 'MATCHED'

        WHEN p.patient_id IS NOT NULL
            THEN 'PATIENT_ONLY'

        ELSE 'APPOINTMENT_ONLY'
    END AS match_status

FROM hospital.patients p

FULL OUTER JOIN hospital.appointments a
    ON p.patient_id = a.patient_id;
```

## 20.4 Historical Appointment Query

```sql
SELECT
    case_id,
    patient_id,
    date_of_consultation,
    diagnosis,
    consulted_doctor_id,
    branch_id

FROM hospital.appointments

WHERE date_of_consultation >= DATE '2020-01-01'
  AND date_of_consultation < DATE '2024-01-01'

ORDER BY
    date_of_consultation,
    case_id;
```
**Important Note:**

A patient may have multiple appointment records. Therefore, this query can return multiple rows for the same patient.

The query is intended to investigate record-level matches, not to produce a one-row-per-patient summary.

For relationship statistics, distinct identifiers should be compared to avoid misleading counts caused by repeated appointment records.
---

**End of Cleveland Clinics Data Engineering Project Documentation**
