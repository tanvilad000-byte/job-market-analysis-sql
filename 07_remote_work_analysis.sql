-- Project: Job Market Analysis
-- Advanced Analysis 1: Remote Work Analysis

-- 1. Work arrangement distribution
SELECT
    work_from_home,
    COUNT(*) AS job_count
FROM raw_job_postings
GROUP BY work_from_home
ORDER BY job_count DESC;

-- 2. Remote, non-remote and unspecified jobs
SELECT
    COUNT(*) FILTER (
        WHERE work_from_home = 'True'
    ) AS remote_jobs,

    COUNT(*) FILTER (
        WHERE work_from_home = 'False'
    ) AS non_remote_jobs,

    COUNT(*) FILTER (
        WHERE work_from_home IS NULL
    ) AS unspecified_jobs,

    COUNT(*) AS total_jobs
FROM raw_job_postings;