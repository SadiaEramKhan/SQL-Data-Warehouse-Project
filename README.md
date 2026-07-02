# SQL Data Warehouse Project

## Project Overview

This project demonstrates the complete process of building a SQL Data Warehouse using SQL Server.

The project includes:

- Database creation
- Data loading using BULK INSERT
- Data exploration
- Customer analysis
- Product analysis
- Business reporting

The objective is to transform raw CSV files into structured analytical tables and generate useful business insights using SQL.

---

## Technologies Used

- SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)

---

## Project Structure

DataWarehouse-Project

├── README.md

├── 01_Database_Setup
    ├── 00_init_database.sql

├── 02_Analysis
    ├── 01_database_exploration.sql
    ├── 02_dimensions_explorations.sql
    ├── 03_date_range_exploration.sql
    ├── 04_measures_explorations.sql
    ├── 05_magnitude_analysis.sql
    ├── 06_ranking_analysis.sql
    ├── 07_change_over_time.sql
    ├── 08_cumulative_analysis.sql
    ├── 09_performance_analysis.sql
    ├── 10_part_to_whole_analysis.sql
    ├── 11_data_segmentation.sql
    ├── 12_report_customers.sql
    └── 13_report_products.sql

├── 03_Dataset
    ├── dim_customers.csv
    ├── dim_products.csv
    └── fact_sales.csv

└── 04_Screenshots

---

## Database Design

The project contains three main tables:

- dim_customers
- dim_products
- fact_sales

These tables are used to perform sales analysis and reporting.

---

## Features

✔ Database Creation

✔ Data Import using BULK INSERT

✔ Data Exploration

✔ Ranking Analysis

✔ Time Series Analysis

✔ Customer Segmentation

✔ Product Performance Analysis

✔ Customer Report

✔ Product Report

---

## Sample Analysis

Some analyses included in this project:

- Top Selling Products
- Best Customers
- Sales Trend Over Time
- Revenue Analysis
- Product Category Performance
- Customer Segmentation
- Running Total Analysis
- Part-to-Whole Analysis

---

## Screenshots

### Database

![Database](04_Screenshots/Database.png)

---

### Customer Report

![Customer Report](04_Screenshots/Customer_Report.png)

---

### Product Report

![Product Report](04_Screenshots/Product_Report.png)

---

## How to Run

1. Clone this repository.

2. Open SQL Server Management Studio.

3. Run the scripts inside:

- 01_Database_Setup

4. Ensure the CSV file paths inside BULK INSERT statements match your local folder location.

5. Execute the scripts inside:

- 02_Analysis

---

## Author

**Sadia Eram Khan**

SQL Developer | Data Analyst

Skills:
- SQL
- T-SQL
- Database Design
- Data Analysis