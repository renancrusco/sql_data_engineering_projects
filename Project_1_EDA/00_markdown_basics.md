# 🔍Exploratory Data Analysis with SQL: Job Market Analytics

1. **Question**: What are the most in-demand skills?  
* Identify the top 10 in-demand skills for data engineers  
* Focus on remote job postings  
* Why?  
Retrieves the top 10 skills with the highest demand in the remote job market, providing insights into the most valueble skills for data engineers seeking remote work
2. What are the highest-paying skills?
3. What are the most optimal skills?

# Heading 1
## Heading 2
## Heading 3

Normal text  
**Bold text**  
*Italic text*

- bullet 1
- bullet 2

1. number 1
2. number 2

[Server](http://192.168.68.52:8008)  
![alt text] (relative path image using bash)

```
--this is code formating =)
SELECT
    sd.skills,
    round(median(jpf.salary_year_avg),0) as median_salary,
    count(jpf.*) as demand_count,
    round(ln(count(jpf.*)),1) as ln_demand_count,
    round(median(jpf.salary_year_avg) * ln(count(jpf.*))/1_000_000,2) as optimal_score,
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY 
    sd.skills
ORDER BY 
    optimal_score DESC
LIMIT 20;
```

`this is cool too`