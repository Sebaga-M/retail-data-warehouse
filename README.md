# retail-data-warehouse
A complete retail data warehouse built in SQL Server for Game Stores Botswana, covering OLTP design, ETL pipeline, star schema and analytical queries
# Game Stores Botswana — Retail Data Warehouse

## Project Overview
This project involves the design and implementation of a complete Data Warehouse solution for Game Stores Botswana, a retail chain operating across multiple cities in Botswana. The goal was to move data from a transactional system into a structured data warehouse that supports business intelligence and analytical reporting.

## Tools Used
- Microsoft SQL Server Management Studio (SSMS)
- SQL Server
- Visual Paradigm (Star Schema Design)

## Project Architecture
The project follows a classic ETL pipeline architecture across three databases:

- **Retail_OLTP** — The operational database simulating day to day retail transactions
- **Retail_Staging** — A temporary landing zone where raw data is extracted and cleaned
- **Retail_DW** — The final data warehouse built on a star schema for analytical reporting

## What Was Built

### OLTP Database
Designed and populated a transactional database with four tables:
- Customers
- Products
- Stores
- Sales

### Staging Area
Created a staging database that mirrors the OLTP structure without constraints. Raw data was extracted from OLTP into staging where the following transformations were applied:
- Fixed NULL email addresses
- Fixed NULL phone numbers
- Standardized product category casing
- Fixed NULL product prices
- Removed duplicate sales records

### Data Warehouse
Designed a star schema with the following tables:
- FactSales (fact table)
- DimCustomer
- DimProduct
- DimStore
- DimDate

### Analytical Queries
Written five business specific SQL queries to answer real retail management questions such as:
- Which Game store branch generated the highest Electronics revenue?
- Which region performs best in terms of total sales?
- Which products are running low on stock?
- Which months in 2025 had the highest sales?
- Which Gaborone customers spent the most and what did they buy?

## Key Concepts Demonstrated
- ETL pipeline design and implementation
- Star schema dimensional modelling
- Data cleaning and transformation
- Surrogate key usage in data warehousing
- Analytical SQL queries using JOINs, GROUP BY, COUNT, SUM and AVG

## Author
Sebaga — BSc Business Intelligence and Data Analytics Student  
Botswana Accountancy College
