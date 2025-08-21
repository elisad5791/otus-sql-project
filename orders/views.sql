-- Заказы в статусе ожидания
CREATE OR REPLACE VIEW waiting_orders AS
WITH cte AS (
    SELECT 
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS total_price
    FROM orders o
    LEFT JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status = 'waiting'
    GROUP BY o.order_id
)
SELECT 
    o.order_id,
    o.priority,
    o.order_date,
    o.customer_id,
    c.name AS customer_name,
    o.warehouse_id,
    w.name AS warehouse_name,
    o.total_weight,
    o.total_volume,
    cte.total_price
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN warehouses w ON w.warehouse_id = o.warehouse_id
LEFT JOIN cte ON cte.order_id = o.order_id
WHERE o.status = 'waiting'
ORDER BY o.priority, o.order_date, o.warehouse_id;

-- Заказы с высоким приоритетом в статусе ожидания
CREATE OR REPLACE VIEW waiting_high_priority_orders AS
WITH cte AS (
    SELECT 
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS total_price
    FROM orders o
    LEFT JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status = 'waiting' AND o.priority = 'high'
    GROUP BY o.order_id
)
SELECT 
    o.order_id,
    o.order_date,
    o.customer_id,
    c.name AS customer_name,
    o.warehouse_id,
    w.name AS warehouse_name,
    o.total_weight,
    o.total_volume,
    cte.total_price
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN warehouses w ON w.warehouse_id = o.warehouse_id
LEFT JOIN cte ON cte.order_id = o.order_id
WHERE o.status = 'waiting' AND o.priority = 'high'
ORDER BY o.order_date, o.warehouse_id;