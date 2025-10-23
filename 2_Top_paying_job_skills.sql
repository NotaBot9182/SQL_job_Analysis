WITH top_india as(
SELECT 
    job_id,
    job_title,
    company_dim.name,
    salary_year_avg
FROM 
    job_postings_fact
LEFT JOIN company_dim on job_postings_fact.company_id=company_dim.company_id
WHERE
    job_title_short='Data Analyst' AND 
    job_location LIKE '%India' AND
    salary_year_avg is NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
)

SELECT 
    top_india.*,
    skills
FROM 
    top_india
INNER JOIN skills_job_dim ON top_india.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
ORDER BY
    top_india.salary_year_avg DESC

/*
Across all job postings provided, the most commonly requested skills are:
SQL: Mentioned 7 times.
Power BI: Mentioned 6 times.
Python: Mentioned 4 times.
Azure: Mentioned 4 times.
Oracle: Mentioned 4 times.
AWS: Mentioned 3 times.
Spark: Mentioned 3 times.
MongoDB: Mentioned 3 times.
*/

