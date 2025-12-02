SELECT 
    CASE 
        WHEN s.country IN ('USA', 'Brazil', 'Canada') THEN 'America'
        WHEN s.country IN ('UK', 'Spain', 'Sweden', 'Germany', 'Italy', 'Norway', 
                           'France', 'Denmark', 'Netherlands', 'Finland') THEN 'Europe'
        WHEN s.country IN ('Japan', 'Australia', 'Singapore') THEN 'Asia-Pacific'
    END AS supplier_region,
    c.category_name,
    SUM(p.unit_in_stock) AS total_units_in_stock,
    SUM(p.unit_on_order) AS total_units_on_order,
    SUM(p.reorder_level) AS total_reorder_level
FROM products p
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY supplier_region, c.category_name
ORDER BY c.category_name, supplier_region, total_reorder_level;