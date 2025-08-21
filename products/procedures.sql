-- добавить категорию
CREATE OR REPLACE PROCEDURE add_new_category(p_name VARCHAR(50))
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO categories(name) VALUES (p_name);
    RAISE NOTICE 'Категория успешно добавлена';
END;
$$;

-- добавить товар
CREATE OR REPLACE PROCEDURE add_new_product(
    p_name VARCHAR(100),
    p_description VARCHAR(500),
    p_weight NUMERIC,
    p_volume NUMERIC,
    p_category_id INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO products(name, description, weight, volume, category_id)
    VALUES (p_name, p_description, p_weight, p_volume, p_category_id);
    
    RAISE NOTICE 'Товар успешно добавлен';
END;
$$;

-- обновление остатка товара
CREATE OR REPLACE PROCEDURE update_product_stock(
    p_product_id INTEGER,
    p_warehouse_id INTEGER,
    p_quantity INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM inventories 
        WHERE warehouse_id = p_warehouse_id AND product_id = p_product_id
    ) THEN
        UPDATE inventories
        SET quantity = p_quantity
        WHERE  warehouse_id = p_warehouse_id AND product_id = p_product_id;
    ELSE
        INSERT INTO inventories(warehouse_id, product_id, quantity, last_restock_date)
        VALUES (p_warehouse_id, p_product_id, p_quantity, CURRENT_DATE);
    END IF;
    
    RAISE NOTICE 'Остаток успешно обновлен';
END;
$$;

-- перемещение товара между складами
CREATE OR REPLACE PROCEDURE move_product_between_warehouses(
    p_product_id INTEGER,
    p_warehouse_from INTEGER,
    p_warehouse_to INTEGER,
    p_quantity INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    quantity_from INTEGER;
BEGIN
    SELECT quantity INTO quantity_from 
    FROM inventories 
    WHERE warehouse_id = p_warehouse_from AND product_id = p_product_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Товар не найден на складе-отправителе';
    END IF;
    
    IF quantity_from < p_quantity THEN
        RAISE EXCEPTION 'Недостаточное количество товара на складе-отправителе';
    END IF;

    IF EXISTS (
        SELECT 1 FROM inventories 
        WHERE warehouse_id = p_warehouse_to AND product_id = p_product_id
    ) THEN
        UPDATE inventories
        SET quantity = quantity + p_quantity
        WHERE  warehouse_id = p_warehouse_to AND product_id = p_product_id;
    ELSE
        INSERT INTO inventories(warehouse_id, product_id, quantity, last_restock_date)
        VALUES (p_warehouse_to, p_product_id, p_quantity, CURRENT_DATE);
    END IF;

    IF p_quantity < quantity_from THEN
        UPDATE inventories
        SET quantity = quantity - p_quantity
        WHERE  warehouse_id = p_warehouse_from AND product_id = p_product_id;
    ELSE
        DELETE FROM inventories
        WHERE warehouse_id = p_warehouse_from AND product_id = p_product_id;
    END IF;
    
    RAISE NOTICE 'Товар успешно перемещен';
END;
$$;