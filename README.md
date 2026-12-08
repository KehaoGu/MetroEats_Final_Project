

\# MetroEats Final Project – Milestone 3



\## Project Information



\- Author: Kehao Gu

\- University: Northeastern University

\- Course: ALY6600

\- Platform: Google BigQuery

\- Transformation Tool: dbt



\## Project Overview



This project transforms the MetroEats normalized database

into a dimensional star schema using dbt. The objective

is to improve analytical efficiency, data quality,

maintainability, and reproducibility.



\## Data Architecture



\- 5 raw data sources

\- 5 staging models

\- 1 intermediate model

\- 1 customer snapshot (SCD Type 2)

\- 5 dimension tables

\- 1 order-line fact table

\- 5,011 order lines

\- 2,600 distinct orders



\## Project Structure



\- models/staging: Data cleaning and standardization

\- models/intermediate: Business logic and transformations

\- models/marts: Dimension and fact tables

\- snapshots: Customer historical tracking

\- tests: Custom data quality tests

\- analyses: Analytical SQL queries

\- submission: Standalone DDL and analytical SQL files



\## Data Quality Testing



A total of 45 dbt tests were executed:



| Test Category | Passed | Warnings | Errors |

|---|---:|---:|---:|

| Generic Tests | 38 | 0 | 0 |

| Singular Tests | 5 | 2 | 0 |

| Total | 43 | 2 | 0 |



The two warnings identified:



\- 4,883 restaurant-menu inconsistencies

\- 62 potentially abnormal quantity records



These records were retained for further business validation.



\## Analytical Queries



1\. Monthly Revenue and Running Total using SUM()

2\. Top Three Restaurants by Cuisine using DENSE\_RANK()

3\. Month-over-Month Revenue Growth using LAG()



\## Execution Instructions



Configure a BigQuery dbt profile and load the five raw

source tables before running the following commands.



```bash

dbt debug

dbt run --select path:models/staging

dbt snapshot

dbt run

dbt test

dbt docs generate

dbt docs serve

```



\## Known Limitations



BigQuery Sandbox restricts DML operations required for

subsequent snapshot updates. Initial snapshot creation

was completed, but historical SCD Type 2 updates require

further validation in a full BigQuery environment.



Revenue calculations include all order statuses.

Restaurant-menu inconsistencies require further investigation.



\## Conclusion



The project demonstrates dimensional modeling, automated

ELT transformations, data quality testing, data lineage,

and analytical SQL using window functions.



