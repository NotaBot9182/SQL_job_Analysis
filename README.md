# Introduction
The tech job market moves fast! 💨 This project dives deep into a job posting dataset to find out what's *really* happening. Using only SQL 🔍, I'm tackling the big questions:

* 💰 What are the highest-paying tech roles right now related to Data Analysis?
* 🔥 Which skills (like `Python`, `SQL`, `AWS`, `AI`) are most in-demand?
* 💸 What's the average salary for jobs that require *your* favorite skill?
* 🤔 What are the 'optimal' skills required for
Data analysis? 

SQL queries? Check them out here: [project_sql folder]
    

# Background
The tech job market is a maze. 😵‍💫

New tools, frameworks, and buzzwords pop up every day. ⚡️ It's incredibly hard for students, job seekers, and even experienced professionals to know which skills are *actually* in-demand and which are just temporary hype.


Instead of relying on opinions or old articles, I decided to ask the data directly. 📊 This project was born from a simple idea: **Use the power of SQL to analyze thousands of real-world job postings.**

## The quesions I wanted to answer in my SQL queries were:
1. What are the top-paying jobs for Data analyst in India?
2. What skills are required for these top-paying jobs?
3. What skills are in demand for Data analysis in India?
4. Which skills are associated with higher salaries?
5. What are the most 'optimal' skills to learn?
# Tools I used
🛠️ Tools I Used

This entire analysis was performed using a simple but powerful set of tools.

* **SQL** 🗃️: The language used for all data analysis, querying, and manipulation.
* **PostgreSQL** 🐘: The database system used to store the data and run the queries.
* **VS Code** 💻: The code editor for writing `.sql` files and this README.
* **Git & GitHub** 🐙: Used for version control and hosting the project repository.
# The analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here's how I approached each question:

### 1. Top paying Data Analyst Jobs in India
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT 
    job_id,
    job_title,
    company_dim.name,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM 
    job_postings_fact
LEFT JOIN company_dim on job_postings_fact.company_id=company_dim.company_id
WHERE
    job_title_short='Data Analyst' AND 
    job_location LIKE '%India' AND
    salary_year_avg is NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```
Here is a breakdown of the analysis:
* **Tier 1: The Architect & Researcher Level ($164k - $177k)**

    * This top tier is dominated by highly specialized roles. The Staff Researcher stands out as the highest-paid position at $177k.

    * Following closely are the various Architect roles (Data Arch 2023, Healthcare Arch, Migration Arch, Data Architect), which show remarkable consistency by clustering in the $164k - $165k range. This suggests that the "Architect" title itself carries a high and stable market value, regardless of the specific specialization.

* **📊 Tier 2: The Analyst Level ($111k - $119k)**

    * This second tier contains the analyst roles. The Senior Business Analyst ($119k) and Sr Enterprise ($118k) roles are at the top of this bracket.

    * The Data Analyst role forms the baseline at $111k.


![Top paying rools](q1_ans.png)
*Bar graph visualizing the salary for the top 8 salaries for data analysts; ChatGPT generated this graph from my SQL query results*

### 2.Skills for these Top paying jobs
This query identifies the specific skills required for the top 10 highest-paying "Data Analyst" jobs in India . It first uses a Common Table Expression (CTE) to find these top 10 roles by salary, then joins with the skills tables to list every skill (like Python, SQL, Tableau, etc.) associated with each of those high-paying positions.

```sql
WITH top_india as(
SELECT 
    job_id,
    job_title,
    company_dim.name,
    salary_year_avg
FROM 
    job_postings_fact
LEFT JOIN company_dim on job_postings_fact.company_id=company_dim.company_id
WHERE
    job_title_short='Data Analyst' AND 
    job_location LIKE '%India' AND
    salary_year_avg is NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
)

SELECT 
    top_india.*,
    skills
FROM 
    top_india
INNER JOIN skills_job_dim ON top_india.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
ORDER BY
    top_india.salary_year_avg DESC

```
**This analysis of the top 10 highest-paying analyst jobs in India reveals that employers seek versatile.**

* Core Skills: SQL (7 mentions) and Power BI (6 mentions) are the most critical, non-negotiable skills for data extraction and visualization.

* High-Value Differentiators: What sets these top roles apart is the demand for a wider tech stack. This includes:

    * Coding: Python (4 mentions)
    * Cloud: Azure (4) and AWS (3)

* Database & Big Data: Oracle (4), Spark (3), and MongoDB (3)
![Top Skills for Those roles](q2_ans.png)

### 3. Skills that are in demand for Data Analyst in India
This query finds the top 5 most in-demand skills for "Data Analyst" jobs located in India . It works by counting how many job postings for Data Analysts in India mention each skill and then returns the five skills with the highest counts.
```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) as demand
FROM 
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
WHERE
    job_title_short='Data Analyst' AND
    job_location LIKE '%India'
GROUP BY
    skills
ORDER BY
    demand DESC
