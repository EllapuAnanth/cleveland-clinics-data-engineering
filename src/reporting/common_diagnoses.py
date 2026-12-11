
import pandas as pd

from src.loading.db_connection import get_connection


def generate_common_diagnoses_report(output_path):

    connection = None

    try:
        connection = get_connection()

        query = """
            SELECT
                diagnosis,
                COUNT(*) AS appointment_count,
                COUNT(DISTINCT patient_id) AS unique_patients

            FROM hospital.appointments

            WHERE diagnosis IS NOT NULL
              AND TRIM(diagnosis) <> ''

            GROUP BY diagnosis

            ORDER BY appointment_count DESC, diagnosis;
        """

        df = pd.read_sql_query(query, connection)

        df.to_excel(
            output_path,
            index=False,
            sheet_name="Common Diagnoses",
            engine="openpyxl"
        )

        print("Common diagnoses report generated.")
        print(f"Diagnosis categories exported: {len(df)}")
        print(f"Output file: {output_path}")

        return len(df)

    finally:
        if connection:
            connection.close()
