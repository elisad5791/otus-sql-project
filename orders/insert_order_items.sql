INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    gsid AS order_id,
    (random() * 199 + 1)::integer AS product_id,
    (random() * 9 + 1)::smallint AS quantity,
    (random() * 20000 + 200)::integer AS unit_price
FROM generate_series(1, 60000) gsid;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    gsid AS order_id,
    (random() * 199 + 1)::integer AS product_id,
    (random() * 9 + 1)::smallint AS quantity,
    (random() * 20000 + 200)::integer AS unit_price
FROM generate_series(1, 60000) gsid;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    gsid * 2 AS order_id,
    (random() * 199 + 1)::integer AS product_id,
    (random() * 9 + 1)::smallint AS quantity,
    (random() * 20000 + 200)::integer AS unit_price
FROM generate_series(1, 30000) gsid;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    gsid * 2 AS order_id,
    (random() * 199 + 1)::integer AS product_id,
    (random() * 9 + 1)::smallint AS quantity,
    (random() * 20000 + 200)::integer AS unit_price
FROM generate_series(1, 30000) gsid;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    gsid * 3 AS order_id,
    (random() * 199 + 1)::integer AS product_id,
    (random() * 9 + 1)::smallint AS quantity,
    (random() * 20000 + 200)::integer AS unit_price
FROM generate_series(1, 20000) gsid;