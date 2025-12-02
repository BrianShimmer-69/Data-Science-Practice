WITH FirstOrderPrice AS (
    SELECT DISTINCT ON (od.product_id)
        od.product_id,
        od.unit_price AS InitialUnitPrice
    FROM Order_Details od
    JOIN Orders o ON od.order_id = o.order_id
    ORDER BY od.product_id, o.order_date ASC
)
SELECT 
    p.Product_Name,
    ROUND(p.Unit_Price::numeric, 2) AS CurrentUnitPrice,
    ROUND(f.InitialUnitPrice::numeric, 2) AS InitialUnitPrice,
    ROUND(((p.Unit_Price - f.InitialUnitPrice) / f.InitialUnitPrice * 100))::int AS PercentageIncrease
FROM Products p
JOIN FirstOrderPrice f ON p.Product_ID = f.product_id
WHERE ((p.Unit_Price - f.InitialUnitPrice) / f.InitialUnitPrice * 100) < 20
   OR ((p.Unit_Price - f.InitialUnitPrice) / f.InitialUnitPrice * 100) > 30
ORDER BY PercentageIncrease ASC;
