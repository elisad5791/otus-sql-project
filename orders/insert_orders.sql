-- заказы 60000
WITH cte AS (
    SELECT
        gsid AS id,
        CASE
            WHEN random() < 0.0005 THEN 'waiting'
            ELSE
            CASE
                WHEN random() < 0.0007 THEN 'delivery'
                ELSE 
                CASE
                    WHEN random() < 0.002 THEN 'failed'
                    ELSE 'done'
                END
            END
        END AS status
    FROM generate_series(1, 60000) AS gsid
)
INSERT INTO orders (customer_id, warehouse_id, order_date, total_weight, total_volume, priority, status)
SELECT
    (random() * 99 + 1)::integer AS customer_id,
    (random() * 5 + 1)::integer AS warehouse_id,
    CASE cte.status
        WHEN 'waiting' THEN CURRENT_DATE - (random() * 3)::integer
        WHEN 'delivery' THEN CURRENT_DATE - (random() * 5 + 1)::integer
        ELSE CURRENT_DATE - (random() * 3650)::integer
    END AS order_date,
    round((random() * 100 + 1)::numeric, 2) AS total_weight,
    round((random() * 10 + 0.1)::numeric, 2) AS total_volume,
    CASE
        WHEN random() < 0.33 THEN 'low'
        ELSE
        CASE 
            WHEN random() < 0.5 THEN 'medium'
            ELSE 'high'
        END
    END AS priority,
    cte.status AS status
FROM generate_series(1, 60000) gsid
LEFT JOIN cte ON cte.id = gsid;