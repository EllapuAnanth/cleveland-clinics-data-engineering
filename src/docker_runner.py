
from src.loading.db_connection import get_connection
from src.loading.load_csv_to_postgres import (
    DATASET_MAPPING,
    load_csv_to_staging
)
from src.etl.extract import run_etl
from src.reporting.generate_reports import generate_all_reports


def load_staging_data():
    connection = None

    try:
        connection = get_connection()
        connection.autocommit = False

        total_records = 0

        for csv_filename, table_name in DATASET_MAPPING.items():
            count = load_csv_to_staging(
                connection,
                csv_filename,
                table_name
            )

            total_records += count
            print(
                f"Loaded {count:,} records into staging.{table_name}"
            )

        connection.commit()
        print(f"Total staging records loaded: {total_records:,}")

    except Exception:
        if connection is not None:
            connection.rollback()
        raise

    finally:
        if connection is not None:
            connection.close()


def main():
    print("CLEVELAND CLINICS DOCKER PIPELINE STARTED")

    load_staging_data()
    run_etl()
    generate_all_reports()

    print("DOCKER PIPELINE COMPLETED SUCCESSFULLY")


if __name__ == "__main__":
    main()
