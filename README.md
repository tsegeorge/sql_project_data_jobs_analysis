# Introduction
A deep dive into the data job market. Focusing on Senior Data Analyst roles, this project explores top paying jobs, in demand skills and where high demand meets high salary in Data Analytics.

SQL queries? - Check them out here: [project_sql folder](/project_sql/)

# Background
Driven by the quest to showcase my SQL and analytical skills this project was born from a dataset supplied by Luke Barousse. The querying techniques used here can be adapted to solve a variety of real-world data and financial analysis problems.

### The questions I wanted to answer through my SQL queries were:
1. What are the top paying Senior Data Analyst jobs on the market in 2023.
2. What skill are required for these top paying jobs?
3. Which skills are most in demand for Senior Data Analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# Tools I Used
For my deep dive into the Data Analyst market, several tool were required:

- **SQL**: The backbone of my analysis, allowing me to query the database.
- **PostgreSQL**: The chosen database management system, ideal for handling the job postings data.
- **Visual Studio Code**: Used for writing and executing SQL queries.
- **Git & Github**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis
Each query for this project aims at investigating specific aspects of the Data Analyst job market. Here's how I approached each question:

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
- Tech & Cloud Tilt: High paying remote roles in this slice skew toward tech, AI, cloud/networking, and digital health companies, with the top four spots averaging $182,125.

### 2. Top Skills Required for the Highest-Paying Senior Data Analyst Jobs

To identify the most in-demand skills for high paying Senior Data Analyst roles, I used a Common Table Expression (CTE) to extract the top 10 highest paying remote Senior Data Analyst positions from the previous query. I then joined the job postings with the skills tables to identify the specific skills required for each role.

This analysis highlights the technical skills most frequently requested by employers offering the highest salaries, helping job seekers understand which skills to prioritise when developing their skill sets to pursue higher paying opportunities.

**Key insights:**

- SQL is the most essential skill, appearing in all 10 job postings.
- Python is highly sought after, appearing in 8 out of 10 postings.
- Tableau is the most frequently requested BI tool, appearing in 6 postings.
- R appears in 5 postings and is often listed alongside Python.

**Overall takeaway:** SQL and Python form the core technical skill set for high paying Senior Data Analyst roles, while Tableau provides a valuable business intelligence skill. Developing these skills can help job seekers better position themselves for competitive opportunities.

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

To identify the core technical skills required for remote Senior Data Analyst roles, I queried the job postings dataset to rank the top five most frequently requested skills across all remote listings. By joining the job postings table with the skill mapping tables ```skills_job_dim``` and ```skills_dim```, this analysis highlights which tools employers prioritise most:

- SQL, as the clear foundational requirement (appearing in 1,724 postings), 
- Followed closely is Python (1,054)
- Tableau (999)
- Excel (700)
- R (514)

```sql
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Senior Data Analyst'
    AND job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;
```

**Key Insights for Senior Data Analysts**

