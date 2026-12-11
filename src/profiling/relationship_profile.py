
from pathlib import Path
import pandas as pd


# ==================================================
# 1. PROJECT CONFIGURATION
# ==================================================

PROJECT_DIR = Path(__file__).resolve().parents[2]
RAW_DATA_DIR = PROJECT_DIR / "raw_data"


# ==================================================
# 2. LOAD ALL DATASETS
# Read IDs as strings to preserve their formats
# ==================================================

datasets = {}

for file_path in RAW_DATA_DIR.glob("*.csv"):
    datasets[file_path.name] = pd.read_csv(
        file_path,
        dtype="string",
        encoding="utf-8-sig"
    )


# ==================================================
# 3. DEFINE POTENTIAL RELATIONSHIPS
# ==================================================

relationships = [

    # Patient relationships
    ("patients.csv", "Patient ID",
     "appointments.csv", "Patient ID"),

    ("patients.csv", "Patient ID",
     "billing.csv", "Patient ID"),

    ("patients.csv", "Patient ID",
     "lab_reports.csv", "Patient ID"),

    ("patients.csv", "Patient ID",
     "prescriptions.csv", "Patient ID"),

    ("patients.csv", "Patient ID",
     "surgeries.csv", "Patient ID"),

    # Doctor relationships
    ("doctors.csv", "Doctor ID",
     "appointments.csv", "Requested Doctor ID"),

    ("doctors.csv", "Doctor ID",
     "appointments.csv", "Consulted Doctor ID"),

    ("doctors.csv", "Doctor ID",
     "prescriptions.csv", "Doctor ID"),

    ("doctors.csv", "Doctor ID",
     "surgeries.csv", "Doctor ID"),

    # Branch relationships
    ("branches.csv", "Branch ID",
     "appointments.csv", "Branch ID"),

    ("branches.csv", "Branch ID",
     "billing.csv", "Branch ID"),

    ("branches.csv", "Branch ID",
     "lab_reports.csv", "Branch ID"),

    ("branches.csv", "Branch ID",
     "surgeries.csv", "Branch ID"),

    ("branches.csv", "Branch ID",
     "doctors.csv", "Practicing Branch"),

    # Case relationships
    ("appointments.csv", "Case ID",
     "billing.csv", "Case ID"),

    ("appointments.csv", "Case ID",
     "lab_reports.csv", "Case ID"),

    ("appointments.csv", "Case ID",
     "surgeries.csv", "Case ID"),

    # Exploratory comparison only:
    # Similar business meaning is not yet established.
    ("billing.csv", "Claim ID",
     "prescriptions.csv", "Bill ID"),
]


# ==================================================
# 4. NORMALIZE ID VALUES FOR COMPARISON
# ==================================================

def get_id_values(df, column):

    return set(
        df[column]
        .dropna()
        .str.strip()
        .loc[lambda values: values != ""]
    )


# ==================================================
# 5. COMPARE RELATIONSHIPS
# ==================================================

print("=" * 90)
print("CLEVELAND CLINICS - CROSS DATASET RELATIONSHIP ANALYSIS")
print("=" * 90)


for master_file, master_col, ref_file, ref_col in relationships:

    master_ids = get_id_values(
        datasets[master_file],
        master_col
    )

    reference_ids = get_id_values(
        datasets[ref_file],
        ref_col
    )

    matched_ids = master_ids.intersection(reference_ids)

    unmatched_ids = reference_ids.difference(master_ids)

    total_ids = len(reference_ids)

    matching_percentage = (
        len(matched_ids) / total_ids * 100
        if total_ids > 0 else 0
    )

    print("\n" + "-" * 90)

    print(f"MASTER: {master_file} -> {master_col}")
    print(f"REFERENCE: {ref_file} -> {ref_col}")

    print(f"\nMaster distinct IDs      : {len(master_ids)}")
    print(f"Reference distinct IDs   : {total_ids}")
    print(f"Matched distinct IDs     : {len(matched_ids)}")
    print(f"Unmatched distinct IDs   : {len(unmatched_ids)}")

    print(f"Matching percentage      : {matching_percentage:.2f}%")

    print("\nSAMPLE UNMATCHED IDs:")

    print(sorted(unmatched_ids)[:10])


# ==================================================
# 6. COMPLETION
# ==================================================

print("\n" + "=" * 90)
print("RELATIONSHIP ANALYSIS COMPLETED")
print("=" * 90)
