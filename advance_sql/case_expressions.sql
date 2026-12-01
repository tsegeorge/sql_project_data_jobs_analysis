SELECT
    job_title_short,
    job_location
FROM job_postings_fact

/*
    label new column as follows
    - 'Anywhere' jobs AS 'Remote'
    - 'New York, NY' jobs AS 'Local'
    - Otherwise 'Onsite'
*/

SELECT
    COUNT (job_id) AS number_of_jobs,
    job_title_short,
    CASE job_location
        WHEN 'Anywhere' THEN 'Remote'
        WHEN 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM job_postings_fact
GROUP BY job_title_short, location_category
ORDER BY number_of_jobs DESC