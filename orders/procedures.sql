-- создать заказ
CREATE OR REPLACE PROCEDURE add_new_order(
    p_customer_id INTEGER,
    p_warehouse_id INTEGER,
    p_priority VARCHAR(20),
    p_products INTEGER[][]
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_id INTEGER;
	i INTEGER;
    row_count INTEGER;
    o_weight NUMERIC;
    o_volume NUMERIC;
    p_weight NUMERIC;
    p_volume NUMERIC;
BEGIN
    INSERT INTO orders(customer_id, warehouse_id, priority)
    VALUES (p_customer_id, p_warehouse_id, p_priority)
    RETURNING order_id INTO new_id;

    row_count := array_length(p_products, 1);
    o_weight = 0;
    o_volume = 0;

    FOR i IN 1..row_count LOOP
        SELECT weight, volume INTO p_weight, p_volume
        FROM products 
        WHERE product_id =  p_products[i][1];

        INSERT INTO order_items(order_id, product_id, quantity, unit_price)
            VALUES (new_id,  p_products[i][1],  p_products[i][2],  p_products[i][3]);

        o_weight := o_weight + p_weight * p_products[i][2];
        o_volume := o_volume + p_volume * p_products[i][2];
    END LOOP;

    UPDATE orders
    SET total_weight = o_weight, total_volume = o_volume
    WHERE order_id = new_id;

    RAISE NOTICE 'Заказ успешно создан';
END;
$$;
