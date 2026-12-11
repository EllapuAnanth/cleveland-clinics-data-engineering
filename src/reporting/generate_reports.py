
import logging
import time
from datetime import datetime
from pathlib import Path

from src.reporting.patient_visits import (
    generate_patient_visits_report
)

from src.reporting.hospital_revenue import (
    generate_hospital_revenue_report
)

from src.reporting.common_diagnoses import (
    generate_common_diagnoses_report
)


# --------------------------------------------------
# 1. PROJECT DIRECTORY
# --------------------------------------------------

PROJECT_ROOT = Path(__file__).resolve().parents[2]

REPORTS_DIR = PROJECT_ROOT / "reports"
LOGS_DIR = PROJECT_ROOT / "logs"


# --------------------------------------------------
# 2. CREATE OUTPUT DIRECTORIES
# --------------------------------------------------

def create_output_directories():

    execution_time = datetime.now()
    date_folder = execution_time.strftime("%Y-%m-%d")

    # Create date-wise report folder
    report_folder = REPORTS_DIR / date_folder
    report_folder.mkdir(parents=True, exist_ok=True)

    # Create logs folder
    LOGS_DIR.mkdir(parents=True, exist_ok=True)

    # Create date-wise log file
    log_file = LOGS_DIR / f"{date_folder}.log"

    return report_folder, log_file


# --------------------------------------------------
# 3. CONFIGURE LOGGING
# --------------------------------------------------

def configure_logging(log_file):

    logger = logging.getLogger("cleveland_reporting")
    logger.setLevel(logging.INFO)
    logger.propagate = False

    # Remove previously attached handlers
    for handler in logger.handlers[:]:
        handler.close()
        logger.removeHandler(handler)

    file_handler = logging.FileHandler(
        log_file,
        mode="a",
        encoding="utf-8"
    )

    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(message)s",
        datefmt="%Y-%m-%d %H:%M:%S"
    )

    file_handler.setFormatter(formatter)
    logger.addHandler(file_handler)

    return logger


# --------------------------------------------------
# 4. GENERATE ALL THREE REPORTS
# --------------------------------------------------

def generate_all_reports():

    start_time = time.perf_counter()

    report_folder, log_file = create_output_directories()

    logger = configure_logging(log_file)

    logger.info("========================================")
    logger.info("CLEVELAND CLINICS REPORT GENERATION STARTED")
    logger.info("Report folder: %s", report_folder)

    reports = [
        (
            "Patient Visits",
            "patient_visits.xlsx",
            generate_patient_visits_report
        ),
        (
            "Hospital Revenue",
            "hospital_revenue.xlsx",
            generate_hospital_revenue_report
        ),
        (
            "Common Diagnoses",
            "common_diagnoses.xlsx",
            generate_common_diagnoses_report
        )
    ]

    successful_reports = 0
    failed_reports = 0
    total_records_processed = 0

    try:

        for report_name, filename, report_function in reports:

            output_path = report_folder / filename

            logger.info("Starting report: %s", report_name)

            try:

                records_processed = report_function(output_path)

                successful_reports += 1
                total_records_processed += records_processed

                logger.info(
                    "SUCCESS | Report: %s | Records processed: %s | File: %s",
                    report_name,
                    records_processed,
                    output_path
                )

            except Exception:

                failed_reports += 1

                logger.exception(
                    "FAILED | Report: %s",
                    report_name
                )

        # Calculate execution duration
        execution_duration = time.perf_counter() - start_time

        overall_status = (
            "SUCCESS"
            if failed_reports == 0
            else "PARTIAL FAILURE"
        )

        # Log final execution summary
        logger.info("----------------------------------------")
        logger.info("OVERALL STATUS: %s", overall_status)
        logger.info("Successful reports: %s", successful_reports)
        logger.info("Failed reports: %s", failed_reports)
        logger.info(
            "Total records processed: %s",
            total_records_processed
        )
        logger.info(
            "Execution duration: %.2f seconds",
            execution_duration
        )
        logger.info("========================================")

        # Display summary in terminal
        print("\nREPORT GENERATION SUMMARY")
        print("-------------------------")

        print(f"Successful reports: {successful_reports}")
        print(f"Failed reports: {failed_reports}")

        print(
            f"Total records processed: "
            f"{total_records_processed}"
        )

        print(
            f"Execution duration: "
            f"{execution_duration:.2f} seconds"
        )

        print(f"Report folder: {report_folder}")
        print(f"Log file: {log_file}")
        print(f"Overall status: {overall_status}")

        if failed_reports > 0:

            raise RuntimeError(
                f"{failed_reports} report(s) failed. "
                "Check the execution log."
            )

    finally:

        # Close logging handlers
        for handler in logger.handlers[:]:
            handler.close()
            logger.removeHandler(handler)


# --------------------------------------------------
# 5. MAIN EXECUTION
# --------------------------------------------------

if __name__ == "__main__":

    generate_all_reports()
