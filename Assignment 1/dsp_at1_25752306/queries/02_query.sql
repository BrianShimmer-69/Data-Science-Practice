SELECT 
    Ship_Country,
    ROUND(AVG(Shipped_Date - Order_Date), 2) AS AvgShippingDays,
    COUNT(DISTINCT Order_ID) AS TotalOrders
FROM Orders
WHERE EXTRACT(YEAR FROM Order_Date) = 1998
GROUP BY Ship_Country
HAVING 
    AVG(Shipped_Date - Order_Date) >= 5
    AND COUNT(DISTINCT Order_ID) > 10
ORDER BY Ship_Country ASC;

