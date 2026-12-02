SELECT A.job_id ,
       A.job_title, 
       A.job_location, 
       A.salary_year_avg, 
       A.job_schedule_type, 
       A.job_posted_date::DATE, 
       B.name AS company_name
FROM job_postings_fact AS A 
     LEFT JOIN company_dim AS B ON A.company_id = B.company_id
WHERE A.job_title_short = 'Data Analyst' AND 
      A.job_location = 'Anywhere' AND 
      A.salary_year_avg IS NOT NULL
ORDER BY A.salary_year_avg DESC
LIMIT 10;

/*
Question1: What are the top-paying jobs for my role?
Key Insights:
_Top remote data analyst salaries range from $184,000 to $650,000
_The highest-paying role is data analyst at Mantys ($650,000)

[
  {
    "job_id": 226942,
    "job_title": "Data Analyst",
    "job_location": "Anywhere",
    "salary_year_avg": "650000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-02-20",
    "company_name": "Mantys"
  },
  {
    "job_id": 547382,
    "job_title": "Director of Analytics",
    "job_location": "Anywhere",
    "salary_year_avg": "336500.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-08-23",
    "company_name": "Meta"
  },
  {
    "job_id": 552322,
    "job_title": "Associate Director- Data Insights",
    "job_location": "Anywhere",
    "salary_year_avg": "255829.5",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-06-18",
    "company_name": "AT&T"
  },
  {
    "job_id": 99305,
    "job_title": "Data Analyst, Marketing",
    "job_location": "Anywhere",
    "salary_year_avg": "232423.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-12-05",
    "company_name": "Pinterest Job Advertisements"
  },
  {
    "job_id": 1021647,
    "job_title": "Data Analyst (Hybrid/Remote)",
    "job_location": "Anywhere",
    "salary_year_avg": "217000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-01-17",
    "company_name": "Uclahealthcareers"
  },
  {
    "job_id": 168310,
    "job_title": "Principal Data Analyst (Remote)",
    "job_location": "Anywhere",
    "salary_year_avg": "205000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-08-09",
    "company_name": "SmartAsset"
  },
  {
    "job_id": 731368,
    "job_title": "Director, Data Analyst - HYBRID",
    "job_location": "Anywhere",
    "salary_year_avg": "189309.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-12-07",
    "company_name": "Inclusively"
  },
  {
    "job_id": 310660,
    "job_title": "Principal Data Analyst, AV Performance Analysis",
    "job_location": "Anywhere",
    "salary_year_avg": "189000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-01-05",
    "company_name": "Motional"
  },
  {
    "job_id": 1749593,
    "job_title": "Principal Data Analyst",
    "job_location": "Anywhere",
    "salary_year_avg": "186000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-07-11",
    "company_name": "SmartAsset"
  },
  {
    "job_id": 387860,
    "job_title": "ERM Data Analyst",
    "job_location": "Anywhere",
    "salary_year_avg": "184000.0",
    "job_schedule_type": "Full-time",
    "job_posted_date": "2023-06-09",
    "company_name": "Get It Recruit - Information Technology"
  }
]
*/