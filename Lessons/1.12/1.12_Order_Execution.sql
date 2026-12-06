/*
Find the top 10 companies for posting jobs
They must have >3000 postings
*/

SELECT
    cd.name AS company_name,
    COUNT(jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim as cd
    ON jpf.company_id = cd.company_id
GROUP BY cd.name
HAVING posting_count > 3000
ORDER BY posting_count DESC
LIMIT 10;


/*
Cuidado com a ordem das vari[aveis que são criadas, dependendo do banco
não executará a consulta, devido a ordem de execução
*/

/*
Find the top 10 companies for posting jobs
They must have >3000 postings
Limit to only US jobs
*/

SELECT
    cd.name AS company_name,
    COUNT(jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim as cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING posting_count > 3000
ORDER BY posting_count DESC
LIMIT 10;

/*
Using the explain clause (DDL and DML)
We can see the execution plan details using the clause EXPLAIN
*/

EXPLAIN SELECT
    cd.name AS company_name,
    COUNT(jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim as cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING posting_count > 3000
ORDER BY posting_count DESC
LIMIT 10;

/*
EXPLAIN RETURNS ON SCREEN FROM BUTTON TO THE TOP
AND IT NOT EXECUTES THE QUERY
*/

EXPLAIN ANALYZE SELECT
    cd.name AS company_name,
    COUNT(jpf.*) AS posting_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim as cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING posting_count > 3000
ORDER BY posting_count DESC
LIMIT 10;