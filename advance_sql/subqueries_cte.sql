-- Subqueries
SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1 
)
AS january_jobs_subq;


SELECT company_id, name AS company_name
FROM company_dim
WHERE company_id IN (
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = true
    ORDER BY company_id
);


/* 
CTEs
Find the companies that have the most job openings
- Get the total number of job postings per company id (job_postings_fact)
- Return the total number of jobs with the company name (company_dim)
*/

WITH company_job_count AS(
    SELECT 
        company_id,
        COUNT(*) AS total_jobs
    FROM job_postings_fact
    GROUP BY company_id
)
SELECT 
    company_dim.name,
    company_job_count.total_jobs
FROM company_dim
LEFT JOIN company_job_count
    ON company_job_count.company_id = company_dim.company_id
ORDER BY company_job_count.total_jobs DESC;

/* 
Find the count of the number of remote job postings per skill
- Display the top 5 skills by their demand in remote jobs
- Include skill ID, name and count of postings requiring the skill
- Optional - find only for the job title Data Analyst
*/


WITH remote_job_skills AS(
    SELECT
        skills_job_dim.skill_id,
        COUNT(*) AS skill_count
    FROM skills_job_dim
    INNER JOIN job_postings_fact
        ON skills_job_dim.job_id = job_postings_fact.job_id
    WHERE 
        job_postings_fact.job_work_from_home = true AND
        job_postings_fact.job_title_short = 'Data Analyst'

    GROUP BY skills_job_dim.skill_id
)
SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    remote_job_skills.skill_count
FROM remote_job_skills
INNER JOIN skills_dim
    ON skills_dim.skill_id = remote_job_skills.skill_id
ORDER BY skill_count DESC
LIMIT 5;