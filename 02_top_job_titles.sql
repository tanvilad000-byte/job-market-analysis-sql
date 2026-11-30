
-- Project: Job Market Analysis
-- Task 2: Top 10 Job Titles

SELECT
    title,
    COUNT(*) AS job_count
FROM raw_job_postings
WHERE title IS NOT NULL
GROUP BY title
ORDER BY job_count DESC
LIMIT 10;
