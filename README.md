# Data Analyst Job Market Analysis | PostgreSQL

Which skills appeared most often in remote Data Analyst job postings in 2023? And did postings with annual salary data ask for the same skills as postings without it?

This project combines guided SQL exercises with a follow-up analysis that compares skill demand across those two groups.

## Project files

- [Analysis queries](./project_sql/)
- [Database setup scripts](./sql_load/)
- [Salary data and skill mix query](./project_sql/6_independent_analysis_salary_disclosure_affect_skill_mix.sql)

**Source and credit:** The dataset, database schema, and guided exercises come from [Luke Barousse’s SQL for Data Analytics course project](https://github.com/lukebarousse/SQL_Project_Data_Job_Analysis).

## Most common skills in 2023

I filtered the dataset to remote Data Analyst postings dated in 2023, joined the postings to their listed skills, and counted distinct postings per skill.

| Skill | Postings that mention the skill |
| --- | ---: |
| SQL | 7,285 |
| Excel | 4,606 |
| Python | 4,329 |
| Tableau | 3,741 |
| Power BI | 2,605 |

SQL was the most common skill, followed by Excel and Python.

## Follow-up analysis: Does the skill mix differ when salary data is available?

Only **603 of 13,314 postings (4.5%)** had an annual salary value. I used PostgreSQL common table expressions and filtered counts to compare the percentage of postings mentioning each skill in the two groups. I grouped skill names without regard to case and counted each posting only once per skill.

| Skill | With annual salary data (n = 603) | Without annual salary data (n = 12,711) |
| --- | ---: | ---: |
| SQL | 66.0% | 54.2% |
| Excel | 42.3% | 34.2% |
| Python | 39.1% | 32.2% |
| Tableau | 38.0% | 27.6% |
| Power BI | 18.1% | 19.6% |
| R | 24.5% | 15.7% |
| SAS | 10.4% | 6.8% |
| Looker | 8.1% | 6.4% |

SQL and Tableau were **11.8 and 10.4 percentage points more common**, respectively, in postings with annual salary data. Power BI was slightly less common in that group. The difference matters because salary rankings based on these postings describe a small subset with a different skill mix, not all remote Data Analyst postings in the dataset.

## Data quality check

The unfiltered query found 7,291 distinct remote Data Analyst postings that mentioned SQL. Six fell outside 2023, leaving 7,285 in scope. The difference came from the date filter, not duplicate rows.

## Limitations

- The analysis describes remote Data Analyst postings in this dataset from 2023, not the current job market.
- Percentages use all postings in each salary group. One posting can mention several skills, so the percentages are not meant to add up to 100%.
- The comparison shows an association between salary data availability and the skills listed. It does not show that listing a skill changes pay.