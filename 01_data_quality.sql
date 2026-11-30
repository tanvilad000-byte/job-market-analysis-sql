--test line
-- Project: Job Market Analysis
-- Task 1: Data Quality Analysis

-- 1. Total number of job postings
SELECT COUNT(*) AS total_records
FROM raw_job_postings;

-- 2. Check missing job titles
SELECT COUNT(*) AS missing_titles
FROM raw_job_postings
WHERE title IS NULL;

-- 3. Check missing company names
SELECT COUNT(*) AS missing_company_names
FROM raw_job_postings
WHERE company_name IS NULL;

-- 4. Check missing locations
SELECT COUNT(*) AS missing_locations
FROM raw_job_postings
WHERE location IS NULL;

-- 5. Check missing standardized salaries
SELECT COUNT(*) AS missing_salaries
FROM raw_job_postings
WHERE salary_year_avg IS NULL;
