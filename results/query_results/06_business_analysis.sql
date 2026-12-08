-- Бизнес-аналитика
-- ЕСКЕРТУ: мына бағандар болжаммен алынды, өз схемаңызбен тексеріңіз:
-- orders.employee_id, order_items(order_id, product_id, quantity, unit_price),
-- purchase_order_items(product_id, unit_price)

-- 6.1: Филиалдар бойынша P&L (түсім, шығыс, пайда). Өзіндік құн мұнда есепке алынбаған
WITH revenue AS (
    SELECT branch_id, SUM(total_amount) AS revenue
    FROM orders
    WHERE status <> 'Cancelled'
    GROUP BY branch_id
),
costs AS (
    SELECT branch_id, SUM(amount) AS expenses
    FROM expenses
    GROUP BY branch_id
)
SELECT b.branch_name,
       COALESCE(r.revenue, 0) AS revenue,
       COALESCE(c.expenses, 0) AS expenses,
       COALESCE(r.revenue, 0) - COALESCE(c.expenses, 0) AS profit
FROM branches b
LEFT JOIN revenue r ON r.branch_id = b.branch_id
LEFT JOIN costs c ON c.branch_id = b.branch_id
ORDER BY profit DESC;

-- 6.2: Өңірлік орташа чек
SELECT ci.city_name,
       COUNT(*) AS orders_count,
       ROUND(AVG(o.total_amount), 2) AS avg_check
FROM orders o
JOIN branches b ON b.branch_id = o.branch_id
JOIN cities ci ON ci.city_id = b.city_id
WHERE o.status <> 'Cancelled'
GROUP BY ci.city_id, ci.city_name
ORDER BY avg_check DESC;

-- 6.3: Топ-сатушылар
SELECT e.first_name, e.last_name,
       SUM(o.total_amount) AS sales,
       RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS place
FROM orders o
JOIN employees e ON e.employee_id = o.employee_id
WHERE o.status <> 'Cancelled'
GROUP BY e.employee_id, e.first_name, e.last_name
ORDER BY place
LIMIT 5;

-- 6.4: Жалпы рентабельділік (өзіндік құн = орташа сатып алу бағасы)
WITH cost AS (
    SELECT product_id, AVG(unit_price) AS unit_cost
    FROM purchase_order_items
    GROUP BY product_id
)
SELECT o.branch_id,
       SUM(oi.quantity * oi.unit_price) AS revenue,
       SUM(oi.quantity * (oi.unit_price - c.unit_cost)) AS gross_profit,
       ROUND(100.0 * SUM(oi.quantity * (oi.unit_price - c.unit_cost))
             / NULLIF(SUM(oi.quantity * oi.unit_price), 0), 2) AS margin_percent
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN cost c ON c.product_id = oi.product_id
WHERE o.status <> 'Cancelled'
GROUP BY o.branch_id
ORDER BY margin_percent DESC;
