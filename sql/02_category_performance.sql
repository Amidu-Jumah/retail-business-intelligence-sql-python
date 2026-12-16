USE RetailBusinessIntelligence;
GO

WITH CategorySales AS (
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        COUNT(DISTINCT Order_ID) AS Total_Orders
    FROM dbo.SuperstoreSales
    GROUP BY Category
)
SELECT
    Category,
    ROUND(Total_Sales, 2) AS Total_Sales,
    Total_Orders,
    ROUND(
        Total_Sales * 100.0 / SUM(Total_Sales) OVER (),
        2
    ) AS Sales_Share_Percent
FROM CategorySales
ORDER BY Total_Sales DESC;