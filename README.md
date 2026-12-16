
# MetroEats Final Project

**Author:** Kehao Gu  
**Course:** ALY6600
**University:** Northeastern University  
**Deliverable:** Final Project – Milestone 4

## 1. Project Overview

The aim of this project is to build a full set of processes to take source data from MetroEats and load it to a star schema, then perform various analyses and provide reports via SQL and a Power BI report.

It encompasses profiling, normalization, designing a star schema, dbt, tests and BI reporting.

## 2. Data Sources and Profiling

The source data consists of five CSV datasets loaded into Google BigQuery.

| Source Table | Records |
|---|---:|
| fp_orders | 5,011 |
| fp_customers | 200 |
| fp_restaurants | 42 |
| fp_menu_items | 150 |
| fp_drivers | 30 |

There are 5,011 rows in the Orders table, for 2,600 unique Orders.

A number of issues were highlighted as a result of profiling, including nulls, poor quality of phone numbers, multiple Tip values per Order, high and low values for Quantity, and discrepancies with Restaurants and Menus.

## 3. Project Evolution

- Milestone 1: Profile, clean and normalize data; determine appropriate relational structure.
- Milestone 2: Write a range of SQL to answer business questions.
- Milestone 3: Develop star schema, implement in dbt, determine appropriate SCDs, write tests.
- Milestone 4: Build Power BI report; document and present on project.


## 4. Dimensional Model

The warehouse follows a star schema with one central fact table and five dimensions.

| Table | Purpose |
|---|---|
| fct_order_line | Transaction-level business measures |
| dim_customer | Customer attributes and loyalty information |
| dim_restaurant | Restaurant and cuisine information |
| dim_menu_item | Menu item attributes |
| dim_driver | Driver information |
| dim_date | Calendar-based analysis |

There is 1 row for each line on an order.

All joins to dimensions from the fact table are on surrogate keys, with Order ID being a degenerate dimension.

Queries, aggregations and most dashboard functionality will work well against this model.

## 5. Slowly Changing Dimensions

| Attribute | SCD Type |
|---|---|
| Customer loyalty tier | Type 2 |
| Customer geographic attributes | Type 2 |
| Customer contact information | Type 1 |
| Customer signup date | Type 0 |
| Restaurant attributes | Type 1 |
| Menu item attributes | Type 1 |
| Driver descriptive attributes | Type 1 |
| Driver hire date | Type 0 |
| Calendar attributes | Type 0 |

This table will store all changes over time to a customer's loyalty tier and location.

All fields are Type 1, that is, they show the current state of each attribute, except for the Type 0 fields..

## 6. dbt Pipeline

The project uses dbt and Google BigQuery to implement a modular ELT pipeline.

Pipeline architecture:

Raw Sources
    → Staging Models
    → Intermediate Models and Customer Snapshot
    → Dimensional Models
    → Fact Table
    → Analytical Queries and Power BI

Data and data types are conformed as required in the staging area.

Order line level facts are calculated, and tips, which appear at order level, are apportioned, in the intermediate area.

The 5 dimension tables and main fact table are built in the mart.

Refs are used throughout to define downstream dependencies, and hence the DAG. 

## 7. Testing Strategy

The project includes 45 automated dbt tests.

| Test Result | Count |
|---|---:|
| Passed | 43 |
| Warnings | 2 |
| Errors | 0 |
| Total | 45 |

All tables were tested for unique, not null, valid and foreign key constraints.

Additional business rule checks included correct fact grain, revenues, tips, number of customers, quantities and menus available at each restaurant.

As a result of these tests, there are 2 warning conditions:

- 4,883 rows fail the check on menus available at restaurants
- 62 rows fail the quantity check 

No changes have been made to these rows, which are all logged.

## 8. Analytical SQL

These all make use of various window functions:

1. Running total of revenue per month, with SUM() OVER.
2. The 3 highest grossing restaurants for each type of cuisine, with DENSE_RANK.
3. MoM change in revenue, with LAG. 

