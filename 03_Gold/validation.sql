SELECT
    'FactSales' AS TableName,
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS NullInvoiceNo,
    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS NullStockCode,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS NullQuantity,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS NullUnitPrice,
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS NullRevenue,
    SUM(Revenue) AS TotalRevenue
FROM dbo.FactSales

UNION ALL

SELECT 'DimProduct', COUNT(*), NULL, NULL, NULL, NULL, NULL, NULL
FROM dbo.DimProduct

UNION ALL

SELECT 'DimCustomer', COUNT(*), NULL, NULL, NULL, NULL, NULL, NULL
FROM dbo.DimCustomer

UNION ALL

SELECT 'DimCountry', COUNT(*), NULL, NULL, NULL, NULL, NULL, NULL
FROM dbo.DimCountry

UNION ALL

SELECT 'DimDate', COUNT(*), NULL, NULL, NULL, NULL, NULL, NULL
FROM dbo.DimDate;





------------------\
SELECT
    'FactSales Duplicate Rows' AS CheckName,
    COUNT(*) AS IssueCount
FROM (
    SELECT InvoiceNo, StockCode, InvoiceDate, COUNT(*) AS Cnt
    FROM dbo.FactSales
    GROUP BY InvoiceNo, StockCode, InvoiceDate
    HAVING COUNT(*) > 1
) d

UNION ALL

SELECT
    'FactSales Missing Product' ,
    COUNT(*)
FROM dbo.FactSales f
LEFT JOIN dbo.DimProduct p
    ON f.StockCode = p.StockCode
WHERE p.StockCode IS NULL

UNION ALL

SELECT
    'FactSales Missing Customer',
    COUNT(*)
FROM dbo.FactSales f
LEFT JOIN dbo.DimCustomer c
    ON f.CustomerID = c.CustomerID
WHERE f.CustomerID IS NOT NULL
AND c.CustomerID IS NULL

UNION ALL

SELECT
    'FactSales Missing Country',
    COUNT(*)
FROM dbo.FactSales f
LEFT JOIN dbo.DimCountry c
    ON f.Country = c.Country
WHERE c.Country IS NULL

UNION ALL

SELECT
    'FactSales Missing Date',
    COUNT(*)
FROM dbo.FactSales f
LEFT JOIN dbo.DimDate d
    ON CAST(f.InvoiceDate AS DATE) = d.FullDate
WHERE d.FullDate IS NULL;

---------------
SELECT TOP 20
    InvoiceNo,
    StockCode,
    InvoiceDate,
    COUNT(*) AS Occurrences,
    SUM(Quantity) AS TotalQuantity,
    SUM(Revenue) AS TotalRevenue
FROM dbo.FactSales
GROUP BY InvoiceNo, StockCode, InvoiceDate
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;



SELECT
    'Silver' AS LayerName,
    COUNT(*) AS TotalRecords,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM dbo.onlineretail_silver_clean

UNION ALL

SELECT
    'Gold FactSales',
    COUNT(*),
    SUM(Revenue)
FROM dbo.FactSales;