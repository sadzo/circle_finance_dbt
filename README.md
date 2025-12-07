# Circle Finance dbt Mini Project

This mini-project demonstrates how I would approach modern analytics engineering and finance data modeling using a dbt-style project structure.  
I created this project specifically as part of my application for the **Finance Data Analyst** role at **Circle**, to showcase my ability to structure data pipelines, model financial metrics, and think in a clean warehouse architecture.

---

## Purpose of the Project

The goal of this project is to provide a small but realistic example of:

- How I organize raw → staging → mart data layers  
- How I model **Monthly Revenue** and **ARR (Annual Recurring Revenue)**  
- How I apply **modern data practices** such as tests, modular SQL, and clean structure  
- How I think about building the foundation for FP&A, forecasting, and financial reporting  

It is intentionally minimal and easy to review, for a small start for me to gain a deeper understanding.

---

## Tech Stack

dbt-duckdb

DuckDB

SQL (CTEs, aggregations, modeling)

GitHub for version control

---

## Project Structure
 ```
circle_finance_dbt/ 
│
├── data/
│ └── revenue.csv # Raw financial seed data
│
├── models/
│ ├── staging/
│ │ ├── stg_revenue.sql # Cleaned + enriched revenue model
│ │ └── stg_revenue.yml # Basic data quality tests
│ └── marts/
│ └── fct_monthly_arr.sql # Finance model: Monthly Revenue + ARR
│
├── dbt_project.yml # Minimal dbt project config
└── README.md
```
---

## How dbt Concepts Apply in This Project

This project is structured in the style of a dbt workflow.  
dbt organizes SQL into clear layers — **raw → staging → marts** — and builds models in the correct order based on references.

Here’s how that maps to this project:

- **Raw Layer:** `data/revenue.csv`  
  Small simulated finance dataset used as the starting point.

- **Staging Layer:** `stg_revenue.sql`  
  Cleans and enriches the raw data (adds year/month).  
  Also includes simple data quality tests (`not_null`).

- **Mart Layer:** `fct_monthly_arr.sql`  
  Business logic layer where Monthly Revenue and ARR are calculated.

Even though this is a lightweight example, it reflects core dbt principles:  
**modularity, clear structure, data quality, and reproducible finance modeling.**

---

## What the Models Do

### **Raw Layer (`data/revenue.csv`)**
Small simulated revenue dataset used as the starting point.  
Represents monthly billing per customer.

### **Staging Layer (`stg_revenue.sql`)**
- Cleans raw data  
- Standardizes fields  
- Adds derived columns (month, year)  
- Prepares data for business modeling  

### **Mart Layer (`fct_monthly_arr.sql`)**
- Aggregates monthly revenue  
- Calculates **ARR = Monthly Revenue × 12**  
- Represents the core finance KPI needed for FP&A

---

## Data Quality (Tests)

The staging model includes simple tests:

- `date` → not null  
- `customer_id` → not null  

Demonstrates awareness of data quality and reproducibility.

---

## 🚀 Running the Project (dbt + DuckDB)

To demonstrate how this project behaves as a real dbt workflow, the models were fully executed using **dbt-duckdb**.  
This shows how the pipeline runs end-to-end: loading seed data → building models → querying finance KPIs.

### **1. Load the seed data**
```bash
dbt seed
````

This loads revenue.csv into DuckDB as a table called revenue.

### **2. Build all models**
```bash
dbt run
```

dbt automatically builds:
```bash
stg_revenue (staging view)

fct_monthly_arr (finance table with Monthly Revenue and ARR)
````

### **3. Run data tests**
```bash
dbt test
```

Ensures data quality (e.g., customer_id and date are not null).

### **4. Query results in DuckDB**
```bash
duckdb circle_finance.duckdb
select * from fct_monthly_arr;
```

This produces the final calculated ARR metrics:

![ARR Model Screenshot](images/Screenshot_01.png)



---

## 🌱 Next Extensions (optional)

Future additions could include:

- Customer profitability  
- MRR breakdowns  
- Churn & retention models  
- Cohort analysis  
- Dimensional modeling  

---

## 🤝 Note for Circle

This project is intentionally lightweight, yet designed with clarity, modularity, and long-term scalability in mind — reflecting how I naturally approach data modeling and analytics engineering.

It demonstrates:

- Structured analytical thinking
- Understanding of financial metrics (ARR, revenue)
- Clean modeling practices
- A strong bias for action and willingness to learn tools like dbt/SQLMesh
- A growth mindset, openness to feedback, and ability to iterate quickly

I am excited about the possibility of learning from Circle’s team, contributing to the next chapters of Circle’s financial data stack, and applying my curiosity and data skills to support Circle’s mission.

Thank you for reviewing and I am looking forward to hearing from you!

---