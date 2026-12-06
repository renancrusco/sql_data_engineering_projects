-- ####### JOINS #########

--LEFT JOIN PRESERVE THE DATA FROM THE FIRST TABLE
SELECT
    jpf.job_id,
    cd.name AS company_name,
    jpf.job_title_short
FROM
    job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id=cd.company_id;

--RIGHT JOIN PRESERVE THE DATA FROM THE SECOND TABLE
--LESS COMMON, BE CAREFUL!

--INNER JOIN IS THE DEFAULT, WHEN NOT DECLARED THE TYPE

--FULL OUTER JOIN OR FULL JOIN
--preserve all VALUES


--skills from jobs table using left and outer
--all rows without skills
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
LEFT JOIN skills_dim as sd
    ON sjd.skill_id=sd.skill_id;

--skills from jobs table using inner
--only rows with a skills
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim as sd
    ON sjd.skill_id=sd.skill_id;
