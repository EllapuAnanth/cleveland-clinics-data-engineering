
from decimal import Decimal

import pandas as pd
from psycopg2.extras import execute_values

from src.loading.db_connection import get_connection


# --------------------------------------------------
# 1. DATASET CONFIGURATION
# --------------------------------------------------

DATASETS = [
    {
        "name": "branches",
        "date_columns": [],
        "integer_columns": [
            "sl_no", "no_of_ots", "inpatient_rooms"
        ],
        "decimal_columns": [],
        "columns": [
            "sl_no", "branch_id", "location", "ot_available",
            "inhouse_anesthetician", "no_of_ots",
            "inhouse_pharmacy", "inhouse_nutritionist",
            "inpatient_rooms", "luxury_suite_rooms",
            "prayer_room", "kids_play_area"
        ]
    },
    {
        "name": "doctors",
        "date_columns": [],
        "integer_columns": ["sl_no", "surgery_experience"],
        "decimal_columns": [],
        "columns": [
            "sl_no", "doctor_name", "doctor_id", "specialization",
            "qualification", "surgery_experience",
            "practicing_branch", "other_branches_visited"
        ]
    },
    {
        "name": "patients",
        "date_columns": [
            "date_of_registration",
            "date_of_first_consultation",
            "date_of_latest_consultation"
        ],
        "integer_columns": [
            "sl_no", "overall_satisfaction_rating",
            "total_number_of_visits"
        ],
        "decimal_columns": [],
        "columns": [
            "sl_no", "patient_id", "date_of_registration",
            "date_of_first_consultation",
            "date_of_latest_consultation",
            "overall_satisfaction_rating", "admission",
            "surgery_underwent", "total_number_of_visits"
        ]
    },
    {
        "name": "appointments",
        "date_columns": ["date_of_consultation"],
        "integer_columns": ["serial_no"],
        "decimal_columns": [],
        "columns": [
            "serial_no", "case_id", "patient_id", "branch_id",
            "date_of_consultation", "requested_doctor_id",
            "consulted_doctor_id", "reason_for_visit",
            "diagnosis", "prescribed_medication",
            "followup_required", "nutritionist_recommended"
        ]
    },
    {
        "name": "billing",
        "date_columns": [],
        "integer_columns": ["serial_no"],
        "decimal_columns": [
            "total_bill", "amount_covered",
            "out_of_pocket_expenses"
        ],
        "columns": [
            "serial_no", "claim_id", "patient_id", "case_id",
            "branch_id", "total_bill", "insurance_provider",
            "amount_covered", "out_of_pocket_expenses",
            "claim_status"
        ]
    },
    {
        "name": "lab_reports",
        "date_columns": ["test_date"],
        "integer_columns": ["serial_no"],
        "decimal_columns": [],
        "columns": [
            "serial_no", "report_id", "case_id", "patient_id",
            "branch_id", "test_name", "test_date", "result"
        ]
    },
    {
        "name": "prescriptions",
        "date_columns": ["issued_date"],
        "integer_columns": ["serial_no", "quantity"],
        "decimal_columns": [],
        "columns": [
            "serial_no", "bill_id", "patient_id", "doctor_id",
            "medication_name", "dosage", "quantity",
            "pharmacy_availability", "issued_date"
        ]
    },
    {
        "name": "surgeries",
        "date_columns": ["surgery_date"],
        "integer_columns": [
            "serial_no", "surgery_duration_hours",
            "recovery_period_days"
        ],
        "decimal_columns": [],
        "columns": [
            "serial_no", "case_id", "patient_id", "doctor_id",
            "branch_id", "surgery_type", "surgery_date",
            "anesthesia_type", "surgery_outcome",
            "surgery_duration_hours", "recovery_period_days"
        ]
    }
]


# --------------------------------------------------
# 2. TRANSFORM ONE DATASET
# --------------------------------------------------

def transform_dataset(df, config):

    for column in config["date_columns"]:
        df[column] = pd.to_datetime(
            df[column],
            format="%m/%d/%Y",
            errors="raise"
        ).dt.date

    for column in config["integer_columns"]:
        df[column] = pd.to_numeric(
            df[column],
            errors="raise"
        ).astype(int)

    for column in config["decimal_columns"]:
        df[column] = df[column].apply(
            lambda value: Decimal(str(value))
        )

    return df


# --------------------------------------------------
# 3. LOAD ONE DATASET INTO FINAL TABLE
# --------------------------------------------------

def load_dataset(connection, config):

    table_name = config["name"]

    print(f"\nProcessing: {table_name}")

    # Extract from staging
    query = f"""
        SELECT *
        FROM staging.{table_name};
    """

    df = pd.read_sql_query(query, connection)

    extracted_count = len(df)
    print(f"Extracted records: {extracted_count}")

    # Transform
    df = transform_dataset(df, config)

    columns = config["columns"]
    records = list(
        df[columns].itertuples(index=False, name=None)
    )

    # Load into final table
    column_names = ", ".join(columns)

    insert_query = f"""
        INSERT INTO hospital.{table_name} ({column_names})
        VALUES %s;
    """

    with connection.cursor() as cursor:
        execute_values(
            cursor,
            insert_query,
            records,
            page_size=1000
        )

    # Verify this table's inserted count
    with connection.cursor() as cursor:
        cursor.execute(
            f"SELECT COUNT(*) FROM hospital.{table_name};"
        )
        inserted_count = cursor.fetchone()[0]

    if inserted_count != extracted_count:
        raise ValueError(
            f"{table_name}: expected {extracted_count} records, "
            f"but found {inserted_count}."
        )

    print(f"Loaded records: {inserted_count}")

    return inserted_count


# --------------------------------------------------
# 4. RUN COMPLETE ETL PIPELINE
# --------------------------------------------------

def run_etl():

    connection = None

    try:
        connection = get_connection()

        print("Cleveland Clinics ETL started.")

        # Clear all final tables together.
        # All tables are included so the doctors -> branches
        # foreign-key dependency is respected.
        with connection.cursor() as cursor:
            cursor.execute("""
                TRUNCATE TABLE
                    hospital.doctors,
                    hospital.branches,
                    hospital.patients,
                    hospital.appointments,
                    hospital.billing,
                    hospital.lab_reports,
                    hospital.prescriptions,
                    hospital.surgeries;
            """)

        total_records = 0

        for config in DATASETS:
            total_records += load_dataset(
                connection,
                config
            )

        connection.commit()

        print("\nETL PIPELINE COMPLETED SUCCESSFULLY.")
        print(f"Total records loaded: {total_records}")

    except Exception as error:

        if connection:
            connection.rollback()

        print("\nETL PIPELINE FAILED.")
        print(f"Error: {error}")
        print("All changes in this ETL transaction were rolled back.")

        raise

    finally:
        if connection:
            connection.close()


if __name__ == "__main__":
    run_etl()
    