USE RetailBusinessIntelligence;
GO

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value,
    ROUND(
        SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (),
        2
    ) AS Sales_Share_Percent
FROM dbo.SuperstoreSales
GROUP BY Region
ORDER BY Total_Sales DESC;