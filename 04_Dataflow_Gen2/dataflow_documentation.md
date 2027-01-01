# Dataflow Gen2 – Data Transformation

## 1. Objective
To clean and transform retail sales data using Microsoft Fabric Dataflow Gen2 with a low-code approach.

## 2. Source
- **Source File:** Online_Retail_Data.csv
- **Lakehouse:** RetailSales_Lakehouse
- **Original Records:** 541,909

## 3. Tools Used
- Microsoft Fabric
- Dataflow Gen2
- Power Query
- Lakehouse

## 4. Transformations Performed
1. Imported the retail CSV dataset.
2. Promoted the first row as column headers.
3. Checked and configured column data types.
4. Removed duplicate records.
5. Applied Trim and Clean operations to text columns.
6. Preserved null CustomerID values.

## 5. Destination
- **Lakehouse:** RetailSales_Lakehouse
- **Schema:** dbo
- **Output Table:** OnlineRetail_Dataflow_Output

## 6. Execution Result
- **Status:** Succeeded
- **Output Records:** 536,641

## 7. Result
The transformed data was successfully loaded into the Lakehouse and is available for further analytics.