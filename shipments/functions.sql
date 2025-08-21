-- все доставки за период времени
CREATE OR REPLACE FUNCTION get_shipments_for_period(f_date_from DATE, f_date_to DATE)
RETURNS TABLE(
    shipment_id INT, 
    vehicle_id INT, 
    vehicle_model VARCHAR, 
    driver_id INT, 
    driver_name VARCHAR, 
    driver_phone VARCHAR, 
    warehouse_id INT, 
    warehouse_name VARCHAR, 
    order_count BIGINT, 
    item_count BIGINT, 
    departure_time TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        s.shipment_id AS shipment_id,
        s.vehicle_id AS vehicle_id,
        v.model AS vehicle_model,
        s.driver_id AS driver_id,
        d.name AS driver_name,
        d.phone AS driver_phone,
        w.warehouse_id AS warehouse_id,
        w.name AS warehouse_name,
        COUNT(DISTINCT o.order_id) AS order_count,
        COUNT(DISTINCT oi.item_id) AS item_count,
        TO_CHAR(s.departure_time, 'DD.MM.YYYY HH24:MI') AS departure_time
    FROM shipments s
    LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
    LEFT JOIN drivers d ON d.driver_id = s.driver_id
    LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
    LEFT JOIN orders o ON o.shipment_id = s.shipment_id
    LEFT JOIN order_items oi ON oi.order_id = o.order_id 
    WHERE s.departure_time >= f_date_from AND s.departure_time <= f_date_to + 1
    GROUP BY s.shipment_id, s.vehicle_id, v.model, s.driver_id, d.name, d.phone, w.warehouse_id, w.name, s.departure_time
    ORDER BY s.departure_time;
END;
$$;

-- маршрут конкретной доставки
CREATE OR REPLACE FUNCTION get_shipment_route(f_shipment_id INT)
RETURNS TABLE(
    point_number SMALLINT, 
    point_id INT, 
    shipment_id INT, 
    order_id INT, 
    customer_id INT, 
    customer_name VARCHAR, 
    address_id INT, 
    city VARCHAR, 
    street TEXT, 
    house TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        rp.point_number AS point_number,
        rp.point_id AS point_id,
        rp.shipment_id AS shipment_id,
        rp.order_id AS order_id,
        c.customer_id AS customer_id,
        c.name AS customer_name,
        a.address_id AS address_id,
        a.city AS city,
        a.address_text->>'street' AS street,
        a.address_text->>'house' AS house
    FROM route_points rp
    LEFT JOIN orders o ON o.order_id = rp.order_id
    LEFT JOIN customers c ON c.customer_id = o.customer_id 
    LEFT JOIN addresses a ON a.address_id = c.address_id 
    WHERE rp.shipment_id = f_shipment_id
    ORDER BY rp.point_number;
END;
$$;

-- трекинг конкретной доставки
CREATE OR REPLACE FUNCTION get_shipment_tracking(f_shipment_id INT)
RETURNS TABLE(
    tracking_id INT, 
    shipment_id INT, 
    point_time TIMESTAMP, 
    point_coords POINT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        t.tracking_id AS tracking_id,
        t.shipment_id AS shipment_id,
        t.point_time AS point_time,
        t.point_coords AS point_coords
    FROM trackings t
    WHERE t.shipment_id = f_shipment_id
    ORDER BY t.point_time;
END;
$$;

-- состав конкретной доставки
CREATE OR REPLACE FUNCTION get_shipment_orders(f_shipment_id INT)
RETURNS TABLE(
    order_id INT,
    order_date DATE,
    total_weight NUMERIC,
    total_volume NUMERIC,
    priority VARCHAR,
    status VARCHAR,
    product_count BIGINT,
    products JSONB
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        o.order_id AS order_id,
        o.order_date AS order_date,
        o.total_weight AS total_weight,
        o.total_volume AS total_volume,
        o.priority AS priority,
        o.status AS status,
        COUNT(DISTINCT oi.product_id) AS product_count,
        JSONB_AGG(p.name||' ('||c.name||')') AS products
    FROM orders o
    LEFT JOIN order_items oi ON oi.order_id = o.order_id
    LEFT JOIN products p ON p.product_id = oi.product_id
    LEFT JOIN categories c ON c.category_id = p.category_id
    WHERE o.shipment_id = f_shipment_id
    GROUP BY o.order_id, o.order_date, o.total_weight, o.total_volume, o.priority, o.status
    ORDER BY o.order_id;
END;
$$;