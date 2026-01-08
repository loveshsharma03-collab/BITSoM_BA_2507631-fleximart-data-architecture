# FlexiMart Data Architecture Project

**Student Name:** Lovesh Sharma  
**Student ID:** BITSoM_BA_2507631  
**Email:** [loveshsharma03@gmail.com]  
**Date:** 08 January 2026  

---

## Project Overview

This project implements an end-to-end data architecture solution for the FlexiMart retail system. It covers transactional database design and ETL, NoSQL data modeling using MongoDB, and a star-schema-based data warehouse with OLAP analytics queries for business insights.

---

## Repository Structure

FlexiMart_Data_Architecture/
├── part1-database-etl/
│ ├── etl_pipeline.py
│ ├── schema_documentation.md
│ ├── business_queries.sql
│ └── data_quality_report.txt
│
├── part2-nosql/
│ ├── nosql_analysis.md
│ ├── mongodb_operations.js
│ └── products_catalog.json
│
├── part3-datawarehouse/
│ ├── star_schema_design.md
│ ├── warehouse_schema.sql
│ ├── warehouse_data.sql
│ └── analytics_queries.sql
│
└── README.md

## Technologies Used

- Python 3.x  
- pandas, mysql-connector-python  
- MySQL 8.0  
- MongoDB 6.0

## Setup Instructions

### Database Setup

# Create databases
mysql -u root -p -e "CREATE DATABASE fleximart;"
mysql -u root -p -e "CREATE DATABASE fleximart_dw;"

# Run Part 1 - ETL Pipeline
python part1-database-etl/etl_pipeline.py

# Run Part 1 - Business Queries
mysql -u root -p fleximart < part1-database-etl/business_queries.sql

# Run Part 3 - Data Warehouse
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_schema.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql

### MongoDB Setup

mongosh < part2-nosql/mongodb_operations.js

## Key Learnings

This project helped me understand how transactional databases, NoSQL databases, and data warehouses serve different business needs. I learned how to design ETL pipelines, model data using MongoDB, and implement a star schema for OLAP analysis. The project also improved my understanding of data organization and documentation practices.

## Challenges Faced

1. Managing the correct execution order of SQL scripts was initially challenging, especially between schema creation and data insertion. This was resolved by clearly separating schema and data scripts and explicitly selecting the target database.
2. Organizing multiple technologies and files into a clean repository structure required careful planning, which was addressed by following the recommended project structure and maintaining proper documentation.


