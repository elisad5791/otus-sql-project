-- малое количество товара (меньше 10 шт.)
CREATE OR REPLACE FUNCTION check_product_quantity()
RETURNS TRIGGER AS $$
DECLARE 
    product_name VARCHAR;
    warehouse_name VARCHAR;
BEGIN
    SELECT name INTO product_name FROM products WHERE product_id = NEW.product_id;
    SELECT name INTO warehouse_name FROM warehouses WHERE warehouse_id = NEW.warehouse_id;

    IF NEW.quantity < 10 THEN
		RAISE NOTICE '!!! Количество товара "%" на складе "%" меньше 10 шт.', product_name, warehouse_name;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER product_quantity_trigger
AFTER UPDATE ON inventories
FOR EACH ROW
EXECUTE FUNCTION check_product_quantity();

-- на складе закончился товар
CREATE OR REPLACE FUNCTION notice_product_quantity()
RETURNS TRIGGER AS $$
DECLARE 
    product_name VARCHAR;
    warehouse_name VARCHAR;
BEGIN
    SELECT name INTO product_name FROM products WHERE product_id = OLD.product_id;
    SELECT name INTO warehouse_name FROM warehouses WHERE warehouse_id = OLD.warehouse_id;

    RAISE NOTICE '!!! На складе "%" нет товара "%"', warehouse_name, product_name;

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER product_quantity_trigger2
AFTER DELETE ON inventories
FOR EACH ROW
EXECUTE FUNCTION notice_product_quantity();