- **SQL** is the undisputed baseline: At 1,724 mentions, SQL accounts for 34.5% of all top-5 skill demand—63.6% higher than Python (#2) and 3.35× higher than R (#5).

- **Python and Tableau** form a tight #2 – #3 tier: Python (1,054) and Tableau (999) are separated by just 55 mentions (about 5.2%), together representing 41.1% of the top-5 total and highlighting the pairing of programmatic data manipulation/scripting with visual BI storytelling.

- **Excel** remains relevant alongside scripting: Excel (700 mentions, 14.0% of the top 5) still holds a solid fourth place, showing that senior analysts frequently use spreadsheets for quick ad-hoc checks, stakeholder sharing, or modeling.

- **R** trails **Python** as a secondary statistical language: R (514 mentions, 10.3% of the top 5) ranks fifth at roughly 48.8% of Python's demand count, useful in statistical or research-heavy teams, though less broadly requested than Python in this remote Senior Data Analyst slice.

![Top 5 Demanded Skills](assets/demanded_skills_top_5.png)

### 4. Top paying skills for the Senior Data Analyst Role

To uncover which technical skills command the highest compensation for remote Senior Data Analyst roles, I analysed the average yearly salaries associated with each skill across remote job postings with disclosed pay. By joining the job postings dataset with ```skills_job_dim``` and ```skills_dim```.

The results show a distinct shift away from everyday BI tools toward specialised software engineering, AI and visualisation stacks led by Keras, CSS, Angular, and FastAPI tied at the top ($185,000), followed closely by systems languages like Go, Rust, and Scala ($178,500), and code based plotting libraries such as Matplotlib, ggplot2, and Plotly ($174,000).

```sql
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Senior Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;
```

**Key Takeaways**

- Keras, css, angular, fastapi, $178,500 (Fastly: golang, rust, scala), and $174,000 (AT&T: matplotlib, ggplot2, plotly).

- Engineering & Full Stack Hybrid Skills pay a premium. Roles blending analytics with API/web development (FastAPI, Angular, Flask) or compiled/systems programming (Go, Rust, Scala) pay above $170k.

- Charting libraries such as Matplotlib, ggplot2, Plotly pay at $174,000. These out pay traditional enterprise BI tools on this list, core tools like SQL and Tableau do not appear in the top 25 due to high volume across mid-range salaries.

![Highest Paying Skills](assets/highest_paying_skills.png)

### 5. What are the most optimal skills to learn or improve on

To pinpoint the most optimal skills for remote Senior Data Analyst roles balancing strong market demand with high earning potential. I combined demand counts and average yearly salaries for all skills appearing in more than 10 remote postings with disclosed compensation ```HAVING COUNT(skills_job_dim.job_id) > 10```. 

Filtering out low volume outliers reveals the true sweet spot for career growth: 

- Core analytical tools like SQL (127 postings, $116,606 avg.),
- Tableau (80 postings, $116,714 avg.)
- Python (72 postings, $121,678 avg.) 

The above skills looks to deliver both broad job security and strong pay.

Specialised modern data stack tools such as offer the highest salary premiums among established skills.
- Looker (32 postings, $124,181 avg.)
- Snowflake (26 postings, $119,410 avg.)
- Go (13 postings, $125,957 avg.) 

```sql
WITH skills_demand AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim 
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim 
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Senior Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY skills_dim.skill_id
), average_salary AS (
    SELECT
        skills_job_dim.skill_id,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim 
        ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim 
        ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Senior Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY skills_job_dim.skill_id
)

SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM skills_demand
INNER JOIN average_salary
    ON skills_demand.skill_id = average_salary.skill_id
WHERE demand_count > 10
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 25;


-- rewritten the above query more concisely
SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg),0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Senior Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY skills_dim.skill_id
HAVING COUNT(skills_job_dim.job_id) > 10
ORDER BY
    demand_count DESC,
    avg_salary DESC
LIMIT 25;
```

**Key Takeaways**

- The "optimal" top right quadrant (High Demand + Above-Median Pay): Python ($121,678), R ($117,872), Tableau ($116,714), and SQL ($116,606) all sit above both the median demand (26) and median salary ($113,151), making them the safest, highest ROI investments.

- Highest paying cloud & modern BI tools: Looker ($124,181 across 32 postings) and Snowflake ($119,410 across 26 postings) out pay traditional BI peers like Power BI ($111,199) and Excel ($104,373) by roughly $8,000–$20,000 per year.

- Office suite tools drag down average pay: While Excel (48), PowerPoint (14), and Word (12) appear frequently, they sit at the bottom of the salary spectrum ($96,839 – $104,373).

![Optimal Skills](assets/optimal_skills.png)

# What I Learned

Throughout this project, I have significantly expanded my SQL capabilities:

- **Complex Query Writing:** Developed proficiency in advanced SQL, including joining multiple tables and utilising WITH clauses (Common Table Expressions) to structure temporary datasets.

- **Data Aggregation:** Gained strong experience using GROUP BY alongside aggregate functions like COUNT() and AVG() to summarise and analyse data effectively.

- **Analytical Problem-Solving:** Strengthened my ability to translate real world business questions into actionable, data-driven SQL queries.

# Conclusions

### Key Insights

1. **Top-Paying Remote Roles:** Compensation for remote Senior Data Analyst positions spans a broad range, reaching up to $1850,000 annually.

2. **Core Technical Requirements:** The highest-earning roles consistently require advanced SQL proficiency, establishing it as a foundational skill for maximising earning potential.

3. **Market Demand:** SQL ranks as the most requested skill across data analyst job postings, making it essential for candidates entering or advancing in the field.

4. ***High-Value Niche Expertise:** Specialised technologies such as GO and Looker command the highest average salaries, reflecting a strong market premium for niche technical skills.

5. **Highest Return on Investment:** Combining strong employer demand with competitive average pay, SQL offers the greatest overall market value for Data Analysts looking to optimise their skill set.

### Closing Thoughts

This project strengthened my technical proficiency in SQL while providing actionable insights into the data analyst job market.

- The resulting analysis serves as a practical framework for prioritising skill development and focusing job search strategies.

- By targeting skills that balance strong employer demand with competitive compensation, aspiring data analysts can effectively position themselves in a competitive landscape.

- Ultimately, these findings underscore the value of continuous learning and adapting to evolving industry trends within data analytics.
