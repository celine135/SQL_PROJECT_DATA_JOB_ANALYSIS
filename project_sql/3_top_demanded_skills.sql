SELECT C.skills,
       COUNT(B.job_id) AS demand_count
FROM job_postings_fact AS A
     INNER JOIN skills_job_dim AS B ON A.job_id = B.job_id
     INNER JOIN skills_dim AS C ON B.skill_id = C.skill_id
WHERE A.job_title_short = 'Data Analyst' AND
      A.job_location = 'Anywhere'
GROUP BY C.skills
ORDER BY demand_count DESC
LIMIT 5;

/*
Question3: What are the most in-demanded skills for my role?
Key Insights:
_The five most in-demanded skills for data analyst in order are: 
SQL(7291), Excel(4611), Python(4330), Tableau(3745), and Power BI(2609) 

[
  {
    "skills": "sql",
    "demand_count": "7291"
  },
  {
    "skills": "excel",
    "demand_count": "4611"
  },
  {
    "skills": "python",
    "demand_count": "4330"
  },
  {
    "skills": "tableau",
    "demand_count": "3745"
  },
  {
    "skills": "power bi",
    "demand_count": "2609"
  }
]
*/

