SELECT 
    c.category_name,
    CASE
        WHEN p.unit_price < 20 THEN 'Below $20'
        WHEN p.unit_price BETWEEN 20 AND 50 THEN '$20 - $50'
        ELSE 'Over $50'
    END AS price_range,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount)))::int AS total_amount,
    COUNT(DISTINCT od.order_id) AS volume_of_orders
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_details od ON p.product_id = od.product_id
GROUP BY c.category_name, price_range
ORDER BY c.category_name asc, price_range asc;