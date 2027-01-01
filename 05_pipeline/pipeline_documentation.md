# Data Factory Pipeline – Bronze to Silver

## 1. Objective
To automate raw retail data ingestion and Silver layer transformation using Microsoft Fabric Data Factory Pipeline.

## 2. Pipeline Details
- **Pipeline Name:** RetailSales_Ingestion_Pipeline
- **Workspace:** CLE_Cycle3_DataEngineering
- **Lakehouse:** RetailSales_Lakehouse

## 3. Activities
### Activity 1 – Copy Job
- Source: Online_Retail_Data.csv
- Destination: Files/Pipeline_Bronze/Online_Retail_Data.csv
- Purpose: Copy raw CSV data into the Bronze layer.
- Status: Succeeded

### Activity 2 – Notebook
- Notebook: RetailSales_Bronze_To_Silver_notebook
- Purpose: Transform Bronze data into Silver using PySpark.
- Dependency: Runs after successful Copy Job.
- Status: Pending successful pipeline execution.

## 4. Execution Details
The Copy Job completed successfully and copied the source CSV file into the Bronze folder.

The Notebook activity was configured, but its execution encountered a Fabric Trial Spark capacity error (HTTP 430 – TooManyRequestsForCapacity).

## 5. Current Status
- Bronze ingestion: Successful
- Notebook integration: Configured
- End-to-end pipeline: Pending verification
- Scheduling and failure alert: Pending

## 6. Next Steps
1. Resolve the Fabric Spark capacity issue.
2. Run and verify the complete pipeline.
3. Configure pipeline scheduling.
4. Set up failure notifications.