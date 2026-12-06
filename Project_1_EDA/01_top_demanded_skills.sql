/*
Question: What are the most in-demand skills?  
- Identify the top 10 in-demand skills for data engineers  
- Focus on remote job postings  
- Why?  Retrieves the top 10 skills with the highest demand in the remote job market, 
providing insights into the most valueble skills for data engineers seeking remote work
*/

SELECT
    sd.skills,
    count(*) as total_jobs,
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = 'true'
GROUP BY sd.skills
ORDER BY total_jobs DESC
LIMIT 10;

/*
┌────────────┬────────────┐
│   skills   │ total_jobs │
│  varchar   │   int64    │
├────────────┼────────────┤
│ sql        │      29221 │
│ python     │      28776 │
│ aws        │      17823 │
│ azure      │      14143 │
│ spark      │      12799 │
│ airflow    │       9996 │
│ snowflake  │       8639 │
│ databricks │       8183 │
│ java       │       7267 │
│ gcp        │       6446 │
└────────────┴────────────┘
*/




/*
What about my country? ☻
What are the top 10 skills most wanted by recruiters?
*/

SELECT
    sd.skills,
    count(*) as total_jobs,
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_country = 'Brazil'
GROUP BY 
    sd.skills
ORDER BY 
    total_jobs DESC
LIMIT 10;


/*
┌────────────┬────────────┐
│   skills   │ total_jobs │
│  varchar   │   int64    │
├────────────┼────────────┤
│ python     │       2500 │
│ sql        │       2462 │
│ aws        │       1612 │
│ spark      │       1268 │
│ azure      │       1233 │
│ airflow    │        969 │
│ databricks │        786 │
│ java       │        713 │
│ kafka      │        653 │
│ gcp        │        621 │
└────────────┴────────────┘
*/