-- Project: Job Market Analysis
-- Task 4: Salary Analysis

-- 1. Salary data availability
SELECT
    COUNT(*) AS total_jobs,
    COUNT(salary_yearly) AS jobs_with_yearly_salary,
    COUNT(*) - COUNT(salary_yearly) AS jobs_without_yearly_salary,
    ROUND(
        COUNT(salary_yearly) * 100.0 / COUNT(*), 2
    ) AS salary_available_percentage
FROM raw_job_postings;

-- 2. Yearly salary statistics
SELECT
    COUNT(*) AS salary_records,
    ROUND(MIN(salary_yearly::numeric), 2) AS minimum_salary,
    ROUND(MAX(salary_yearly::numeric), 2) AS maximum_salary,
    ROUND(AVG(salary_yearly::numeric), 2) AS average_salary,
    ROUND(
        PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY salary_yearly::numeric)::numeric,
        2
    ) AS median_salary
FROM raw_job_postings
WHERE salary_yearly IS NOT NULL
  AND TRIM(salary_yearly) ~ '^[0-9]+(\.[0-9]+)?$';