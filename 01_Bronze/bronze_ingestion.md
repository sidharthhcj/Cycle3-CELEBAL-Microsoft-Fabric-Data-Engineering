# Bronze Layer – Data Ingestion

## 1. Objective
The objective of the Bronze layer is to ingest raw retail sales data into Microsoft Fabric Lakehouse using a Data Factory Copy Job.

## 2. Source Dataset
- **Dataset:** Online Retail Dataset
- **File:** `Online_Retail_Data.csv`
- **Source Records:** 541,909
- **Columns:** 8

## 3. Tools Used
- Microsoft Fabric
- Fabric Lakehouse
- Data Factory Copy Job
- OneLake

## 4. Destination
- **Workspace:** `CLE_Cycle3_DataEngineering`
- **Lakehouse:** `RetailSales_Lakehouse`
- **Folder:** `Files/Pipeline_Bronze/`
- **File:** `Online_Retail_Data.csv`

## 5. Ingestion Process
1. Created a Lakehouse in Microsoft Fabric.
2. Uploaded the raw CSV dataset.
3. Created a Data Factory Copy Job.
4. Configured the Lakehouse file as the source.
5. Configured `Pipeline_Bronze` as the destination folder.
6. Executed the Copy Job successfully.

## 6. Execution Result
- **Status:** Succeeded
- **Files Read:** 1
- **Files Written:** 1

The raw retail dataset was successfully copied into the Bronze folder.

## 7. Next Step
The Bronze data is used as input for the Silver layer, where PySpark transformations are performed.