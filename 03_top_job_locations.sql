-- Project: Job Market Analysis
-- Task 3: Top 10 Job Locations

SELECT
    TRIM(location) AS clean_location,
    COUNT(*) AS job_count
FROM raw_job_postings
WHERE location IS NOT NULL
GROUP BY TRIM(location)
ORDER BY job_count DESC
LIMIT 10;