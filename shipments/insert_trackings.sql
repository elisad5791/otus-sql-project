-- трекинг доставок 100000 записей
INSERT INTO trackings (shipment_id, point_time, point_coords)
SELECT
    gsid % 10000 + 1 AS shipment_id,
    now() - INTERVAL '1 year' + ((gsid % 10000) / 30 )::integer * INTERVAL '1 day' + (gsid / 10000)::integer * INTERVAL '1 hour' AS point_time,
    point(53.0 + 6.0 * random(), 54.0 + 6.0 * random()) AS point_coords
FROM generate_series(1, 100000) gsid;