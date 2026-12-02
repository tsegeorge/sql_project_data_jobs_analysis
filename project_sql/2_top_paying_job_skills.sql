/*
Question: What skills are required for the top paying Senior Data Analyst jobs?
- Use the top 10 highest paying Senior Data Analyst jobs from the first query.
- Add the specific skills required for these roles.
- Why? It provides a detailed look at which high paying jobs demand certain skills helping job seekers understand which skills to develop that align with rop salaries.
*/


-- create CTE

WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title_short,
        name AS company_name,
        salary_year_avg
    FROM job_postings_fact
    LEFT JOIN company_dim 
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Senior Data Analyst'
        AND job_location = 'Anywhere'
        AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)

SELECT
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim 
    ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY salary_year_avg DESC;


/*
The core stack is SQL, Python and a BI tool.

SQL appears in all 10 postings.
Python is in 8 of 10.
Tableau is in 6, and it is the only BI tool with real traction.
R is in 5. It tends to appear alongside Python (Uber and Zoom list both).
*/