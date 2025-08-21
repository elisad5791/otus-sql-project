-- результативность доставок заказов 10000
WITH cte AS (
    SELECT
        gsid AS id,
        now() - INTERVAL '1 year' + (random() * 360)::integer * INTERVAL '1 day' + (random() * 23)::integer * INTERVAL '1 hour' AS expected_delivery_time
    FROM generate_series(1, 60000) gsid
)
INSERT INTO delivery_results (order_id, expected_delivery_time, actual_delivery_time, client_rating)
SELECT
    gsid AS order_id,
    cte.expected_delivery_time AS expected_delivery_time,
    cte.expected_delivery_time + (random() * 10 - 2)::integer * INTERVAL '1 hour' AS actual_delivery_time,
    ROUND((random() * 2.9 + 7.0)::numeric, 1) AS client_rating
FROM generate_series(1, 60000) gsid
LEFT JOIN cte ON cte.id = gsid;