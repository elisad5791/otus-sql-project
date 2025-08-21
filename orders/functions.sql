-- Заказы в статусе ожидания для склада
CREATE OR REPLACE FUNCTION get_warehouse_waiting_orders(f_warehouse_id INT)
RETURNS TABLE(warehouse_id INT, warehouse_name VARCHAR, order_id INT, priority VARCHAR, order_date DATE, 
    customer_id INT, customer_name VARCHAR, total_weight NUMERIC, total_volume NUMERIC, total_price BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    WITH cte AS (
        SELECT 
            o.order_id,
            SUM(oi.quantity * oi.unit_price) AS total_price
        FROM orders o
        LEFT JOIN order_items oi ON oi.order_id = o.order_id
        WHERE o.status = 'waiting' AND o.warehouse_id = f_warehouse_id
        GROUP BY o.order_id
    )
    SELECT 
        o.warehouse_id AS warehouse_id,
        w.name AS warehouse_name,
        o.order_id AS order_id,
        o.priority AS priority,
        o.order_date AS order_date,
        o.customer_id AS customer_id, 
        c.name AS customer_name,
        o.total_weight AS total_weight,
        o.total_volume AS total_volume,
        cte.total_price AS total_price
    FROM orders o
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    LEFT JOIN warehouses w ON w.warehouse_id = o.warehouse_id
    LEFT JOIN cte ON cte.order_id = o.order_id
    WHERE o.status = 'waiting' AND w.warehouse_id = f_warehouse_id
    ORDER BY o.priority, o.order_date;
END;
$$;

-- состав для конкретного заказа
CREATE OR REPLACE FUNCTION get_order_items(f_order_id INT)
RETURNS TABLE(order_id INT, product_id INT, product_name VARCHAR, category_name VARCHAR, 
    quantity SMALLINT, unit_price INT, item_price INT, order_total_price BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        oi.order_id AS order_id,
        oi.product_id AS product_id,
        p.name AS product_name,
        c.name AS category_name,
        oi.quantity AS quantity,
        oi.unit_price AS unit_price,
        oi.quantity * oi.unit_price AS item_price,
        SUM (oi.quantity * oi.unit_price) OVER () AS order_total_price
    FROM order_items oi
    LEFT JOIN products p ON p.product_id = oi.product_id
    LEFT JOIN categories c ON c.category_id = p.category_id
    WHERE oi.order_id = f_order_id
    ORDER BY oi.product_id;
END;
$$;

-- все заказы за период времени
CREATE OR REPLACE FUNCTION get_orders_for_period(f_date_from DATE, f_date_to DATE)
RETURNS TABLE(order_date DATE, warehouse_id INT, warehouse_name VARCHAR, order_id INT, priority VARCHAR,
    customer_id INT, customer_name VARCHAR, total_weight NUMERIC, total_volume NUMERIC, total_price BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    WITH cte AS (
        SELECT 
            o.order_id,
            SUM(oi.quantity * oi.unit_price) AS total_price
        FROM orders o
        LEFT JOIN order_items oi ON oi.order_id = o.order_id
        WHERE o.order_date >= f_date_from AND o.order_date <= f_date_to
        GROUP BY o.order_id
    )
    SELECT 
        o.order_date AS order_date,
        o.warehouse_id AS warehouse_id,
        w.name AS warehouse_name,
        o.order_id AS order_id,
        o.priority AS priority,
        o.customer_id AS customer_id, 
        c.name AS customer_name,
        o.total_weight AS total_weight,
        o.total_volume AS total_volume,
        cte.total_price AS total_price
    FROM orders o
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    LEFT JOIN warehouses w ON w.warehouse_id = o.warehouse_id
    LEFT JOIN cte ON cte.order_id = o.order_id
    WHERE o.order_date >= f_date_from AND o.order_date <= f_date_to
    ORDER BY o.order_date, o.warehouse_id;
END;
$$;
