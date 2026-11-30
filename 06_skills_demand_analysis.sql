-- Project: Job Market Analysis
-- Task 6: In-Demand Skills Analysis

SELECT
    TRIM(skill) AS skill,
    COUNT(*) AS job_count
FROM raw_job_postings,
LATERAL regexp_split_to_table(
    REPLACE(
        REPLACE(
            REPLACE(description_tokens, '[', ''),
            ']', ''
        ),
        '''', ''
    ),
    ','
) AS skill
WHERE description_tokens IS NOT NULL
  AND description_tokens <> '[]'
  AND TRIM(skill) <> ''
GROUP BY TRIM(skill)
ORDER BY job_count DESC
LIMIT 20;