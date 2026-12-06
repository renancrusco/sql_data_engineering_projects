/*
Question: What are the highest-paying skills for data engineers?
 - Calculate de median salary for each skill requires in data enrineer positions
 - Focus on remote positions with specitied salaries
 - Include skill frequency to identify both salary and demand
 - Why ?
 Helps identify which skills command the highest compensation 
 while also showing how common those skills are, providing a more
 complete picture for skill development priorities.
 The medin is used instead of the average do reduce the impact of 
 outlier salaries

*/

SELECT
    sd.skills,
    count(*) as total_jobs,
    median(jpf.salary_year_avg) as median_salary
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY sd.skills
ORDER BY total_jobs DESC
LIMIT 20;
/*
┌────────────┬────────────┬───────────────┐
│   skills   │ total_jobs │ median_salary │
│  varchar   │   int64    │    double     │
├────────────┼────────────┼───────────────┤
│ sql        │      29221 │      130000.0 │
│ python     │      28776 │      135000.0 │
│ aws        │      17823 │   137320.3125 │
│ azure      │      14143 │      128000.0 │
│ spark      │      12799 │      140000.0 │
│ airflow    │       9996 │      150000.0 │
│ snowflake  │       8639 │      135500.0 │
│ databricks │       8183 │      132750.0 │
│ java       │       7267 │      135000.0 │
│ gcp        │       6446 │      136000.0 │
│ kafka      │       6415 │      145000.0 │
│ scala      │       6304 │ 137290.484375 │
│ redshift   │       5737 │      130000.0 │
│ hadoop     │       5447 │      135000.0 │
│ pyspark    │       4898 │      140000.0 │
│ git        │       4641 │      140000.0 │
│ power bi   │       4600 │      120000.0 │
│ nosql      │       4514 │      134415.0 │
│ tableau    │       4402 │      115000.0 │
│ docker     │       4316 │      135000.0 │
*/





/*
using round to get a better results, we`ll gonna check this later
and we want really relevant job positions, which have a frequency
bigger than a hundred job posts
*/

SELECT
    sd.skills,
    count(*) as total_jobs,
    round(median(jpf.salary_year_avg),0) as median_salary
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY 
    sd.skills
HAVING
    total_jobs > 100
ORDER BY 
    median_salary DESC
LIMIT 20;

/*
┌────────────┬────────────┬───────────────┐
│   skills   │ total_jobs │ median_salary │
│  varchar   │   int64    │    double     │
├────────────┼────────────┼───────────────┤
│ rust       │        232 │      210000.0 │
│ terraform  │       3248 │      184000.0 │
│ golang     │        912 │      184000.0 │
│ spring     │        364 │      175500.0 │
│ neo4j      │        277 │      170000.0 │
│ gdpr       │        582 │      169616.0 │
│ zoom       │        127 │      168438.0 │
│ graphql    │        445 │      167500.0 │
│ mongo      │        265 │      162250.0 │
│ fastapi    │        204 │      157500.0 │
│ django     │        265 │      155000.0 │
│ bitbucket  │        478 │      155000.0 │
│ crystal    │        129 │      154224.0 │
│ atlassian  │        249 │      151500.0 │
│ c          │        444 │      151500.0 │
│ typescript │        388 │      151000.0 │
│ kubernetes │       4202 │      150500.0 │
│ airflow    │       9996 │      150000.0 │
│ ruby       │        736 │      150000.0 │
│ css        │        262 │      150000.0 │
└────────────┴────────────┴───────────────┘
*/