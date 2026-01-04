
SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary_for_skill
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'
GROUP BY
    skills
ORDER BY
    avg_salary_for_skill DESC
LIMIT 100;


/*
-Top pay comes from engineering-heavy analytics
-Cloud + big data skills are major salary multipliers
-Basic analytics tools cap earnings

[
  {
    "skills": "pyspark",
    "avg_salary_for_skill": "208172"
  },
  {
    "skills": "bitbucket",
    "avg_salary_for_skill": "189155"
  },
  {
    "skills": "couchbase",
    "avg_salary_for_skill": "160515"
  },
  {
    "skills": "watson",
    "avg_salary_for_skill": "160515"
  },
  {
    "skills": "datarobot",
    "avg_salary_for_skill": "155486"
  },
  {
    "skills": "gitlab",
    "avg_salary_for_skill": "154500"
  },
  {
    "skills": "swift",
    "avg_salary_for_skill": "153750"
  },
  {
    "skills": "jupyter",
    "avg_salary_for_skill": "152777"
  },
  {
    "skills": "pandas",
    "avg_salary_for_skill": "151821"
  },
  {
    "skills": "elasticsearch",
    "avg_salary_for_skill": "145000"
  },
  {
    "skills": "golang",
    "avg_salary_for_skill": "145000"
  },
  {
    "skills": "numpy",
    "avg_salary_for_skill": "143513"
  },
  {
    "skills": "databricks",
    "avg_salary_for_skill": "141907"
  },
  {
    "skills": "linux",
    "avg_salary_for_skill": "136508"
  },
  {
    "skills": "kubernetes",
    "avg_salary_for_skill": "132500"
  },
  {
    "skills": "atlassian",
    "avg_salary_for_skill": "131162"
  },
  {
    "skills": "twilio",
    "avg_salary_for_skill": "127000"
  },
  {
    "skills": "airflow",
    "avg_salary_for_skill": "126103"
  },
  {
    "skills": "scikit-learn",
    "avg_salary_for_skill": "125781"
  },
  {
    "skills": "jenkins",
    "avg_salary_for_skill": "125436"
  },
  {
    "skills": "notion",
    "avg_salary_for_skill": "125000"
  },
  {
    "skills": "scala",
    "avg_salary_for_skill": "124903"
  },
  {
    "skills": "postgresql",
    "avg_salary_for_skill": "123879"
  },
  {
    "skills": "gcp",
    "avg_salary_for_skill": "122500"
  },
  {
    "skills": "microstrategy",
    "avg_salary_for_skill": "121619"
  },
  {
    "skills": "crystal",
    "avg_salary_for_skill": "120100"
  },
  {
    "skills": "go",
    "avg_salary_for_skill": "115320"
  },
  {
    "skills": "confluence",
    "avg_salary_for_skill": "114210"
  },
  {
    "skills": "db2",
    "avg_salary_for_skill": "114072"
  },
  {
    "skills": "hadoop",
    "avg_salary_for_skill": "113193"
  },
  {
    "skills": "snowflake",
    "avg_salary_for_skill": "112948"
  },
  {
    "skills": "git",
    "avg_salary_for_skill": "112000"
  },
  {
    "skills": "ibm cloud",
    "avg_salary_for_skill": "111500"
  },
  {
    "skills": "azure",
    "avg_salary_for_skill": "111225"
  },
  {
    "skills": "bigquery",
    "avg_salary_for_skill": "109654"
  },
  {
    "skills": "aws",
    "avg_salary_for_skill": "108317"
  },
  {
    "skills": "shell",
    "avg_salary_for_skill": "108200"
  },
  {
    "skills": "unix",
    "avg_salary_for_skill": "107667"
  },
  {
    "skills": "java",
    "avg_salary_for_skill": "106906"
  },
  {
    "skills": "ssis",
    "avg_salary_for_skill": "106683"
  },
  {
    "skills": "jira",
    "avg_salary_for_skill": "104918"
  },
  {
    "skills": "oracle",
    "avg_salary_for_skill": "104534"
  },
  {
    "skills": "dax",
    "avg_salary_for_skill": "104500"
  },
  {
    "skills": "looker",
    "avg_salary_for_skill": "103795"
  },
  {
    "skills": "sap",
    "avg_salary_for_skill": "102920"
  },
  {
    "skills": "nosql",
    "avg_salary_for_skill": "101414"
  },
  {
    "skills": "python",
    "avg_salary_for_skill": "101397"
  },
  {
    "skills": "r",
    "avg_salary_for_skill": "100499"
  },
  {
    "skills": "redshift",
    "avg_salary_for_skill": "99936"
  },
  {
    "skills": "qlik",
    "avg_salary_for_skill": "99631"
  },
  {
    "skills": "tableau",
    "avg_salary_for_skill": "99288"
  },
  {
    "skills": "ssrs",
    "avg_salary_for_skill": "99171"
  },
  {
    "skills": "spark",
    "avg_salary_for_skill": "99077"
  },
  {
    "skills": "c++",
    "avg_salary_for_skill": "98958"
  },
  {
    "skills": "c",
    "avg_salary_for_skill": "98938"
  },
  {
    "skills": "sas",
    "avg_salary_for_skill": "98902"
  },
  {
    "skills": "sql server",
    "avg_salary_for_skill": "97786"
  },
  {
    "skills": "javascript",
    "avg_salary_for_skill": "97587"
  },
  {
    "skills": "rust",
    "avg_salary_for_skill": "97500"
  },
  {
    "skills": "power bi",
    "avg_salary_for_skill": "97431"
  },
  {
    "skills": "sql",
    "avg_salary_for_skill": "97237"
  },
  {
    "skills": "phoenix",
    "avg_salary_for_skill": "97230"
  },
  {
    "skills": "flow",
    "avg_salary_for_skill": "97200"
  },
  {
    "skills": "bash",
    "avg_salary_for_skill": "96558"
  },
  {
    "skills": "t-sql",
    "avg_salary_for_skill": "96365"
  },
  {
    "skills": "visio",
    "avg_salary_for_skill": "95842"
  },
  {
    "skills": "unity",
    "avg_salary_for_skill": "95500"
  },
  {
    "skills": "powershell",
    "avg_salary_for_skill": "95275"
  },
  {
    "skills": "mysql",
    "avg_salary_for_skill": "95224"
  },
  {
    "skills": "php",
    "avg_salary_for_skill": "95000"
  },
  {
    "skills": "mariadb",
    "avg_salary_for_skill": "95000"
  },
  {
    "skills": "matlab",
    "avg_salary_for_skill": "94200"
  },
  {
    "skills": "alteryx",
    "avg_salary_for_skill": "94145"
  },
  {
    "skills": "cognos",
    "avg_salary_for_skill": "93264"
  },
  {
    "skills": "spss",
    "avg_salary_for_skill": "92170"
  },
  {
    "skills": "pascal",
    "avg_salary_for_skill": "92000"
  },
  {
    "skills": "github",
    "avg_salary_for_skill": "91580"
  },
  {
    "skills": "outlook",
    "avg_salary_for_skill": "90077"
  },
  {
    "skills": "clickup",
    "avg_salary_for_skill": "90000"
  },
  {
    "skills": "vb.net",
    "avg_salary_for_skill": "90000"
  },
  {
    "skills": "sqlite",
    "avg_salary_for_skill": "89167"
  },
  {
    "skills": "vba",
    "avg_salary_for_skill": "88783"
  },
  {
    "skills": "powerpoint",
    "avg_salary_for_skill": "88701"
  },
  {
    "skills": "microsoft teams",
    "avg_salary_for_skill": "87854"
  },
  {
    "skills": "excel",
    "avg_salary_for_skill": "87288"
  },
  {
    "skills": "c#",
    "avg_salary_for_skill": "86540"
  },
  {
    "skills": "html",
    "avg_salary_for_skill": "86438"
  },
  {
    "skills": "sheets",
    "avg_salary_for_skill": "86088"
  },
  {
    "skills": "ms access",
    "avg_salary_for_skill": "85519"
  },
  {
    "skills": "chef",
    "avg_salary_for_skill": "85000"
  },
  {
    "skills": "node.js",
    "avg_salary_for_skill": "83500"
  },
  {
    "skills": "arch",
    "avg_salary_for_skill": "82750"
  },
  {
    "skills": "word",
    "avg_salary_for_skill": "82576"
  },
  {
    "skills": "spring",
    "avg_salary_for_skill": "82000"
  },
  {
    "skills": "spreadsheet",
    "avg_salary_for_skill": "81892"
  },
  {
    "skills": "sharepoint",
    "avg_salary_for_skill": "81634"
  },
  {
    "skills": "webex",
    "avg_salary_for_skill": "81250"
  },
  {
    "skills": "zoom",
    "avg_salary_for_skill": "80740"
  },
  {
    "skills": "terminal",
    "avg_salary_for_skill": "80625"
  },
  {
    "skills": "express",
    "avg_salary_for_skill": "80000"
  }
]
*/