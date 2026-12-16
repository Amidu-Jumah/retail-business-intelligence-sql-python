USE RetailBusinessIntelligence;
GO

WITH SalesWithDate AS (
    SELECT
        TRY_CONVERT(date, Order_Date, 103) AS Clean_Order_Date,
        Sales
    FROM dbo.SuperstoreSales
)
SELECT
    YEAR(Clean_Order_Date) AS Sales_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(*) AS Sales_Lines
FROM SalesWithDate
WHERE Clean_Order_Date IS NOT NULL
GROUP BY YEAR(Clean_Order_Date)
ORDER BY Sales_Year;