WITH remote_jobs AS (
    SELECT job_id, salary_year_avg IS NOT NULL AS lists_salary
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND job_work_from_home = TRUE
), totals AS (
    SELECT COUNT(*) FILTER (WHERE lists_salary) AS with_salary,
           COUNT(*) FILTER (WHERE NOT lists_salary) AS without_salary
    FROM remote_jobs
), skill_counts AS (
    SELECT LOWER(s.skills) AS skills,
           COUNT(DISTINCT j.job_id) FILTER (WHERE j.lists_salary)
               AS with_salary,
           COUNT(DISTINCT j.job_id) FILTER (WHERE NOT j.lists_salary)
               AS without_salary
    FROM remote_jobs j
    JOIN skills_job_dim js ON js.job_id = j.job_id
    JOIN skills_dim s ON s.skill_id = js.skill_id
    GROUP BY LOWER(skills)
)
SELECT c.skills AS skill,
       t.with_salary AS postings_with_salary,
       t.without_salary AS postings_without_salary,
       c.with_salary AS mentions_with_salary,
       c.without_salary AS mentions_without_salary,
       ROUND(100.0 * c.with_salary / NULLIF(t.with_salary, 0), 1)
           AS percent_with_salary,
       ROUND(100.0 * c.without_salary / NULLIF(t.without_salary, 0), 1)
           AS percent_without_salary
FROM skill_counts c
CROSS JOIN totals t
ORDER BY c.with_salary + c.without_salary DESC, c.skills
LIMIT 8;