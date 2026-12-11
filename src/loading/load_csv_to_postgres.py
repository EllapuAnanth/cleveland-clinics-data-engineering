
from pathlib import Path

import pandas as pd
from psycopg2.extras import execute_values

from src.loading.db_connection import get_connection


# --------------------------------------------------
# 1. PROJECT CONFIGURATION
# --------------------------------------------------

PROJECT_DIR = Path(__file__).resolve().parents[2]
RAW_DATA_DIR = PROJECT_DIR / "raw_data"

# CSV filename : PostgreSQL staging table
DATASET_MAPPING = {
    "patients.csv": "patients",
    "appointments.csv": "appointments",
    "doctors.csv": "doctors",
    "branches.csv": "branches",
    "billing.csv": "billing",
    "lab_reports.csv": "lab_reports",
    "prescriptions.csv": "prescriptions",
    "surgeries.csv": "surgeries",
}


# --------------------------------------------------
# 2. LOAD ONE CSV INTO ONE STAGING TABLE
# --------------------------------------------------

def load_csv_to_staging(connection, csv_filename, table_name):

    csv_path = RAW_DATA_DIR / csv_filename

    if not csv_path.exists():
        raise FileNotFoundError(
            f"CSV file not found: {csv_path}"
        )

    # Read all columns as strings and preserve source values.
    # Empty CSV cells become empty strings, not the text "nan".
    df = pd.read_csv(
        csv_path,
        dtype=str,
        keep_default_na=False
    )

    if df.columns.duplicated().any():
        raise ValueError(
            f"Duplicate column headers found in {csv_filename}"
        )

    # Convert CSV headers to the naming convention
    # used in our PostgreSQL staging tables.
    df.columns = (
        df.columns
        .str.strip()
        .str.lower()
        .str.replace(r"[^a-z0-9]+", "_", regex=True)
        .str.strip("_")
    )

    columns = list(df.columns)

    if not columns:
        raise ValueError(
            f"No columns found in {csv_filename}"
        )

    # Prepare rows for PostgreSQL insertion.
    rows = list(df.itertuples(index=False, name=None))

    # Delete existing staging records and insert the new data.
    with connection.cursor() as cursor:

        cursor.execute(
            f"TRUNCATE TABLE staging.{table_name};"
        )

        if rows:
            column_sql = ", ".join(
                f'"{column}"' for column in columns
            )

            insert_sql = f"""
                INSERT INTO staging.{table_name}
                ({column_sql})
                VALUES %s
            """

            execute_values(
                cursor,
                insert_sql,
                rows,
                page_size=1000
            )

    return len(rows)


# --------------------------------------------------
# 3. LOAD ALL EIGHT DATASETS
# --------------------------------------------------

def main():

    connection = None

    try:
        connection = get_connection()
        connection.autocommit = False

        total_records = 0

        print("=" * 65)
        print("CLEVELAND CLINICS - STAGING DATA LOAD")
        print("=" * 65)

        for csv_filename, table_name in DATASET_MAPPING.items():

            records_loaded = load_csv_to_staging(
                connection,
                csv_filename,
                table_name
            )

            total_records += records_loaded

            print(
                f"{csv_filename:<25} -> "
                f"staging.{table_name:<20} "
                f"{records_loaded:>8,} records"
            )

        # Commit all eight table loads together.
        connection.commit()

        print("-" * 65)
        print(f"TOTAL RECORDS LOADED: {total_records:,}")
        print("STAGING DATA LOAD COMPLETED SUCCESSFULLY.")

    except Exception as error:

        if connection is not None:
            connection.rollback()

        print("\nSTAGING DATA LOAD FAILED.")
        print(f"Error: {error}")
        print("All changes from this loading run were rolled back.")

    finally:

        if connection is not None:
            connection.close()
            print("\nDatabase connection closed.")


# --------------------------------------------------
# 4. SCRIPT ENTRY POINT
# --------------------------------------------------

if __name__ == "__main__":
    main()
