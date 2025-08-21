-- добавить результат доставки заказа
CREATE OR REPLACE PROCEDURE add_new_delivery_result(
    p_order_id INTEGER,
    p_expected_delivery_time TIMESTAMP,
    p_actual_delivery_time TIMESTAMP,
    p_client_rating NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO delivery_results(order_id, expected_delivery_time, actual_delivery_time, client_rating)
    VALUES (p_order_id, p_expected_delivery_time, p_actual_delivery_time, p_client_rating);

    UPDATE orders
    SET status = 'done'
    WHERE order_id = p_order_id;

    RAISE NOTICE 'Результат доставки заказа успешно добавлен';
END;
$$;

-- добавить результат доставки (всей поездки)
CREATE OR REPLACE PROCEDURE add_new_shipment_result(
    p_shipment_id INTEGER,
    p_ontime_score NUMERIC,
    p_fuel_consumption NUMERIC,
    p_vehicle_utilization INTEGER,
    p_actual_arrival_time VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO shipment_performance(shipment_id, ontime_score, fuel_consumption, vehicle_utilization)
    VALUES (p_shipment_id, p_ontime_score, p_fuel_consumption, p_vehicle_utilization);

    UPDATE shipments
    SET actual_arrival_time = p_actual_arrival_time::timestamp
    WHERE shipment_id = p_shipment_id;

    RAISE NOTICE 'Результат доставки (поездки) успешно добавлен';
END;
$$;