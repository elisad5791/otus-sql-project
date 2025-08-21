-------------------------------------------------
-- склады стройматериалов и бытовой химии в Перми
INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    1 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(101, 200) AS product_id;

INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    2 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(1, 100) AS product_id;

---------------------------------------------------------
-- склады стройматериалов и бытовой химии в Екатеринбурге
INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    3 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(101, 200) AS product_id;

INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    4 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(1, 100) AS product_id;

------------------------------------------------------
-- склады стройматериалов и бытовой химии в Челябинске
INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    5 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(101, 200) AS product_id;

INSERT INTO public.inventories (warehouse_id, product_id, quantity, last_restock_date)
SELECT 
    6 AS warehouse_id,
    product_id,
    floor(random() * 100 + 1)::numeric AS quantity,
    (current_date - (floor(random() * 60) || ' days')::interval)::date AS last_restock_date
FROM 
    generate_series(1, 100) AS product_id;
