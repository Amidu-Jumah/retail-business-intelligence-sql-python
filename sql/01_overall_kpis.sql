USE RetailBusinessIntelligence;
GO

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'SuperstoreSales'
ORDER BY ORDINAL_POSITION;

USE RetailBusinessIntelligence;
GO

SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    COUNT(DISTINCT Product_ID) AS Total_Products,
    SUM(Sales) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Average_Sales_Per_Line,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value
FROM dbo.SuperstoreSales;