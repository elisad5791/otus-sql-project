-- доставки 10000
WITH cte AS (
    SELECT
        gsid AS id,
        now() - INTERVAL '1 year' + (random() * 367)::integer * INTERVAL '1 day' + (random() * 23)::integer * INTERVAL '1 hour' AS departure_time
    FROM generate_series(1, 10000) gsid
),
cte2 AS (
    SELECT
        gsid AS id,
        cte.departure_time AS departure_time,
        cte.departure_time + (10 + (random() * 38))::integer * INTERVAL '1 hour' AS expected_arrival_time,
        CASE 
            WHEN cte.departure_time > now() THEN 'plan'
            WHEN cte.departure_time > now() - INTERVAL '2 days' THEN 'process'
            WHEN random() < 0.05 THEN 'cancelled'
            ELSE 'done' 
        END AS status
    FROM generate_series(1, 10000) gsid
    LEFT JOIN cte ON cte.id = gsid
)
INSERT INTO shipments (vehicle_id, driver_id, warehouse_id, departure_time, expected_arrival_time, actual_arrival_time, status)
SELECT
    (random() * 49 + 1)::integer AS vehicle_id,
    (random() * 99 + 1)::integer AS driver_id,
    (random() * 5 + 1)::integer AS warehouse_id,
    cte2.departure_time AS departure_time,
    cte2.expected_arrival_time AS expected_arrival_time,
    CASE
        WHEN cte2.status = 'done' THEN cte2.expected_arrival_time + (-4 + (random() * 10))::integer * INTERVAL '1 hour'
        ELSE NULL
    END AS actual_arrival_time,
    cte2.status AS status
FROM generate_series(1, 10000) gsid
LEFT JOIN cte2 ON cte2.id = gsid;