SELECT 
    DATE_TRUNC('month', Order_Date)::date AS Year_Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Freight)::numeric, 0) AS Total_Freight
FROM Orders
WHERE Order_Date BETWEEN '1997-01-01' AND '1998-12-31'
GROUP BY DATE_TRUNC('month', Order_Date)
HAVING COUNT(DISTINCT Order_ID) > 35
ORDER BY Year_Month;