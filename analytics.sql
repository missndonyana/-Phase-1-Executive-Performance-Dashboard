-- analytics.sql

-- 1. Query that returns: region, actual revenue, target amount, % of target
SELECT 
    s.region,
    SUM(o.total_price) AS actual_revenue,
    t.target_amount,
    CASE 
        WHEN t.target_amount = 0 THEN 0 
        ELSE ROUND((SUM(o.total_price) / t.target_amount) * 100, 2) 
    END AS percentage_of_target
FROM Suppliers s
JOIN Orders o ON s.supplier_id = o.supplier_id
JOIN Sales_Targets t ON s.region = t.region
WHERE t.quarter = 'Q4-25'
GROUP BY s.region, t.target_amount;

-- 2. Query that ranks top 3 suppliers per region by revenue
WITH RankedSuppliers AS (
    SELECT 
        s.region, 
        s.farm_name, 
        SUM(o.total_price) AS total_revenue,
        RANK() OVER (
            PARTITION BY s.region 
            ORDER BY SUM(o.total_price) DESC
        ) AS regional_rank
    FROM Suppliers s
    JOIN Orders o ON s.supplier_id = o.supplier_id
    GROUP BY s.supplier_id, s.region, s.farm_name
)
SELECT region, farm_name, total_revenue, regional_rank
FROM RankedSuppliers
WHERE regional_rank <= 3
ORDER BY region, regional_rank;
