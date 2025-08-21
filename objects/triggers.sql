-- высокая загруженность склада
CREATE OR REPLACE FUNCTION check_warehouse_occupancy()
RETURNS TRIGGER AS $$
BEGIN
    IF ROUND(NEW.current_occupancy_m2 / NEW.capacity_m2 * 100) > 80 THEN
		RAISE NOTICE '!!! Загруженность склада "%" больше 80 процентов', NEW.name;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER warehouse_occupancy_trigger
AFTER UPDATE ON warehouses
FOR EACH ROW
EXECUTE FUNCTION check_warehouse_occupancy();