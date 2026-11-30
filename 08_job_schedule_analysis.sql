-- Project: Job Market Analysis
-- Advanced Analysis 2: Job Schedule Analysis

-- 1. Exact job schedule distribution
SELECT
    schedule_type,
    COUNT(*) AS job_count
FROM raw_job_postings
WHERE schedule_type IS NOT NULL
GROUP BY schedule_type
ORDER BY job_count DESC;

-- 2. Jobs mentioning each schedule type
SELECT
    COUNT(*) FILTER (
        WHERE schedule_type ILIKE '%Full-time%'
    ) AS full_time_jobs,

    COUNT(*) FILTER (
        WHERE schedule_type ILIKE '%Part-time%'
    ) AS part_time_jobs,

    COUNT(*) FILTER (
        WHERE schedule_type ILIKE '%Internship%'
    ) AS internship_jobs,

    COUNT(*) FILTER (
        WHERE schedule_type ILIKE '%Contractor%'
    ) AS contractor_jobs,

    COUNT(*) FILTER (
        WHERE schedule_type ILIKE '%Temp work%'
    ) AS temp_work_jobs,

    COUNT(*) AS total_jobs
FROM raw_job_postings;