-- 1. Overall placement rate and salary distribution (placed students only)
SELECT
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct,
    MIN(salary) AS min_salary,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) AS median_salary,
    ROUND(AVG(salary), 2) AS avg_salary,
    MAX(salary) AS max_salary
FROM campus_recruitment;

-- 2a. Placement rate by work experience
SELECT
    workex,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct,
    ROUND(AVG(salary), 2) AS avg_salary
FROM campus_recruitment
GROUP BY workex
ORDER BY placement_rate_pct DESC;

-- 2b. Placement rate by degree type and MBA specialisation
SELECT
    degree_t,
    specialisation,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct,
    ROUND(AVG(salary), 2) AS avg_salary
FROM campus_recruitment
GROUP BY degree_t, specialisation
ORDER BY degree_t, placement_rate_pct DESC;

-- 2c. Placement rate by employability test score (etest_p) buckets
SELECT
    CASE
        WHEN etest_p < 60 THEN '< 60'
        WHEN etest_p < 70 THEN '60 - 69.99'
        WHEN etest_p < 80 THEN '70 - 79.99'
        WHEN etest_p < 90 THEN '80 - 89.99'
        ELSE '90+'
    END AS etest_bucket,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct
FROM campus_recruitment
GROUP BY 1
ORDER BY 1;

-- 2d. Placement rate by degree percentage (degree_p) buckets
SELECT
    CASE
        WHEN degree_p < 60 THEN '< 60'
        WHEN degree_p < 70 THEN '60 - 69.99'
        WHEN degree_p < 80 THEN '70 - 79.99'
        ELSE '80+'
    END AS degree_bucket,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct
FROM campus_recruitment
GROUP BY 1
ORDER BY 1;

-- 2e. Placement rate by MBA percentage (mba_p) buckets
SELECT
    CASE
        WHEN mba_p < 60 THEN '< 60'
        WHEN mba_p < 65 THEN '60 - 64.99'
        WHEN mba_p < 70 THEN '65 - 69.99'
        ELSE '70+'
    END AS mba_bucket,
    COUNT(*) AS total_students,
    COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
        2
    ) AS placement_rate_pct
FROM campus_recruitment
GROUP BY 1
ORDER BY 1;

-- 3. Kaggle placement benchmark vs. NIRF rank-band placement rates and median salaries
WITH kaggle_summary AS (
    SELECT
        'Kaggle Sample' AS cohort,
        COUNT(*) AS total_students,
        COUNT(*) FILTER (WHERE status = 'Placed') AS placed_students,
        ROUND(
            100.0 * COUNT(*) FILTER (WHERE status = 'Placed') / COUNT(*),
            2
        ) AS placement_rate_pct,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) / 100000.0)::NUMERIC,
            2
        ) AS median_salary_lpa
    FROM campus_recruitment
),
nirf_summary AS (
    SELECT
        nirf_rank_band AS cohort,
        SUM(graduating_students) AS total_students,
        SUM(placed_students) AS placed_students,
        ROUND(
            100.0 * SUM(placed_students) / SUM(graduating_students),
            2
        ) AS placement_rate_pct,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY median_salary_lpa))::NUMERIC,
            2
        ) AS median_salary_lpa
    FROM nirf_placement_stats
    GROUP BY nirf_rank_band
)
SELECT * FROM kaggle_summary
UNION ALL
SELECT * FROM nirf_summary
ORDER BY median_salary_lpa DESC;
