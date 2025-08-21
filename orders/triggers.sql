-- проверить количество товара на складе при создании заказа
CREATE OR REPLACE FUNCTION check_order_products()
RETURNS TRIGGER AS $$
DECLARE 
    p_warehouse_id INT;
    p_quantity INT;
BEGIN
    SELECT warehouse_id INTO p_warehouse_id
    FROM orders WHERE order_id = NEW.order_id;

    SELECT COALESCE(quantity, 0) INTO p_quantity
    FROM inventories
    WHERE warehouse_id = p_warehouse_id AND product_id = NEW.product_id;

    IF p_quantity < NEW.quantity THEN
		  RAISE EXCEPTION 'Недостаточно товара на складе';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER order_products_trigger
BEFORE INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION check_order_products();