WITH category_stats AS (
    SELECT 
        c.category_id,
        c.category_name,
        ROUND(AVG(p.unit_price)::numeric, 2) AS avg_price,
        ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY p.unit_price)::numeric, 2) AS median_price
    FROM products p
    JOIN categories c ON p.category_id = c.category_id
    WHERE p.discontinued = 0
    GROUP BY c.category_id, c.category_name
)
SELECT 
    cs.category_name,
    p.product_name,
    ROUND(p.unit_price::numeric, 2) AS unit_price,
    cs.avg_price AS category_avg_price,
    cs.median_price AS category_median_price,
    CASE 
        WHEN p.unit_price < cs.avg_price THEN 'Below Average'
        WHEN p.unit_price = cs.avg_price THEN 'Equal Average'
        ELSE 'Over Average'
    END AS position_vs_average,
    CASE 
        WHEN p.unit_price < cs.median_price THEN 'Below Median'
        WHEN p.unit_price = cs.median_price THEN 'Equal Median'
        ELSE 'Over Median'
    END AS position_vs_median
FROM products p
JOIN category_stats cs ON p.category_id = cs.category_id
WHERE p.discontinued = 0
ORDER BY cs.category_name, p.product_name;