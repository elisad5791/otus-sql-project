-- проверить соответствие транспортного средства типу при добавлении
CREATE OR REPLACE FUNCTION check_vehicle_kg_m3()
RETURNS TRIGGER AS $$
DECLARE 
    min_kg NUMERIC;
    max_kg NUMERIC;
    min_m3 NUMERIC;
    max_m3 NUMERIC;
BEGIN
    SELECT min_capacity_kg, max_capacity_kg, min_capacity_m3, max_capacity_m3 
    INTO min_kg, max_kg, min_m3, max_m3
    FROM vehicle_types WHERE vehicle_type_id = NEW.vehicle_type_id;

    IF NEW.capacity_kg < min_kg OR NEW.capacity_kg > max_kg OR NEW.capacity_m3 < min_m3 OR NEW.capacity_m3 > max_m3 THEN
		RAISE EXCEPTION 'Транспортное средство не соответствует выбранному типу';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER vehicle_kg_m3_trigger
BEFORE INSERT ON vehicles
FOR EACH ROW
EXECUTE FUNCTION check_vehicle_kg_m3();