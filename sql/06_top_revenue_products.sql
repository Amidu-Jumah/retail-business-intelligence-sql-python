USE RetailBusinessIntelligence;
GO

SELECT TOP 10
    Product_Name,
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM dbo.SuperstoreSales
GROUP BY
    Product_Name,
    Category,
    Sub_Category
ORDER BY Total_Sales DESC;