LIMIT 5;
```
**💡 Analysis: Top 5 In-Demand Skills (India)**
The top 5 skills for Data Analysts in India reveal a clear, three-part toolkit:

* Core Data Handling: SQL (2,561) is the undisputed #1 skill, establishing it as the essential foundation for any analyst role.

* Analysis Tools: A powerful combination of Python (1,802) for advanced, programmatic analysis and Excel (1,718) for ad-hoc business tasks is required.

* Visualization: High demand for both Tableau (1,346) and Power BI (1,043) shows that translating analysis into visual dashboards is a critical, non-negotiable part of the job.

Key Takeaway 🚀
* The ideal Data Analyst in the Indian market is a versatile professional who is an expert in SQL, proficient in both Python and Excel, and skilled in at least one major BI tool.

![Skills in demand](q3_ans.png)

### 4. Top playing Skills for Data Analyst in India
This query identifies the skills that unlock the highest salaries for Data Analysts in India.
```sql
SELECT 
    skills,
    ROUND(AVG(salary_year_avg),2) as avg_salary
FROM 
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
WHERE
    job_title_short='Data Analyst' AND
    job_location LIKE '%India' AND 
    salary_year_avg is NOT NULL
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 10;
```
**💡 Analysis: Top 10 Highest-Paying Skills(India)**
* The results are striking. The skills on this list are not traditional analyst tools like Excel or Tableau. Instead, the top-paying skills are almost exclusively Data Engineering, Database Management, and Infrastructure tools.

    * The $165k "Engineer" Tier 💻 The top five skills are all clustered at an average salary of $165,000. This isn't an analyst's toolkit; it's a data engineer's:
    * postgresql & mysql: Deep knowledge of advanced relational databases.
    * pyspark: Expertise in big data processing.
    * linux: Understanding the server-side operating system.
    * gitlab: DevOps/CI/CD skills for managing code and deployment.

* The Specialized Tier (Data & Governance) 🔒 Following closely are highly specialized skills:
    * neo4j ($164k): A graph database, used for complex network analysis.
    * gdpr ($164k): Expertise in data privacy and governance, a critical business skill.
    * The Modern Data Stack Tier 🚀 The rest of the list is filled with powerful tools for building and managing modern data pipelines:
    * airflow ($138k): The industry standard for data workflow orchestration.
    * mongodb ($136k): The most popular NoSQL database for flexible data.
    * databricks ($136k): A unified platform for data analytics and AI (often using Spark)

![Top paying Skills](q4_ans.png)

### 5. Most Optimal skills to learn for Data Analyis
This query is designed to find the most optimal skills for a Data Analyst. 🚀

It identifies the "sweet spot" by finding skills that are both in-demand (more than 10 job postings) and have a high average salary. It filters out obscure skills and then sorts the list to show which skills offer the best return, balancing high pay with reasonable demand.
```sql
WITH skills_in_demand as (
    SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) as demand
FROM 
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
WHERE
    job_title_short='Data Analyst' AND
    salary_hour_avg is not NULL
GROUP BY
    skills_dim.skill_id
), skills_avg_sal as(
    SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    ROUND(AVG(salary_year_avg),2) as avg_salary
FROM 
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id=skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id
WHERE
    job_title_short='Data Analyst' AND
    salary_year_avg is NOT NULL
GROUP BY
    skills_dim.skill_id
)

SELECT
    skills_in_demand.skill_id,
    skills_in_demand.skills,
    avg_salary,
    demand
FROM skills_in_demand
INNER JOIN skills_avg_sal on skills_in_demand.skill_id=skills_avg_sal.skill_id
WHERE
    demand>10
ORDER BY
    avg_salary DESC
```
**💡 Analysis: The Most Optimal Skills (Balancing Salary vs. Demand)**
This analysis helps identify the "sweet spot" skills that offer both high salaries and solid demand (more than 10 job postings).
* Top Tier (High Pay, Niche Demand): The absolute highest-paying skills (like kafka at $130k, perl at $125k, and tensorflow at $121k) are for specialized, high-level roles. Their demand is lower (14-24 postings) because they are not required for every analyst job.
    * The Optimal "Sweet Spot" (High Pay, High Demand): The best balance is found in skills related to the modern data stack. These tools are in high demand and still command elite salaries:
    * snowflake is a clear winner, with a high salary of $111,578 and strong demand (151 postings).
    * Cloud Platforms are essential: aws ($106k, 182 postings) and azure ($105k, 112 postings) both show high demand and six-figure salaries.
    * Big Data tools like spark ($113k, 62 postings) and databricks ($113k, 55 postings) also offer top-tier pay with good demand.

* Foundational Skills (Core Demand): The most common skills have the highest demand, forming the foundation of all data analysis:
    * sql: 1,929 postings ($96k avg).
    * excel: 1,694 postings ($86k avg).
    * tableau: 1,062 postings ($98k avg).
    * python: 920 postings ($101k avg).
# What I learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:

* 🧩 **Complex Query Crafting**: Mastered the art of advanced SQL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.

* 📊 **Data Aggregation**: Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG () into my data-summarizing sidekicks.

* 💡 **Analytical Wizardry**: Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.
# Conclutions
### Insights
1. **Top-Paying Data Analyst Jobs**: The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!
2. **Skills for Top-Paying Jobs**: High-paying data analyst jobs require advanced proficiency in SQL, suggesting it's a critical skill for earning a top salary.
3. **Most In-Demand Skills**: SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.
4. **Skills with Higher Salaries**: Specialized skills, such as SVN and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.
5. **Optimal Skills for Job Market Value**: SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.
### Closing thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.