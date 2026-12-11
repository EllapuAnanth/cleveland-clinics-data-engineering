
from pathlib import Path
import pandas as pd


# ==================================================
# 1. PROJECT PATH CONFIGURATION
# ==================================================

PROJECT_DIR = Path(__file__).resolve().parents[2]
RAW_DATA_DIR = PROJECT_DIR / "raw_data"


# ==================================================
# 2. FIND ALL CSV FILES
# ==================================================

csv_files = sorted(RAW_DATA_DIR.glob("*.csv"))

print("=" * 80)
print("CLEVELAND CLINICS - DATASET INSPECTION")
print("=" * 80)

print(f"\nTotal CSV files found: {len(csv_files)}")


# ==================================================
# 3. INSPECT EACH DATASET
# ==================================================

for file_path in csv_files:

    print("\n" + "=" * 80)
    print(f"DATASET NAME: {file_path.name}")
    print("=" * 80)

    try:

        # Read CSV file
        df = pd.read_csv(file_path, encoding="utf-8-sig")

        # Dataset dimensions
        print("\n1. DATASET DIMENSIONS")
        print(f"Total Rows    : {df.shape[0]}")
        print(f"Total Columns : {df.shape[1]}")

        # Column names
        print("\n2. COLUMN NAMES")

        for column in df.columns:
            print(f"- {column}")

        # Data types
        print("\n3. DATA TYPES")
        print(df.dtypes.to_string())

        # Missing values
        print("\n4. MISSING VALUES")
        print(df.isnull().sum().to_string())

        # Duplicate records
        print("\n5. DUPLICATE ROWS")
        print(df.duplicated().sum())

        # Sample records
        print("\n6. FIRST FIVE RECORDS")
        print(df.head().to_string(index=False))

    except Exception as error:

        print(f"\nERROR: {error}")


# ==================================================
# 4. COMPLETION MESSAGE
# ==================================================

print("\n" + "=" * 80)
print("DATASET INSPECTION COMPLETED")
print("=" * 80)
