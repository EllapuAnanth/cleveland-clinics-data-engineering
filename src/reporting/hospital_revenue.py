
import pandas as pd

from src.loading.db_connection import get_connection


def generate_hospital_revenue_report(output_path):

    connection = None

    try:
        connection = get_connection()

        detail_query = """
            SELECT
                claim_id,
                patient_id,
                branch_id,
                total_bill,
                insurance_provider,
                amount_covered,
                out_of_pocket_expenses,
                claim_status
            FROM hospital.billing
            ORDER BY total_bill DESC, claim_id;
        """

        summary_query = """
            SELECT
                COUNT(*) AS total_claims,
                SUM(total_bill) AS total_billed_amount,
                SUM(amount_covered) AS total_amount_covered,
                SUM(out_of_pocket_expenses) AS total_out_of_pocket
            FROM hospital.billing;
        """

        status_query = """
            SELECT
                claim_status,
                COUNT(*) AS claim_count,
                SUM(total_bill) AS total_billed_amount
            FROM hospital.billing
            GROUP BY claim_status
            ORDER BY claim_status;
        """

        details_df = pd.read_sql_query(
            detail_query, connection
        )

        summary_df = pd.read_sql_query(
            summary_query, connection
        )

        status_df = pd.read_sql_query(
            status_query, connection
        )

        with pd.ExcelWriter(
            output_path,
            engine="openpyxl"
        ) as writer:

            summary_df.to_excel(
                writer,
                sheet_name="Revenue Summary",
                index=False
            )

            status_df.to_excel(
                writer,
                sheet_name="Claim Status",
                index=False
            )

            details_df.to_excel(
                writer,
                sheet_name="Billing Details",
                index=False
            )

        print("Hospital revenue report generated.")
        print(f"Billing records exported: {len(details_df)}")
        print(f"Output file: {output_path}")

        return len(details_df)

    finally:
        if connection:
            connection.close()
