-- Project: Job Market Analysis
-- Task 5: Top Paying Job Titles

SELECT
    title,
    COUNT(*) AS job_count,
    ROUND(AVG(salary_yearly::numeric), 2) AS average_salary
FROM raw_job_postings
WHERE title IS NOT NULL
  AND salary_yearly IS NOT NULL
  AND TRIM(salary_yearly) ~ '^[0-9]+(\.[0-9]+)?$'
GROUP BY title
HAVING COUNT(*) >= 5
ORDER BY average_salary DESC
LIMIT 10;