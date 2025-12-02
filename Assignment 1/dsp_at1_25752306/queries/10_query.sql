WITH category_sales AS (
    SELECT 
        c.category_name,
        e.employee_id,
        e.first_name || ' ' || e.last_name AS employee_full_name,
        SUM((od.unit_price * od.quantity * (1 - od.discount))::numeric) AS total_sales_incl_discount
    FROM employees e
    JOIN orders o ON e.employee_id = o.employee_id
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    JOIN categories c ON p.category_id = c.category_id
    GROUP BY c.category_name, e.employee_id, e.first_name, e.last_name
),
employee_totals AS (
    SELECT 
        employee_id,
        SUM(total_sales_incl_discount) AS emp_total_sales
    FROM category_sales
    GROUP BY employee_id
),
global_total AS (
    SELECT SUM(total_sales_incl_discount) AS grand_total_sales
    FROM category_sales
)
SELECT 
    cs.category_name,
    cs.employee_full_name,
    ROUND(cs.total_sales_incl_discount, 2) AS total_sales_incl_discount,
    ROUND(LEAST(cs.total_sales_incl_discount / et.emp_total_sales, 1)::numeric, 5) AS pct_of_employee_sales,
    ROUND(LEAST(cs.total_sales_incl_discount / gt.grand_total_sales, 1)::numeric, 5) AS pct_of_global_sales
FROM category_sales cs
JOIN employee_totals et ON cs.employee_id = et.employee_id
CROSS JOIN global_total gt
ORDER BY cs.category_name ASC, cs.total_sales_incl_discount DESC;
