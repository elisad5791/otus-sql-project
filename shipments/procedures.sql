-- создать доставку
CREATE OR REPLACE PROCEDURE add_new_shipment(
    p_vehicle_id INTEGER,
    p_driver_id INTEGER,
    p_warehouse_id INTEGER,
    p_departure_time TIMESTAMP,
    p_expected_arrival_time TIMESTAMP,
    p_orders INTEGER[][]
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_id INTEGER;
	i INTEGER;
    row_count INTEGER;
BEGIN
    INSERT INTO shipments(vehicle_id, driver_id, warehouse_id, departure_time, expected_arrival_time)
    VALUES (p_vehicle_id, p_driver_id, p_warehouse_id, p_departure_time, p_expected_arrival_time)
    RETURNING shipment_id INTO new_id;

    row_count := array_length(p_orders, 1);

    FOR i IN 1..row_count LOOP
        UPDATE orders
        SET shipment_id = new_id
        WHERE order_id = p_orders[i][1];

        INSERT INTO route_points(shipment_id, order_id, point_number)
        VALUES (new_id,  p_orders[i][1],  p_orders[i][2]);
    END LOOP;

    RAISE NOTICE 'Доставка успешно создана';
END;
$$;