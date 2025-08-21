-- Запасы товаров
CREATE OR REPLACE VIEW product_stocks AS
SELECT 
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    SUM(i.quantity) AS total_count,
    SUM(p.weight * i.quantity) AS total_weight,
    SUM(p.volume * i.quantity) AS total_volume
FROM products p
LEFT JOIN categories c ON c.category_id = p.category_id
LEFT JOIN inventories i ON i.product_id = p.product_id
GROUP BY p.product_id, c.category_id
ORDER BY c.category_id, p.product_id;

-- Товары, требующие пополнения (меньше 10 шт. на складе)
CREATE OR REPLACE VIEW products_requiring_replenishment AS
SELECT 
    p.product_id,
    p.name AS product_name,
    c.name AS category_name,
    w.name AS warehouse_name,
    i.quantity AS count
FROM products p
LEFT JOIN categories c ON c.category_id = p.category_id
LEFT JOIN inventories i ON i.product_id = p.product_id
LEFT JOIN warehouses w ON w.warehouse_id = i.warehouse_id
WHERE i.quantity < 10
ORDER BY c.category_id, p.product_id, w.warehouse_id;