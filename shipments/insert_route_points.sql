-- маршруты доставки 60000 записей
INSERT INTO route_points (shipment_id, order_id, point_number)
SELECT
    gsid % 10000 + 1 AS shipment_id,
    gsid AS order_id,
    ROUND(gsid / 10000) + 1 AS point_number
FROM generate_series(1, 60000) gsid;