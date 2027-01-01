# Cycle 3 – Microsoft Fabric Data Engineering

## Project Overview

This project was developed as part of the Celebal Technologies CLE Program – Cycle 3 (Weeks 5–6).

The objective was to build a data engineering solution using Microsoft Fabric and implement the Medallion Architecture (Bronze, Silver, and Gold) using a retail transaction dataset.

The project demonstrates data ingestion, data cleaning, transformation, dimensional modelling, and warehouse development.

## Technology Stack

- Microsoft Fabric
- Fabric Lakehouse
- Fabric Data Warehouse
- Data Factory
- Dataflow Gen2
- PySpark
- T-SQL
- Delta Tables
- Power BI
- Git and GitHub

## Dataset

**Online Retail Dataset**

The dataset contains retail transaction records with fields such as:

- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

## Medallion Architecture

The project follows the Bronze → Silver → Gold architecture.

### 1. Bronze Layer – Raw Data Ingestion

- Ingested the original retail CSV dataset into Microsoft Fabric Lakehouse.
- Used a Data Factory Copy Job for data ingestion.
- Stored the raw dataset in the Bronze layer.

### 2. Silver Layer – Data Cleaning and Transformation

- Used PySpark notebooks for data cleaning and transformation.
- Handled missing and invalid values.
- Standardized the dataset for further analytics.
- Created the cleaned Silver dataset.

### 3. Gold Layer – Data Warehouse

Created a dimensional model using T-SQL in Fabric Warehouse.

Gold tables include:

- FactSales
- DimCustomer
- DimProduct
- DimCountry
- DimDate

The Gold layer is designed to support business reporting and analytical queries.

## Project Structure

```text
Celebal-Cycle3-Microsoft-Fabric/
│
├── 01_Bronze/
│   └── bronze_ingestion.md
│
├── 02_Silver/
│   ├── PySpark_Notebook.ipynb
│   └── silver_transformation.md
│
├── 03_Gold/
│   ├── create_tables.sql
│   └── validation.sql
│
├── 04_Dataflow_Gen2/
│   └── dataflow_documentation.md
│
├── 05_pipeline/
│   └── pipeline_documentation.md
│
├── Architecture.png
└── README.md
```

## Pipeline Execution Status

- The Data Factory Copy Job executed successfully.
- The Bronze ingestion step was completed.
- During the end-to-end pipeline execution, the PySpark notebook encountered a Microsoft Fabric trial capacity limitation (HTTP 430 – TooManyRequestsForCapacity).
- Therefore, the complete automated Bronze-to-Silver pipeline execution, scheduling, and failure alert configuration remain pending.

The individual development and transformation work was performed and documented separately.

## Key Learnings

- Understanding Microsoft Fabric workloads.
- Working with OneLake and Lakehouse.
- Implementing Medallion Architecture.
- Ingesting data using Data Factory.
- Cleaning and transforming data using PySpark.
- Creating fact and dimension tables using T-SQL.
- Understanding Delta tables and data warehouse modelling.

## Conclusion

This project provided practical experience in Microsoft Fabric data engineering and helped develop an understanding of building analytical data solutions using the Medallion Architecture.
