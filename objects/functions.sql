-- Ближайший склад к точке
CREATE OR REPLACE FUNCTION get_closest_warehouse_for_point(f_point POINT)
RETURNS TABLE(warehouse_id INT, address_id INT, name VARCHAR, capacity_m2 NUMERIC, current_occupancy_m2 NUMERIC, distance_in_meters FLOAT)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY 
    SELECT 
		w.warehouse_id AS warehouse_id, 
		w.address_id AS address_id, 
		w.name AS name, 
		w.capacity_m2 AS capacity_m2, 
		w.current_occupancy_m2 AS current_occupancy_m2,
        (
            SELECT round(ST_Distance(
                ST_SetSRID(ST_MakePoint(a.coords[0], a.coords[1]), 4326)::geography,
                ST_SetSRID(ST_MakePoint(f_point[0], f_point[1]), 4326)::geography
            )) FROM addresses a WHERE a.address_id = w.address_id
        ) AS distance_in_meters
    FROM warehouses w
	ORDER BY distance_in_meters
	LIMIT 1;
END;
$$;

-- Ближайший склад к клиенту
CREATE FUNCTION get_closest_warehouse_for_client(f_customer_id INT)
RETURNS TABLE(warehouse_id INT, address_id INT, name VARCHAR, capacity_m2 NUMERIC, current_occupancy_m2 NUMERIC, distance_in_meters FLOAT)
LANGUAGE plpgsql
AS $$
DECLARE 
    customer_coords POINT;
BEGIN
    SELECT a.coords INTO customer_coords 
    FROM addresses a
    JOIN customers c ON c.address_id = a.address_id
    WHERE c.customer_id = f_customer_id;

    IF customer_coords IS NULL THEN
        RETURN;
    END IF;

    RETURN QUERY 
    SELECT * FROM get_closest_warehouse_for_point(customer_coords);
END;
$$;