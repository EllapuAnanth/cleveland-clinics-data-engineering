# Cleveland Clinics Data Engineering Project

### End-to-End ETL Pipeline | PostgreSQL | Data Quality Analysis | Automated Reporting

A hands-on Data Engineering project that processes hospital datasets using Python, Pandas and PostgreSQL. The project covers data profiling, ETL pipeline development, database design, data quality validation and automated Excel reporting.

## Project Overview

The project uses eight hospital CSV datasets containing 37,600 records and 79 columns.

The datasets include:
- Patients
- Appointments
- Doctors
- Branches
- Billing
- Laboratory Reports
- Prescriptions
- Surgeries

## Technology Stack

- **Programming:** Python 3.13
- **Data Processing:** Pandas
- **Database:** PostgreSQL
- **Connectivity:** Psycopg2, Python-dotenv
- **Reporting:** Openpyxl, Excel
- **Development:** VS Code, pgAdmin 4
- **Version Control:** Git, GitHub
- **Containerization:** Docker, Docker Compose
- **Automation:** Windows Task Scheduler

## Project Architecture

CSV Files → Data Profiling → PostgreSQL Staging → ETL Processing → Final Tables → Data Validation → Excel Reports

## Key Features

- Developed a reusable Python ETL pipeline.
- Loaded 37,600 records into PostgreSQL.
- Investigated inconsistent identifiers using SQL and FULL OUTER JOIN.
- Implemented primary key, NULL, date, numeric and categorical validation.
- Generated automated Excel reports.
- Implemented date-wise logging and report organization.
- Configured Docker and Docker Compose for the project environment.

## Generated Reports

1. Patient Visits Report
2. Hospital Revenue Report
3. Common Diagnoses Report

## Repository Structure

```text
cleveland_clinics_project/
├── docker/
│   └── init/
├── docs/
│   └── README.md
├── sql/
│   ├── analysis/
│   ├── databases/
│   └── staging/
├── src/
│   ├── etl/
│   ├── loading/
│   ├── profiling/
│   └── reporting/
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
└── requirements.txt
```

## Getting Started

1. Clone this repository.
2. Install the required Python packages using `pip install -r requirements.txt`.
3. Configure your database credentials using `.env.example` as a reference.
4. Configure PostgreSQL and the required environment variables.
5. Run the project using the provided Python scripts or Docker Compose configuration.

**Important:** The original datasets, environment credentials, generated reports and logs are excluded from this public repository.

## Documentation

For detailed project documentation, including implementation steps, SQL analysis, validation results, execution instructions and troubleshooting, refer to [`docs/README.md`](docs/README.md).

## Author

**Ellapu Ananth**

B.Tech – Computer Science and Engineering | 2026

Interested in Data Engineering, Python, SQL and Cloud Technologies.
