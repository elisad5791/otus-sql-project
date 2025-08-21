-- Запасы конкретного товара на складах
CREATE OR REPLACE FUNCTION get_product_quantity(f_product_id INT)
RETURNS TABLE(product_name VARCHAR, category_name VARCHAR, warehouse_id INT, warehouse_name VARCHAR, count INT, total_weight NUMERIC, total_volume NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        p.name AS product_name,
        c.name AS category_name,
		w.warehouse_id AS warehouse_id, 
		w.name AS warehouse_name, 
		i.quantity AS count, 
		i.quantity * p.weight AS total_weight,
		i.quantity * p.volume AS total_volume
    FROM warehouses w
    JOIN inventories i ON i.warehouse_id = w.warehouse_id AND i.product_id = f_product_id
    LEFT JOIN products p ON p.product_id = i.product_id
    LEFT JOIN categories c ON c.category_id = p.category_id 
	ORDER BY w.warehouse_id;
END;
$$;

-- Полные запасы товаров на конкретном складе
CREATE OR REPLACE FUNCTION get_warehouse_stocks(f_warehouse_id INT)
RETURNS TABLE(warehouse_name VARCHAR, product_name VARCHAR, category_name VARCHAR, count INT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
		w.name AS warehouse_name, 
        p.name AS product_name,
        c.name AS category_name,
		i.quantity AS count
    FROM warehouses w
    JOIN inventories i ON i.warehouse_id = w.warehouse_id
    LEFT JOIN products p ON p.product_id = i.product_id
    LEFT JOIN categories c ON c.category_id = p.category_id 
    WHERE w.warehouse_id = f_warehouse_id
	ORDER BY c.category_id, p.product_id;
END;
$$;

-- Товары конкретной категории
CREATE OR REPLACE FUNCTION get_category_products(f_category_id INT)
RETURNS TABLE(category_name VARCHAR, product_name VARCHAR, count BIGINT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        c.name AS category_name,
        p.name AS product_name,
		SUM(i.quantity) AS count
    FROM categories c
    LEFT JOIN products p ON p.category_id = c.category_id
    LEFT JOIN inventories i ON i.product_id = p.product_id
    WHERE c.category_id = f_category_id
    GROUP BY c.name, p.product_id, p.name
	ORDER BY p.product_id;
END;
$$;