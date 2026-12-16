USE RetailBusinessIntelligence;
GO

SELECT TOP 10
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(DISTINCT Product_ID) AS Unique_Products,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (),
        2
    ) AS Sales_Share_Percent
FROM dbo.SuperstoreSales
GROUP BY
    Category,
    Sub_Category
ORDER BY Total_Sales DESC;