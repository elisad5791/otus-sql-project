-- проверить транспортное средство при создании доставки
CREATE OR REPLACE FUNCTION check_shipment_vehicle()
RETURNS TRIGGER AS $$
DECLARE 
    vehicle_status VARCHAR;
BEGIN
    SELECT status 
    INTO vehicle_status
    FROM vehicles 
    WHERE vehicle_id = NEW.vehicle_id;

    IF vehicle_status != 'free' THEN
		RAISE EXCEPTION 'Данное транспортное средство занято!';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER shipment_vehicle_trigger
BEFORE INSERT ON shipments
FOR EACH ROW
EXECUTE FUNCTION check_shipment_vehicle();

-- проверить водителя при создании доставки
CREATE OR REPLACE FUNCTION check_shipment_driver()
RETURNS TRIGGER AS $$
DECLARE 
    driver_status VARCHAR;
BEGIN
    SELECT status 
    INTO driver_status
    FROM drivers 
    WHERE driver_id = NEW.driver_id;

    IF driver_status != 'free' THEN
		RAISE EXCEPTION 'Данный водитель занят!';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER shipment_driver_trigger
BEFORE INSERT ON shipments
FOR EACH ROW
EXECUTE FUNCTION check_shipment_driver();