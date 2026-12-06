/*
Question: What are the most optimal skills for data engineers - balancing both demand and salary?
  - Create a ranking column the combines demand count and median salary to
  identify the most valuable skills.
  - Focs only on remote Data Engineer positions with specified annual salaries
  - Why?
  This appoach highlights skills that balance market demand and financial reward.
  It weights core skills, appropriately, rather than letting rare, outlier skills distort
  the results
*/


/*
Before ranking the skills, we need to analyze the data in detail and establish some assumptions:

 - Not all skills have a salary_year_avg, 
 consequently we'll need to use this field to mease our job posting's demand.
 - We need to create a score (optimal_score), and we're doing this by multiplying the
 job demand by the median salary. Unfortunately it seems that our the corrected_demand_count
 is the biggest driver on this score, but we're gonna work this out.
 - By plotting the optimal score, we can see that it almost exponential, 
 but we can smooth this using a natural log transformation.
 We can check this function on duck db documentation, as ln().
 - Unfortunately, there're zeros in the columns we need to apply the log,
 so we need to filter (jpf.salary_year_avg IS NOT NULL) and  count all the rows from
 job postings fact table.
 - After round the demand log, we can se the optimal score varing around one million,
 so, we decided to divide the optimal score by one million in order to get a small 
 number which reflect the optimal score appropriately 
 - By checking the values retrievied, we see terraform as a great high-paying skill,
 despite the demand is above python and sql. Pretty awesome result! Now we can even
 see skills that we couldn`t see on the previous analysis.
*/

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