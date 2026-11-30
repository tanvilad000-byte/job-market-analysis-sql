# Job Market Analysis using SQL

## Project Overview
This project analyzes job market data using PostgreSQL to identify hiring trends, popular job titles, job locations, salary patterns, in-demand skills, remote work opportunities, and job schedule preferences.

The project uses SQL queries to explore and analyze **61,953 job postings** and extract insights that can help understand the data analytics job market.

## Tools & Technologies
- PostgreSQL
- SQL
- pgAdmin 4
- Git and GitHub

## Dataset
- Total records: 61,953 job postings
- Data stored in a PostgreSQL table named `raw_job_postings`
- The dataset contains information about job titles, companies, locations, salaries, work arrangements, job schedules, and skills.

## SQL Analysis

This project includes eight SQL analysis files:

1. **Data Quality Analysis** – Examines missing values and data completeness.
2. **Top Job Titles** – Identifies the most frequently posted job titles.
3. **Top Job Locations** – Finds locations with the highest number of job postings.
4. **Salary Analysis** – Calculates salary statistics, including average and median salary.
5. **Top Paying Job Titles** – Identifies job titles with higher average yearly salaries.
6. **Skills Demand Analysis** – Analyzes frequently requested skills in job descriptions.
7. **Remote Work Analysis** – Examines job postings explicitly marked as remote.
8. **Job Schedule Analysis** – Explores full-time, part-time, internship, contractor, and other schedule types.

## Key Findings

- Analyzed 61,953 job postings.
- Data Analyst is among the most frequently advertised job titles.
- SQL, Excel, Python, Power BI, and Tableau are frequently mentioned skills.
- 27,980 postings are explicitly marked as remote.
- 4,069 postings contain valid yearly salary values for the salary analysis.
- Full-time is the most frequently listed job schedule.

## Data Limitations

- Salary information is unavailable for many job postings.
- Remote-work status is unspecified for some postings; unspecified does not necessarily mean non-remote.
- Some job postings contain multiple schedule types.
- Skill counts represent mentions across postings, so categories may overlap.

## Repository Structure

```text
job-market-analysis-sql/
│
├── 01_data_quality.sql
├── 02_top_job_titles.sql
├── 03_top_job_locations.sql
├── 04_salary_analysis.sql
├── 05_top_paying_job_titles.sql
├── 06_skills_demand_analysis.sql
├── 07_remote_work_analysis.sql
├── 08_job_schedule_analysis.sql
└── README.md
```

## Project Status

SQL analysis completed. Power BI dashboard and final project documentation are in progress.

## Author

B.Sc. Computer Science Student | Aspiring Data Analyst