# Silver Layer – Data Transformation

## 1. Objective
The objective of the Silver layer is to clean, standardize, and prepare raw retail data for further analysis.

## 2. Source
- **Lakehouse:** `RetailSales_Lakehouse`
- **Source File:** `Files/Pipeline_Bronze/Online_Retail_Data.csv`
- **Original Records:** 541,909

## 3. Tools Used
- Microsoft Fabric
- PySpark
- Fabric Notebook
- Delta Lake

## 4. Transformations Performed
1. Read the Bronze CSV file using PySpark.
2. Checked missing values and data quality.
3. Identified duplicate records.
4. Removed exact duplicate rows using `dropDuplicates()`.
5. Trimmed text columns to remove unwanted spaces.
6. Preserved null CustomerID and Description values for business requirements.
7. Saved the cleaned data as Delta tables.

## 5. Data Quality Findings
- Missing Description: 1,454
- Missing CustomerID: 135,080
- Negative Quantity: 10,624
- Zero UnitPrice: 2,515
- Exact duplicate rows removed: 5,268

## 6. Output
- **Final Silver Table:** `OnlineRetail_Silver_Clean`
- **Final Records:** 536,641
- **Format:** Delta Table

## 7. Result
The Silver layer contains cleaned and standardized retail data, ready for Gold layer processing.