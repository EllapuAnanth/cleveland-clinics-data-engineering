
from pathlib import Path
import pandas as pd


# ==================================================
# 1. PROJECT CONFIGURATION
# ==================================================

PROJECT_DIR = Path(__file__).resolve().parents[2]
RAW_DATA_DIR = PROJECT_DIR / "raw_data"


# ==================================================
# 2. ID COLUMNS TO INVESTIGATE
# ==================================================

id_columns = {
    "patients.csv": ["Patient ID"],

    "appointments.csv": [
        "Serial No",
        "Case ID",
        "Patient ID",
        "Branch ID",
        "Requested Doctor ID",
        "Consulted Doctor ID"
    ],

    "doctors.csv": [
        "Sl. No",
        "Doctor ID",
        "Practicing Branch"
    ],

    "branches.csv": [
        "Sl. No",
        "Branch ID"
    ],

    "billing.csv": [
        "Claim ID",
        "Patient ID",
        "Case ID",
        "Branch ID"
    ],

    "lab_reports.csv": [
        "Serial No",
        "Report ID",
        "Case ID",
        "Patient ID",
        "Branch ID"
    ],

    "prescriptions.csv": [
        "Serial No",
        "Bill ID",
        "Patient ID",
        "Doctor ID"
    ],

    "surgeries.csv": [
        "Serial No",
        "Case ID",
        "Patient ID",
        "Doctor ID",
        "Branch ID"
    ]
}


# ==================================================
# 3. ID PROFILING
# ==================================================

print("=" * 80)
print("CLEVELAND CLINICS - ID PROFILING")
print("=" * 80)

for filename, columns in id_columns.items():

    file_path = RAW_DATA_DIR / filename

    print("\n" + "=" * 80)
    print(f"DATASET: {filename}")
    print("=" * 80)

    df = pd.read_csv(file_path, encoding="utf-8-sig")

    for column in columns:

        if column not in df.columns:
            print(f"\nColumn not found: {column}")
            continue

        values = df[column].dropna().astype("string").str.strip()

        total_records = len(values)
        distinct_count = values.nunique()
        repeated_count = total_records - distinct_count

        unique_percentage = (
            (distinct_count / total_records) * 100
            if total_records > 0 else 0
        )

        print(f"\nID COLUMN: {column}")
        print(f"Total records       : {total_records}")
        print(f"Distinct IDs        : {distinct_count}")
        print(f"Repeated occurrences: {repeated_count}")
        print(f"Unique percentage  : {unique_percentage:.2f}%")

        # ID length analysis
        print("\nID LENGTH DISTRIBUTION:")
        print(values.str.len().value_counts().sort_index().to_string())

        # Sample repeated IDs
        repeated_ids = values[values.duplicated(keep=False)]

        if not repeated_ids.empty:
            print("\nSAMPLE REPEATED IDs:")
            print(
                repeated_ids.drop_duplicates().head(10).to_list()
            )
        else:
            print("\nNo repeated IDs found.")


# ==================================================
# 4. COMPLETION
# ==================================================

print("\n" + "=" * 80)
print("ID PROFILING COMPLETED")
print("=" * 80)
