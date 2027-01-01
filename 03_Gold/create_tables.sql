SELECT TOP 10 *
FROM dbo.onlineretail_silver_clean;

--fact table
CREATE TABLE dbo.FactSales
AS
SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CAST(Quantity * UnitPrice AS DECIMAL(18,2)) AS Revenue,
    CustomerID,
    Country
FROM dbo.onlineretail_silver_clean;

--verify
SELECT COUNT(*) AS TotalRecords
FROM dbo.FactSales;

--dimention product
CREATE TABLE dbo.DimProduct
AS
SELECT DISTINCT
    StockCode,
    Description
FROM dbo.onlineretail_silver_clean
WHERE StockCode IS NOT NULL;

--dimention custimer
CREATE TABLE dbo.DimCustomer
AS
SELECT DISTINCT
    CustomerID
FROM dbo.onlineretail_silver_clean
WHERE CustomerID IS NOT NULL;

--dimention country
CREATE TABLE dbo.DimCountry
AS
SELECT DISTINCT
    Country
FROM dbo.onlineretail_silver_clean
WHERE Country IS NOT NULL;


-- Create Date Dimension
CREATE TABLE dbo.DimDate
AS
SELECT
    CONVERT(INT, CONVERT(CHAR(8), d.FullDate, 112)) AS DateKey,
    d.FullDate,
    YEAR(d.FullDate) AS Year,
    MONTH(d.FullDate) AS MonthNumber,
    CAST(DATENAME(MONTH, d.FullDate) AS VARCHAR(20)) AS MonthName,
    DATEPART(QUARTER, d.FullDate) AS Quarter
FROM
(
    SELECT
        DATEADD(DAY, n.rn - 1, r.MinDate) AS FullDate
    FROM
    (
        SELECT
            CAST(MIN(InvoiceDate) AS DATE) AS MinDate,
            CAST(MAX(InvoiceDate) AS DATE) AS MaxDate
        FROM dbo.FactSales
    ) r
    CROSS JOIN
    (
        SELECT
            ROW_NUMBER() OVER (ORDER BY InvoiceNo, StockCode) AS rn
        FROM dbo.FactSales
    ) n
) d
WHERE d.FullDate <= (
    SELECT CAST(MAX(InvoiceDate) AS DATE)
    FROM dbo.FactSales
);


--verify 
SELECT TOP 10 *
FROM dbo.DimDate
ORDER BY FullDate;


SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CAST(InvoiceDate AS DATE)) AS UniqueSalesDates
FROM dbo.FactSales;

SELECT TOP 10
    InvoiceDate,
    CAST(InvoiceDate AS DATE) AS SalesDate
FROM dbo.FactSales;
--ad date  column
-- SELECT
--     COUNT(*) AS MatchedSalesRecords
-- FROM dbo.FactSales f
-- INNER JOIN dbo.DimDate d
--     ON CAST(f.InvoiceDate AS DATE) = d.FullDate;

SELECT 'FactSales' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.FactSales

UNION ALL

SELECT 'DimProduct', COUNT(*)
FROM dbo.DimProduct

UNION ALL

SELECT 'DimCustomer', COUNT(*)
FROM dbo.DimCustomer

UNION ALL

SELECT 'DimCountry', COUNT(*)
FROM dbo.DimCountry

UNION ALL

SELECT 'DimDate', COUNT(*)
FROM dbo.DimDate;




