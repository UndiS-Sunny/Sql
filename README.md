# Introduction
Diving into the data job market focusing on data analysis roles, This project explores 💰 top-paying jobs, 🔍 in-demand skills and where high demand meets high salary in data analytics.

SQL queries? Check them out here: [Project_SQL folder](/Project_SQL/)

# Background

This project was created to better navigate the data analyst job market by identifying high-paying, in-demand roles and the skills that drive them. The goal is to make job searching more efficient by highlighting which skills are most valuable and worth prioritizing.

The dataset used in this analysis comes from SQL Course
 and includes detailed information on job titles, salaries, locations, and required skills. By analyzing this data with SQL, the project uncovers actionable insights for aspiring and current data analysts seeking optimal career opportunities.

### _Key Questions Explored_

This analysis aims to answer the following questions:

1 - Which data analyst roles offer the highest salaries?

2 - What skills are required for these top-paying positions?

3 - Which skills are most in demand across data analyst roles?

4 - Which skills are linked to higher salaries?

5 - What skills provide the best return on investment to learn?

# Tools I Used
To conduct this in-depth analysis of the data analyst job market, I utilized a set of essential tools:

__SQL__: The core of the analysis, used to query the dataset and extract meaningful insights.

__PostgreSQL__: The database management system chosen for storing and managing job posting data efficiently.

__Visual Studio Code__: My primary environment for writing, managing, and executing SQL queries.

__Git & GitHub__: Used for version control and collaboration, enabling transparent tracking of analysis and code changes.

# The Analysis
Each query for this product aimed at investigating specific aspects of the data analyst job market. Here's how i approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest paying roles I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```
SELECT
    job_id,
    job_title_short,
    name AS company_name,
    job_location,
    job_via,
    job_schedule_type,
    job_posted_date::DATE,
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
LIMIT 80;
```

**Salary Range:** The highest-paying data analyst positions in 2023 offer salaries between $184,000 and $650,000, highlighting the strong earning potential in this field.

**Diverse Employers:** High salaries are offered by a wide range of companies, including SmartAsset, Meta, and AT&T, showing that demand for data analysts spans multiple industries.

**Variety of Job Titles:** Roles vary widely, from Data Analyst to Director of Analytics, reflecting the different responsibilities, seniority levels, and specializations within data analytics.

![Top 15 Paying Roles](Assets\2top_paying_15job_skills.png)
*Bar graph visualizing the salary for the top 15 salaries for data analysts; ChatGPT generated this graph from my SQL query results*

# What I Learned 
Throughout this journey, I significantly leveled up my SQL skill set with some serious power moves:

🚀 Advanced Query Development: Honed my ability to write complex SQL, seamlessly joining tables and expertly using WITH clauses to handle temporary tables with precision.

📊 Data Aggregation Expertise: Became fluent with **GROUP BY** and transformed aggregate functions like **COUNT()** and **AVG()** into tools for creating clear, compelling data insights.

🧠 Analytical Problem-Solving: Strengthened my real-world analytical thinking by turning business questions into meaningful, action-driven SQL queries.

# Conclusions

### **Insights**

Based on the analysis, several key takeaways emerged:

1. **Top-Paying Data Analyst Roles:** The highest-paying remote data analyst positions span a broad salary range, with top roles reaching up to **$650,000**.

2. **Skills Behind High Salaries:** Advanced SQL proficiency is a common requirement for top-paying data analyst roles, highlighting it as a critical skill for maximizing earning potential.

3. **Most In-Demand Skill:** SQL stands out as the most sought-after skill in the data analyst job market, making it essential for candidates seeking strong employment opportunities.

4. **Skills Linked to Higher Pay:** Specialized technical skills such as SVN and Solidity are associated with the highest average salaries, reflecting a premium placed on niche expertise.

5. **Best Skills for Market Value:** SQL leads both in demand and average salary, positioning it as one of the most valuable skills for data analysts looking to optimize their marketability.
Here’s a refined rephrased version you can copy and paste:

### **Closing Thoughts**

This project strengthened my SQL capabilities while delivering meaningful insights into the data analyst job market. The analysis offers clear guidance for prioritizing skill development and shaping effective job search strategies. By concentrating on high-demand, high-paying skills, aspiring data analysts can position themselves more competitively in the field. Overall, this exploration underscores the importance of continuous learning and staying adaptable as new trends emerge in data analytics.