SQL to produce each of these is included in the submissions.

## 9. Power BI Dashboard

The MetroEats Business Performance Dashboard connects directly to the BigQuery star schema rather than the raw source tables.

Dashboard file:

ALY6600_FPDashboard_KehaoGu.pbix

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | $177,635.14 |
| Total Orders | 2,600 |
| Total Order Lines | 5,011 |
| Average Order Value | $68.32 |

### Business Questions

| Dashboard View | Business Question |
|---|---|
| Monthly Revenue Trend | How does revenue change over time? |
| Revenue by Cuisine Type | Which cuisine categories generate the most revenue? |
| Top 10 Restaurants by Revenue | Which restaurant partners generate the most revenue? |

Interactive filters include cuisine type, year, and customer loyalty tier.

### Dashboard Overview

![Dashboard Overview](dashboard/Dashboard_Overview.png)

### Interactive Filtering

![Interactive Filter](dashboard/Dashboard_Interactive_Filter.png)

## 10. Key Business Insights

- Revenue was highest in August 2024 at $20,117.25.
- Cuisine type with the most revenue was Salads.
- Patty Palace had the greatest revenue. 
- Total revenue from Pizza was $19,558.21 over 272 orders, giving an average order value of $71.91 compared to an overall average of $68.32.

This information could be useful when deciding which restaurants to partner with, run promotions with, and so on.

## 11. Assumptions and Limitations

- Results will vary with the quality and completeness of input data sets.
- There are various discrepancies between restaurants and their menus which have not been reconciled, so little joint analysis can be done.
- Some extreme values of number of items may distort total revenues.
- It is possible that February 2025 is a partial month.
- Any changes to customers prior to the first snapshot date are unknown.
- The BigQuery sandbox does not permit DML, so all aspects of updating further SCD2 snapshots could not be tested.
- Revenues are an estimate of total net revenue, and will not be equal to commissions or profits received by MetroEats.

## 12. Technology Stack

- Google BigQuery
- dbt Core
- SQL
- Power BI Desktop
- Python
- Git and GitHub

## 13. Repository Structure

```text
MetroEats_Final_Project/
├── analyses/
├── models/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
├── snapshots/
├── tests/
├── submission/
├── dashboard/
├── dbt_project.yml
├── .gitignore
└── README.md
```

## 14. Setup and Execution

### Clone the Repository

```bash
git clone https://github.com/KehaoGu/MetroEats_Final_Project.git
cd MetroEats_Final_Project
```

### Install Dependencies

Python 3.12 is recommended.

```bash
pip install dbt-core==1.12.8 dbt-bigquery==1.12.5
```

### Configure BigQuery

Ensure you have a Google Cloud Project set up and a BigQuery dataset called 'retail' in the US region.

Load each of the 5 base CSV files from MetroEats into BigQuery, with the corresponding table names as per Section 2. 

The original project uses:

- Project: aly6600-509417
- Dataset: retail
- Location: US

These will need changing if loading data into another project.

Set up details in profiles.yml for dbt running locally. Use the profile name from dbt_project.yml, OAuth, relevant project and dataset, region US, and 4 threads.

Ensure you have the Google Cloud SDK installed, and log in to your account. 

```bash
gcloud auth application-default login
```

### Execute the Pipeline

```bash
dbt debug
dbt run --select staging
dbt snapshot
dbt run
dbt test
```

Subsequent snapshot updates require a BigQuery environment supporting DML.

### Generate Documentation

```bash
dbt docs generate
dbt docs serve
```

### Open the Dashboard

Open the PBIX file using Power BI Desktop.

Set up your connection to BigQuery using appropriate authorization, and populate your set of dimension tables. 

## 15. Conclusion

As shown, starting with base transactions, it is possible to build out a robust, well-tested suite of tables suitable for end-user analysis.

With appropriate dimensions in place, and the power of dbt, further SQL and Power BI, many more reports could readily be developed to support the business. 
