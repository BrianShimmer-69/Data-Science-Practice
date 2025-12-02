SELECT 
    e.first_name || ' ' || e.last_name AS employee_full_name,
    e.title AS job_title,
    ROUND(SUM(od.unit_price * od.quantity)::numeric, 2) AS total_sales_amount,
    COUNT(DISTINCT o.order_id) AS total_unique_orders,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG((od.unit_price * od.quantity)::numeric), 2) AS avg_product_amount,
    ROUND((SUM(od.unit_price * od.quantity)::numeric / NULLIF(COUNT(DISTINCT o.order_id),0)), 2) AS avg_order_amount, 
    ROUND(SUM((od.unit_price * od.quantity * od.discount)::numeric), 2) AS total_discount_amount, 
    ROUND(SUM((od.unit_price * od.quantity * (1 - od.discount))::numeric), 2) AS total_sales_incl_discount, 
    ROUND(
        (SUM((od.unit_price * od.quantity * od.discount)::numeric) 
        / NULLIF(SUM((od.unit_price * od.quantity)::numeric),0)) * 100
    , 2) AS total_discount_percentage
FROM employees e
JOIN orders o ON e.employee_id = o.employee_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY e.employee_id, e.first_name, e.last_name, e.title
ORDER BY total_sales_incl_discount DESC;