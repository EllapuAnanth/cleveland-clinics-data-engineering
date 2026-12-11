
import os
from pathlib import Path

import psycopg2
from dotenv import load_dotenv


# ==========================================
# 1. PROJECT CONFIGURATION
# ==========================================

PROJECT_DIR = Path(__file__).resolve().parents[2]

ENV_FILE = PROJECT_DIR / ".env"

load_dotenv(dotenv_path=ENV_FILE)


# ==========================================
# 2. DATABASE CONNECTION FUNCTION
# ==========================================

def get_connection():

    try:
        connection = psycopg2.connect(
            host=os.getenv("DB_HOST"),
            port=os.getenv("DB_PORT"),
            database=os.getenv("DB_NAME"),
            user=os.getenv("DB_USER"),
            password=os.getenv("DB_PASSWORD")
        )

        return connection

    except psycopg2.Error as error:
        raise RuntimeError(
            "Unable to connect to PostgreSQL. "
            "Check your .env configuration and server status."
        ) from error


# ==========================================
# 3. CONNECTION TEST
# ==========================================

if __name__ == "__main__":

    connection = None

    try:
        connection = get_connection()

        cursor = connection.cursor()

        cursor.execute("""
            SELECT
                current_database(),
                current_user,
                current_schema();
        """)

        result = cursor.fetchone()

        print("=" * 55)
        print("POSTGRESQL CONNECTION SUCCESSFUL")
        print("=" * 55)

        print(f"Database       : {result[0]}")
        print(f"Connected User : {result[1]}")
        print(f"Current Schema : {result[2]}")

        cursor.close()

    except Exception as error:
        print(f"Connection test failed: {error}")

    finally:
        if connection is not None:
            connection.close()
            print("\nDatabase connection closed.")
