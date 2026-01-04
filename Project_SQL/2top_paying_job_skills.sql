WITH top_paying_jobs AS (
    SELECT
        job_id,
        name AS company_name,
        salary_year_avg
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_location = 'Anywhere' AND
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL
    ORDER BY 
        salary_year_avg DESC
    LIMIT 80
)
SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY 
    salary_year_avg DESC;


/*
[
  {
    "job_id": 40145,
    "job_title_short": "Data Scientist",
    "company_name": "Selby Jennings",
    "salary_year_avg": "550000.0",
    "skills": "sql"
  },
  {
    "job_id": 40145,
    "job_title_short": "Data Scientist",
    "company_name": "Selby Jennings",
    "salary_year_avg": "550000.0",
    "skills": "python"
  },
  {
    "job_id": 1714768,
    "job_title_short": "Data Scientist",
    "company_name": "Selby Jennings",
    "salary_year_avg": "525000.0",
    "skills": "sql"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "sql"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "python"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "java"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "c++"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "cassandra"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "spark"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 627602,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "tableau"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "sql"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "python"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "java"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "cassandra"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "spark"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 1131472,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "375000.0",
    "skills": "tableau"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "python"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "spark"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "pandas"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "numpy"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "pyspark"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "kafka"
  },
  {
    "job_id": 21321,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "python"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "spark"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "pandas"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "numpy"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "pyspark"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "kafka"
  },
  {
    "job_id": 157003,
    "job_title_short": "Data Engineer",
    "company_name": "Engtal",
    "salary_year_avg": "325000.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "azure"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "aws"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "keras"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 126218,
    "job_title_short": "Data Scientist",
    "company_name": "Teramind",
    "salary_year_avg": "320000.0",
    "skills": "datarobot"
  },
  {
    "job_id": 457991,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "300000.0",
    "skills": "python"
  },
  {
    "job_id": 457991,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "300000.0",
    "skills": "aws"
  },
  {
    "job_id": 457991,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "300000.0",
    "skills": "gcp"
  },
  {
    "job_id": 129924,
    "job_title_short": "Data Scientist",
    "company_name": "Storm4",
    "salary_year_avg": "300000.0",
    "skills": "python"
  },
  {
    "job_id": 129924,
    "job_title_short": "Data Scientist",
    "company_name": "Storm4",
    "salary_year_avg": "300000.0",
    "skills": "pandas"
  },
  {
    "job_id": 129924,
    "job_title_short": "Data Scientist",
    "company_name": "Storm4",
    "salary_year_avg": "300000.0",
    "skills": "numpy"
  },
  {
    "job_id": 270455,
    "job_title_short": "Data Engineer",
    "company_name": "Durlston Partners",
    "salary_year_avg": "300000.0",
    "skills": "sql"
  },
  {
    "job_id": 270455,
    "job_title_short": "Data Engineer",
    "company_name": "Durlston Partners",
    "salary_year_avg": "300000.0",
    "skills": "python"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "sql"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "python"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "java"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "c"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "aws"
  },
  {
    "job_id": 38905,
    "job_title_short": "Data Scientist",
    "company_name": "Storm5",
    "salary_year_avg": "300000.0",
    "skills": "gcp"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "scala"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "java"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "spark"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 226011,
    "job_title_short": "Data Scientist",
    "company_name": "Walmart",
    "salary_year_avg": "300000.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "sql"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "python"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "nosql"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "r"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "sas"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "matlab"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "azure"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "databricks"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "aws"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "redshift"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "oracle"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "snowflake"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "spark"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "tableau"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "sas"
  },
  {
    "job_id": 178888,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "288000.0",
    "skills": "qlik"
  },
  {
    "job_id": 1177572,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "280000.0",
    "skills": "sql"
  },
  {
    "job_id": 1177572,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "280000.0",
    "skills": "bigquery"
  },
  {
    "job_id": 1177572,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "280000.0",
    "skills": "tableau"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "sql"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "python"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "java"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "cassandra"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "aws"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "spark"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "airflow"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 158782,
    "job_title_short": "Data Scientist",
    "company_name": "Algo Capital Group",
    "salary_year_avg": "275000.0",
    "skills": "tableau"
  },
  {
    "job_id": 257651,
    "job_title_short": "Data Scientist",
    "company_name": "Storm6",
    "salary_year_avg": "265000.0",
    "skills": "python"
  },
  {
    "job_id": 257651,
    "job_title_short": "Data Scientist",
    "company_name": "Storm6",
    "salary_year_avg": "265000.0",
    "skills": "opencv"
  },
  {
    "job_id": 89798,
    "job_title_short": "Data Scientist",
    "company_name": "Cnam - Auditeurs - Accueil",
    "salary_year_avg": "265000.0",
    "skills": "python"
  },
  {
    "job_id": 89798,
    "job_title_short": "Data Scientist",
    "company_name": "Cnam - Auditeurs - Accueil",
    "salary_year_avg": "265000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 89798,
    "job_title_short": "Data Scientist",
    "company_name": "Cnam - Auditeurs - Accueil",
    "salary_year_avg": "265000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "sql"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "python"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "r"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "spark"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "numpy"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "gdpr"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "tableau"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "power bi"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "qlik"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 1325996,
    "job_title_short": "Data Scientist",
    "company_name": "ZealoTech People",
    "salary_year_avg": "265000.0",
    "skills": "docker"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "sql"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "python"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "scala"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "r"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "spark"
  },
  {
    "job_id": 245928,
    "job_title_short": "Data Scientist",
    "company_name": "Stealth",
    "salary_year_avg": "262500.0",
    "skills": "hadoop"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "sql"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "python"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "bigquery"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "spark"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "pytorch"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "tableau"
  },
  {
    "job_id": 294863,
    "job_title_short": "Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "262500.0",
    "skills": "looker"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "sql"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "python"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "r"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "azure"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "databricks"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "aws"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "pandas"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "pyspark"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "jupyter"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "excel"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "tableau"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "power bi"
  },
  {
    "job_id": 552322,
    "job_title_short": "Data Analyst",
    "company_name": "AT&T",
    "salary_year_avg": "255829.5",
    "skills": "powerpoint"
  },
  {
    "job_id": 199110,
    "job_title_short": "Data Scientist",
    "company_name": "Stitch Fix",
    "salary_year_avg": "253500.0",
    "skills": "python"
  },
  {
    "job_id": 1275762,
    "job_title_short": "Data Scientist",
    "company_name": "Strativ Group",
    "salary_year_avg": "252500.0",
    "skills": "python"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "spark"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "kafka"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "keras"
  },
  {
    "job_id": 230458,
    "job_title_short": "Data Engineer",
    "company_name": "Twitch",
    "salary_year_avg": "251000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 595768,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "python"
  },
  {
    "job_id": 595768,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "scala"
  },
  {
    "job_id": 595768,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "databricks"
  },
  {
    "job_id": 595768,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "spark"
  },
  {
    "job_id": 561728,
    "job_title_short": "Data Engineer",
    "company_name": "AI Startup",
    "salary_year_avg": "250000.0",
    "skills": "python"
  },
  {
    "job_id": 561728,
    "job_title_short": "Data Engineer",
    "company_name": "AI Startup",
    "salary_year_avg": "250000.0",
    "skills": "scala"
  },
  {
    "job_id": 561728,
    "job_title_short": "Data Engineer",
    "company_name": "AI Startup",
    "salary_year_avg": "250000.0",
    "skills": "r"
  },
  {
    "job_id": 561728,
    "job_title_short": "Data Engineer",
    "company_name": "AI Startup",
    "salary_year_avg": "250000.0",
    "skills": "azure"
  },
  {
    "job_id": 58397,
    "job_title_short": "Data Scientist",
    "company_name": "Averity",
    "salary_year_avg": "250000.0",
    "skills": "sas"
  },
  {
    "job_id": 58397,
    "job_title_short": "Data Scientist",
    "company_name": "Averity",
    "salary_year_avg": "250000.0",
    "skills": "sas"
  },
  {
    "job_id": 538468,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "250000.0",
    "skills": "python"
  },
  {
    "job_id": 538468,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "250000.0",
    "skills": "aws"
  },
  {
    "job_id": 538468,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "250000.0",
    "skills": "gcp"
  },
  {
    "job_id": 543728,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "python"
  },
  {
    "job_id": 543728,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "scala"
  },
  {
    "job_id": 543728,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "databricks"
  },
  {
    "job_id": 543728,
    "job_title_short": "Data Engineer",
    "company_name": "Signify Technology",
    "salary_year_avg": "250000.0",
    "skills": "spark"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "sql"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "python"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "javascript"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "html"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "mongodb"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "vba"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "php"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "mongodb"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "aws"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "excel"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "tableau"
  },
  {
    "job_id": 1489914,
    "job_title_short": "Data Scientist",
    "company_name": "Smith Hanley Associates",
    "salary_year_avg": "250000.0",
    "skills": "powerpoint"
  },
  {
    "job_id": 1442149,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "sql"
  },
  {
    "job_id": 1442149,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "python"
  },
  {
    "job_id": 1442149,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "r"
  },
  {
    "job_id": 1513220,
    "job_title_short": "Data Scientist",
    "company_name": "Block",
    "salary_year_avg": "247500.0",
    "skills": "go"
  },
  {
    "job_id": 1513220,
    "job_title_short": "Data Scientist",
    "company_name": "Block",
    "salary_year_avg": "247500.0",
    "skills": "c"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "sql"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "python"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "r"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "go"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "tableau"
  },
  {
    "job_id": 764457,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "247500.0",
    "skills": "looker"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "python"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "scala"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "java"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "c++"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "spark"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "airflow"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 1118358,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 151972,
    "job_title_short": "Data Engineer",
    "company_name": "Movable Ink",
    "salary_year_avg": "245000.0",
    "skills": "nosql"
  },
  {
    "job_id": 151972,
    "job_title_short": "Data Engineer",
    "company_name": "Movable Ink",
    "salary_year_avg": "245000.0",
    "skills": "aws"
  },
  {
    "job_id": 151972,
    "job_title_short": "Data Engineer",
    "company_name": "Movable Ink",
    "salary_year_avg": "245000.0",
    "skills": "gcp"
  },
  {
    "job_id": 223269,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "sql"
  },
  {
    "job_id": 223269,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "python"
  },
  {
    "job_id": 223269,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Airbnb",
    "salary_year_avg": "245000.0",
    "skills": "r"
  },
  {
    "job_id": 204320,
    "job_title_short": "Data Engineer",
    "company_name": "Handshake",
    "salary_year_avg": "245000.0",
    "skills": "go"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "sql"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "python"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "nosql"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "r"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "sas"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "matlab"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "azure"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "aws"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "redshift"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "oracle"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "spark"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "tableau"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "sas"
  },
  {
    "job_id": 228641,
    "job_title_short": "Data Scientist",
    "company_name": "Teradata",
    "salary_year_avg": "243500.0",
    "skills": "qlik"
  },
  {
    "job_id": 609418,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "sql"
  },
  {
    "job_id": 609418,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "python"
  },
  {
    "job_id": 609418,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "java"
  },
  {
    "job_id": 609418,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "perl"
  },
  {
    "job_id": 2446,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "sql"
  },
  {
    "job_id": 2446,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "python"
  },
  {
    "job_id": 2446,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "java"
  },
  {
    "job_id": 2446,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "242000.0",
    "skills": "perl"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "sql"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "python"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "java"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "golang"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "gcp"
  },
  {
    "job_id": 1066936,
    "job_title_short": "Data Scientist",
    "company_name": "OpenX",
    "salary_year_avg": "240000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 152298,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "sql"
  },
  {
    "job_id": 152298,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "python"
  },
  {
    "job_id": 152298,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "bigquery"
  },
  {
    "job_id": 152298,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "tableau"
  },
  {
    "job_id": 245337,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "sql"
  },
  {
    "job_id": 245337,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "python"
  },
  {
    "job_id": 245337,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "bigquery"
  },
  {
    "job_id": 245337,
    "job_title_short": "Data Scientist",
    "company_name": "Home Depot / THD",
    "salary_year_avg": "240000.0",
    "skills": "tableau"
  },
  {
    "job_id": 125352,
    "job_title_short": "Senior Data Engineer",
    "company_name": "MongoDB",
    "salary_year_avg": "240000.0",
    "skills": "mongodb"
  },
  {
    "job_id": 125352,
    "job_title_short": "Senior Data Engineer",
    "company_name": "MongoDB",
    "salary_year_avg": "240000.0",
    "skills": "mongodb"
  },
  {
    "job_id": 23312,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "237500.0",
    "skills": "python"
  },
  {
    "job_id": 23312,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "237500.0",
    "skills": "r"
  },
  {
    "job_id": 23312,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "237500.0",
    "skills": "matplotlib"
  },
  {
    "job_id": 23312,
    "job_title_short": "Data Scientist",
    "company_name": "Lawrence Harvey",
    "salary_year_avg": "237500.0",
    "skills": "tableau"
  },
  {
    "job_id": 511797,
    "job_title_short": "Data Scientist",
    "company_name": "Glocomms",
    "salary_year_avg": "237500.0",
    "skills": "sql"
  },
  {
    "job_id": 511797,
    "job_title_short": "Data Scientist",
    "company_name": "Glocomms",
    "salary_year_avg": "237500.0",
    "skills": "python"
  },
  {
    "job_id": 511797,
    "job_title_short": "Data Scientist",
    "company_name": "Glocomms",
    "salary_year_avg": "237500.0",
    "skills": "r"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "python"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "nosql"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "java"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "shell"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "javascript"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "cassandra"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "azure"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "aws"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "spark"
  },
  {
    "job_id": 9791,
    "job_title_short": "Senior Data Engineer",
    "company_name": "Capital One",
    "salary_year_avg": "236500.0",
    "skills": "kafka"
  },
  {
    "job_id": 1268451,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "235375.0",
    "skills": "sql"
  },
  {
    "job_id": 1268451,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "235375.0",
    "skills": "python"
  },
  {
    "job_id": 1268451,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "235375.0",
    "skills": "r"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "python"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "r"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "bigquery"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "tableau"
  },
  {
    "job_id": 666561,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Movable Ink",
    "salary_year_avg": "235000.0",
    "skills": "looker"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "sql"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "python"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "scala"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "r"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "golang"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "aws"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "redshift"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "spark"
  },
  {
    "job_id": 456144,
    "job_title_short": "Data Engineer",
    "company_name": "LTK",
    "salary_year_avg": "235000.0",
    "skills": "kafka"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "sql"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "python"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "r"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "c"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "databricks"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "spark"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "pandas"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "pyspark"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "airflow"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "kafka"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "nltk"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "tidyverse"
  },
  {
    "job_id": 51877,
    "job_title_short": "Data Scientist",
    "company_name": "Fairmarkit",
    "salary_year_avg": "235000.0",
    "skills": "docker"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "sql"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "python"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "aws"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "bigquery"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "redshift"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "gcp"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "airflow"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "kafka"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "looker"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "terraform"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 14251,
    "job_title_short": "Data Engineer",
    "company_name": "Hinge",
    "salary_year_avg": "234500.0",
    "skills": "docker"
  },
  {
    "job_id": 11602,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "233000.0",
    "skills": "sql"
  },
  {
    "job_id": 11602,
    "job_title_short": "Data Engineer",
    "company_name": "Meta",
    "salary_year_avg": "233000.0",
    "skills": "python"
  },
  {
    "job_id": 99305,
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "salary_year_avg": "232423.0",
    "skills": "sql"
  },
  {
    "job_id": 99305,
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "salary_year_avg": "232423.0",
    "skills": "python"
  },
  {
    "job_id": 99305,
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "salary_year_avg": "232423.0",
    "skills": "r"
  },
  {
    "job_id": 99305,
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "salary_year_avg": "232423.0",
    "skills": "hadoop"
  },
  {
    "job_id": 99305,
    "job_title_short": "Data Analyst",
    "company_name": "Pinterest Job Advertisements",
    "salary_year_avg": "232423.0",
    "skills": "tableau"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "sql"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "python"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "r"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "sas"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "spark"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "pyspark"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "hadoop"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "sas"
  },
  {
    "job_id": 1794860,
    "job_title_short": "Data Scientist",
    "company_name": "Infineon Technologies",
    "salary_year_avg": "231657.296875",
    "skills": "spss"
  },
  {
    "job_id": 499503,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Snowflake",
    "salary_year_avg": "230625.0",
    "skills": "snowflake"
  },
  {
    "job_id": 1197837,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Liberty Mutual Insurance",
    "salary_year_avg": "230400.5",
    "skills": "sql"
  },
  {
    "job_id": 1197837,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Liberty Mutual Insurance",
    "salary_year_avg": "230400.5",
    "skills": "python"
  },
  {
    "job_id": 1197837,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Liberty Mutual Insurance",
    "salary_year_avg": "230400.5",
    "skills": "r"
  },
  {
    "job_id": 1197837,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Liberty Mutual Insurance",
    "salary_year_avg": "230400.5",
    "skills": "excel"
  },
  {
    "job_id": 1197837,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Liberty Mutual Insurance",
    "salary_year_avg": "230400.5",
    "skills": "powerpoint"
  },
  {
    "job_id": 281284,
    "job_title_short": "Data Scientist",
    "company_name": "Harnham",
    "salary_year_avg": "230000.0",
    "skills": "python"
  },
  {
    "job_id": 281284,
    "job_title_short": "Data Scientist",
    "company_name": "Harnham",
    "salary_year_avg": "230000.0",
    "skills": "tensorflow"
  },
  {
    "job_id": 281284,
    "job_title_short": "Data Scientist",
    "company_name": "Harnham",
    "salary_year_avg": "230000.0",
    "skills": "pytorch"
  },
  {
    "job_id": 1258179,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "sql"
  },
  {
    "job_id": 1258179,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "python"
  },
  {
    "job_id": 1258179,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "r"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "sql"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "python"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "r"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "go"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "tableau"
  },
  {
    "job_id": 1824704,
    "job_title_short": "Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229500.0",
    "skills": "looker"
  },
  {
    "job_id": 1163221,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229000.0",
    "skills": "sql"
  },
  {
    "job_id": 1163221,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229000.0",
    "skills": "python"
  },
  {
    "job_id": 1163221,
    "job_title_short": "Senior Data Scientist",
    "company_name": "Reddit",
    "salary_year_avg": "229000.0",
    "skills": "r"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "sql"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "python"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "nosql"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "java"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "go"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "cassandra"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "azure"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "aws"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "snowflake"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "spark"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "kafka"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "gdpr"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "splunk"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "terraform"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "kubernetes"
  },
  {
    "job_id": 173752,
    "job_title_short": "Data Engineer",
    "company_name": "Henry Schein One",
    "salary_year_avg": "227630.0",
    "skills": "docker"
  },
  {
    "job_id": 52051,
    "job_title_short": "Data Scientist",
    "company_name": "Crunchbase",
    "salary_year_avg": "225000.03125",
    "skills": "python"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "sql"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "python"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "scala"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "azure"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "aws"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "gcp"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "spark"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "pandas"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "numpy"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "hadoop"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "scikit-learn"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "matplotlib"
  },
  {
    "job_id": 1467798,
    "job_title_short": "Data Scientist",
    "company_name": "Braintrust",
    "salary_year_avg": "225000.0",
    "skills": "tableau"
  }
]
*/
