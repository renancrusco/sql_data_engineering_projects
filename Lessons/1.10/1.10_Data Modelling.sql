--explorando a tabela fato
SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
FROM
    job_postings_fact
LIMIT 10;

--explorando a tabela dimensao
SELECT
    *
FROM
    company_dim
Limit 10;

--explorando a tabela dimensao
SELECT
    *
FROM
    company_dim
WHERE
    name IN('Facebook','Meta');

SELECT
    *
FROM
    skills_dim
LIMIT 10;

--retrieving info from schema
SELECT * FROM information_schema.tables WHERE table_catalog = 'data_jobs';

SELECT * FROM information_schema.columns WHERE table_catalog = 'data_jobs';

SELECT
    table_name,
    column_name,
    data_type
FROM 
    information_schema.columns 
WHERE table_catalog = 'data_jobs';

SELECT 
    * 
FROM information_schema.table_constraints 
WHERE table_catalog = 'data_jobs';

SELECT 
    * 
FROM information_schema.key_column_usage 
WHERE table_catalog = 'data_jobs';

--using pragma, a command from sqlite
-- retrieving metadata from database
PRAGMA show_tables;
-- retrieving metadata from table
PRAGMA show_tables_expanded;

--using describe
-- retrieving metadata from table
DESCRIBE job_postings_fact;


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
