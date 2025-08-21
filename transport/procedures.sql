-- добавить водителя
CREATE OR REPLACE PROCEDURE add_new_driver(
    p_name VARCHAR(100),
    p_phone VARCHAR(20),
    p_status VARCHAR(20),
    p_details JSONB
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO drivers(name, phone, status, details) 
    VALUES (p_name, p_phone, p_status, p_details);

    RAISE NOTICE 'Водитель успешно добавлен';
END;
$$;

-- добавить транспортное средство
CREATE OR REPLACE PROCEDURE add_new_vehicle(
    p_model VARCHAR(50),
    p_vehicle_type_id INTEGER,
    p_capacity_kg NUMERIC,
    p_capacity_m3 NUMERIC,
    p_status VARCHAR(20),
    p_details JSONB
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO vehicles(model, vehicle_type_id, capacity_kg, capacity_m3, status, details)
    VALUES (p_model, p_vehicle_type_id, p_capacity_kg, p_capacity_m3, p_status, p_details);
    
    RAISE NOTICE 'Транспортное средство успешно добавлено';
END;
$$;