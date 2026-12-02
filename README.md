# Introduction
Dive into the data job market. Focusing on Senior Data Analyst roles, this project explores top paying jobs, in demand skills and where high demand meets high salary in Data Analytics.

SQL queries? - Check them out here: [project_sql folder](/project_sql/)

# Background
Driven by the quest to showcase my SQL and analysis skills this project was born from a data set online. The skills and techniques used can be applied to a wide range of analysis that requires the use of SQL.

### The questions I wanted to answer through my SQL queries were:
1. What are the top paying Senior Data Analyst jobs on the market in 2023.
2. What skill are required for these top paying jobs?
3. Which skills are most in demand for Senior Data Analysts?
4. Which skills  are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used
For my deep dive into the Data Analyst market, several tool were required:

- **SQL**: The backbone of my analysis, allowing me to query the database.
- **PostgreSQL**: The chosen database management system, ideal for handling the job postings data.
- **Visual Studio Code**: Used for writing and executing SQL queries.
- **Git & Github**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis
Each query for this project aims at investigating specific aspects of the Data Analyst job market. Here's how I approached each question

### 1. Top paying Senior Data Analyst jobs.
To identify the highest paying roles. I filtered Senior Data Analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the highest paying opportunities in the field
``` sql
SELECT
    job_id,
    job_title_short,
    name AS company_name,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Senior Data Analyst' AND 
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;
```

A breakdown of the top Senior Data Analyst jobs:

**Salary Range & Distribution**

All 10 roles sit within a tight $15,000 band between $170,000 and $185,000 per year:

- Mean (Average): $177,300
- Median: $176,250
- Minimum / Maximum: $170,000 / $185,000 (Total spread: $15,000)

**Employers Hiring**

- Repeat Hirer: Uber is the only employer with two roles in the top 10, both listed at $184,000 (posted in July and October 2023).
- Tech & Cloud Tilt: High-paying remote roles in this slice skew toward tech, AI, cloud/networking, and digital health companies, with the top four spots averaging $182,125.

### 2. Top Skills Required for the Highest-Paying Senior Data Analyst Jobs

To identify the most in-demand skills for high-paying Senior Data Analyst roles, I used a Common Table Expression (CTE) to extract the top 10 highest-paying remote Senior Data Analyst positions from the previous query. I then joined the job postings with the skills tables to identify the specific skills required for each role.

This analysis highlights the technical skills most frequently requested by employers offering the highest salaries, helping job seekers understand which skills to prioritise when developing their skill sets to pursue higher-paying opportunities.

Key insights:
- SQL is the most essential skill, appearing in all 10 job postings.
- Python is highly sought after, appearing in 8 out of 10 postings.
- Tableau is the most frequently requested BI tool, appearing in 6 postings.
- R appears in 5 postings and is often listed alongside Python.

Overall takeaway: SQL and Python form the core technical skill set for high-paying Senior Data Analyst roles, while Tableau provides a valuable business intelligence skill. Developing these skills can help job seekers better position themselves for competitive opportunities.

```sql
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
```
### 3. Top demanded skills required for the Senior Data Analyst Role


# What I Learned

# Conclusions