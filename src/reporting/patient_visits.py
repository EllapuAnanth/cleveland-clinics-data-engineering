
import pandas as pd

from src.loading.db_connection import get_connection


def generate_patient_visits_report(output_path):

    connection = None

    try:
        connection = get_connection()

        query = """
            SELECT
                patient_id,
                date_of_registration,
                date_of_first_consultation,
                date_of_latest_consultation,
                overall_satisfaction_rating,
                admission,
                surgery_underwent,
                total_number_of_visits

            FROM hospital.patients

            ORDER BY total_number_of_visits DESC,
                     patient_id;
        """

        df = pd.read_sql_query(query, connection)

        df.to_excel(
            output_path,
            index=False,
            sheet_name="Patient Visits",
            engine="openpyxl"
        )

        print("Patient visits report generated.")
        print(f"Records exported: {len(df)}")
        print(f"Output file: {output_path}")

        return len(df)

    finally:
        if connection:
            connection.close()
