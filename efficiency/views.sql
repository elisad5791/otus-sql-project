-- сравнение водителей по рейтингу
CREATE VIEW driver_rating AS
SELECT
  d.driver_id,
  d.name,
  d.phone,
  d.details->>'license' AS license,
  d.details->>'experience_years' AS experience_years,
  ROUND(AVG(dr.client_rating), 2) as avg_rating
FROM drivers d
LEFT JOIN shipments s ON s.driver_id = d.driver_id 
LEFT JOIN orders o ON o.shipment_id = s.shipment_id 
LEFT JOIN delivery_results dr ON dr.order_id = o.order_id 
GROUP BY d.driver_id, d.name, d.phone, d.details
ORDER BY avg_rating DESC;

-- сравнение поездок по потреблению топлива и загруженности транспортного средства
CREATE VIEW shipment_rating AS
SELECT
    s.shipment_id,
    d.name AS driver_name,
    v.model AS vehicle_model,
    w.name AS warehouse_name,
    s.departure_time,
    sp.vehicle_utilization,
    sp.fuel_consumption
FROM shipment_performance sp 
LEFT JOIN shipments s ON s.shipment_id = sp.shipment_id
LEFT JOIN drivers d ON d.driver_id = s.driver_id
LEFT JOIN vehicles v ON v.vehicle_id = s.vehicle_id
LEFT JOIN warehouses w ON w.warehouse_id = s.warehouse_id
ORDER BY sp.vehicle_utilization DESC, sp.fuel_consumption;