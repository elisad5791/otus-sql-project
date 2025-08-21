-- Доставки в пути (статус process)
CREATE OR REPLACE VIEW shipments_on_the_way AS
SELECT 
    s.shipment_id,
    s.vehicle_id,
    v.model AS vehicle_model,
    s.driver_id,
    d.name AS driver_name,
    d.phone AS driver_phone,
    w.warehouse_id,
    w.name AS warehouse_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT oi.item_id) AS item_count,
    TO_CHAR(s.departure_time, 'DD.MM.YYYY HH24:MI') AS departure_time,
    TO_CHAR(s.expected_arrival_time, 'DD.MM.YYYY HH24:MI') AS expected_arrival_time
FROM shipments s
LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
LEFT JOIN drivers d ON d.driver_id = s.driver_id
LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
LEFT JOIN orders o ON o.shipment_id = s.shipment_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id 
WHERE s.status = 'process'
GROUP BY s.shipment_id, s.vehicle_id, v.model, s.driver_id, d.name, d.phone, w.warehouse_id, w.name, s.departure_time, s.expected_arrival_time
ORDER BY w.warehouse_id, s.departure_time;

-- Запланированные доставки (статус plan)
CREATE OR REPLACE VIEW shipments_waiting AS
SELECT 
    s.shipment_id,
    s.vehicle_id,
    v.model AS vehicle_model,
    s.driver_id,
    d.name AS driver_name,
    d.phone AS driver_phone,
    w.warehouse_id,
    w.name AS warehouse_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT oi.item_id) AS item_count,
    TO_CHAR(s.departure_time, 'DD.MM.YYYY HH24:MI') AS departure_time,
    TO_CHAR(s.expected_arrival_time, 'DD.MM.YYYY HH24:MI') AS expected_arrival_time
FROM shipments s
LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
LEFT JOIN drivers d ON d.driver_id = s.driver_id
LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
LEFT JOIN orders o ON o.shipment_id = s.shipment_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
WHERE s.status = 'plan'
GROUP BY s.shipment_id, s.vehicle_id, v.model, s.driver_id, d.name, d.phone, w.warehouse_id, w.name, s.departure_time, s.expected_arrival_time
ORDER BY w.warehouse_id, s.departure_time;

-- все доставки с подробным описанием
CREATE OR REPLACE VIEW shipment_descriptions AS
SELECT 
    s.shipment_id,
    v.model AS vehicle_model,
    d.name AS driver_name,
    w.name AS warehouse_name,
    s.departure_time
FROM shipments s
LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
LEFT JOIN drivers d ON d.driver_id = s.driver_id
LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
ORDER BY s.shipment_id;

-- Доставки в пути (представление для отчета)
CREATE OR REPLACE VIEW shipments_on_the_way_report AS
SELECT 
    s.shipment_id,
    v.model AS vehicle_model,
    d.name AS driver_name,
    d.phone AS driver_phone,
    w.name AS warehouse_name,
    t.point_coords[0] AS longitude,
    t.point_coords[1] AS latitude
FROM shipments s
LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
LEFT JOIN drivers d ON d.driver_id = s.driver_id
LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
LEFT JOIN trackings t ON t.shipment_id = s.shipment_id AND t.tracking_id = ( SELECT MAX(tracking_id) FROM trackings WHERE shipment_id = s.shipment_id)
WHERE s.status = 'process';