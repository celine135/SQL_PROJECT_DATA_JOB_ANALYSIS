SELECT C.skills,
       COUNT(B.job_id) AS demand_count,
       ROUND(AVG(A.salary_year_avg),0) AS average_salary
FROM job_postings_fact AS A
     INNER JOIN skills_job_dim AS B ON A.job_id = B.job_id
     INNER JOIN skills_dim AS C ON B.skill_id = C.skill_id
WHERE A.job_title_short = 'Data Analyst' AND
      A.job_location = 'Anywhere' AND
      A.salary_year_avg IS NOT NULL
GROUP BY C.skills
HAVING COUNT(B.job_id) > 10
ORDER BY average_salary DESC,
         demand_count DESC
LIMIT 25;

/*
Question5: What are the most optimal skills to learn?
Key Insights:
_Skills like Python(demand:236, average salary:$101,397) and R(demand:148, average salary:$100,499) are the best balance between high market demand and strong compensation

[
  {
    "skills": "go",
    "demand_count": "27",
    "average_salary": "115320"
  },
  {
    "skills": "confluence",
    "demand_count": "11",
    "average_salary": "114210"
  },
  {
    "skills": "hadoop",
    "demand_count": "22",
    "average_salary": "113193"
  },
  {
    "skills": "snowflake",
    "demand_count": "37",
    "average_salary": "112948"
  },
  {
    "skills": "azure",
    "demand_count": "34",
    "average_salary": "111225"
  },
  {
    "skills": "bigquery",
    "demand_count": "13",
    "average_salary": "109654"
  },
  {
    "skills": "aws",
    "demand_count": "32",
    "average_salary": "108317"
  },
  {
    "skills": "java",
    "demand_count": "17",
    "average_salary": "106906"
  },
  {
    "skills": "ssis",
    "demand_count": "12",
    "average_salary": "106683"
  },
  {
    "skills": "jira",
    "demand_count": "20",
    "average_salary": "104918"
  },
  {
    "skills": "oracle",
    "demand_count": "37",
    "average_salary": "104534"
  },
  {
    "skills": "looker",
    "demand_count": "49",
    "average_salary": "103795"
  },
  {
    "skills": "nosql",
    "demand_count": "13",
    "average_salary": "101414"
  },
  {
    "skills": "python",
    "demand_count": "236",
    "average_salary": "101397"
  },
  {
    "skills": "r",
    "demand_count": "148",
    "average_salary": "100499"
  },
  {
    "skills": "redshift",
    "demand_count": "16",
    "average_salary": "99936"
  },
  {
    "skills": "qlik",
    "demand_count": "13",
    "average_salary": "99631"
  },
  {
    "skills": "tableau",
    "demand_count": "230",
    "average_salary": "99288"
  },
  {
    "skills": "ssrs",
    "demand_count": "14",
    "average_salary": "99171"
  },
  {
    "skills": "spark",
    "demand_count": "13",
    "average_salary": "99077"
  },
  {
    "skills": "c++",
    "demand_count": "11",
    "average_salary": "98958"
  },
  {
    "skills": "sas",
    "demand_count": "126",
    "average_salary": "98902"
  },
  {
    "skills": "sql server",
    "demand_count": "35",
    "average_salary": "97786"
  },
  {
    "skills": "javascript",
    "demand_count": "20",
    "average_salary": "97587"
  },
  {
    "skills": "power bi",
    "demand_count": "110",
    "average_salary": "97431"
  }
]
*/