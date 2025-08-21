-- Транстпортные средства конкретного типа
CREATE OR REPLACE FUNCTION get_type_vehicles(f_type_id INT)
RETURNS TABLE(
    type_name VARCHAR, 
    model VARCHAR, 
    capacity_kg NUMERIC, 
    capacity_m3 NUMERIC, 
    status VARCHAR, 
    license_plate TEXT, 
    year TEXT, 
    last_maintenance TEXT, 
    fuel_type TEXT, 
    mileage TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        vt.name AS type_name,
        v.model AS model,
		v.capacity_kg AS capacity_kg,
        v.capacity_m3 AS capacity_m3,
        v.status AS status,
        v.details->>'license_plate' AS license_plate,
        v.details->>'year' AS year,
        v.details->>'last_maintenance' AS last_maintenance,
        v.details->>'fuel_type' AS fuel_type,
        v.details->>'mileage' AS mileage
    FROM vehicles v
    LEFT JOIN vehicle_types vt ON vt.vehicle_type_id = v.vehicle_type_id
    WHERE v.vehicle_type_id = f_type_id
	ORDER BY v.model;
END;
$$;

-- Транспортные средства, подходящие для конкретного объема
CREATE OR REPLACE FUNCTION get_volume_vehicles(f_volume NUMERIC)
RETURNS TABLE(
    model VARCHAR, 
    status VARCHAR, 
    capacity_m3 NUMERIC, 
    capacity_kg NUMERIC, 
    type_name VARCHAR, 
    license_plate TEXT, 
    year TEXT, 
    last_maintenance TEXT, 
    fuel_type TEXT, 
    mileage TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        v.model AS model,
        v.status AS status,
        v.capacity_m3 AS capacity_m3,
		v.capacity_kg AS capacity_kg,
        vt.name AS type_name,
        v.details->>'license_plate' AS license_plate,
        v.details->>'year' AS year,
        v.details->>'last_maintenance' AS last_maintenance,
        v.details->>'fuel_type' AS fuel_type,
        v.details->>'mileage' AS mileage
    FROM vehicles v
    LEFT JOIN vehicle_types vt ON vt.vehicle_type_id = v.vehicle_type_id
    WHERE v.capacity_m3 >= f_volume
	ORDER BY v.status, v.capacity_m3;
END;
$$;

-- Транспортные средства, подходящие для конкретного веса
CREATE OR REPLACE FUNCTION get_weight_vehicles(f_weight NUMERIC)
RETURNS TABLE(
    model VARCHAR, 
    status VARCHAR, 
    capacity_kg NUMERIC, 
    capacity_m3 NUMERIC, 
    type_name VARCHAR, 
    license_plate TEXT, 
    year TEXT, 
    last_maintenance TEXT, 
    fuel_type TEXT, 
    mileage TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
        v.model AS model,
        v.status AS status,
		v.capacity_kg AS capacity_kg,
        v.capacity_m3 AS capacity_m3,
        vt.name AS type_name,
        v.details->>'license_plate' AS license_plate,
        v.details->>'year' AS year,
        v.details->>'last_maintenance' AS last_maintenance,
        v.details->>'fuel_type' AS fuel_type,
        v.details->>'mileage' AS mileage
    FROM vehicles v
    LEFT JOIN vehicle_types vt ON vt.vehicle_type_id = v.vehicle_type_id
    WHERE v.capacity_kg >= f_weight
	ORDER BY v.status, v.capacity_kg;
END;
$$;