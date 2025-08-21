-- процент вовремя выполненных доставок за период времени
CREATE OR REPLACE FUNCTION get_ontime_shipment_count(f_time_from TIMESTAMP, f_time_to TIMESTAMP)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    ontime_count integer;
    full_count integer;
    result integer;
BEGIN
    SELECT COUNT(*) INTO ontime_count
    FROM shipments
    WHERE departure_time >= f_time_from AND departure_time <= f_time_to AND actual_arrival_time <= expected_arrival_time;

    SELECT COUNT(*) INTO full_count
    FROM shipments
    WHERE departure_time >= f_time_from AND departure_time <= f_time_to;

    result := ROUND(ontime_count::float / full_count::float * 100);
    RETURN 'Вовремя выполнено ' || result::text || ' % доставок';
END;
$$;

-- самые проблемные доставки за период времени
CREATE OR REPLACE FUNCTION get_problem_shipments(f_time_from TIMESTAMP, f_time_to TIMESTAMP)
RETURNS TABLE (
    problem_type TEXT,
    shipment_id INTEGER,
    driver_name VARCHAR,
    vehicle_model VARCHAR,
    warehouse_name VARCHAR,
    departure_time TIMESTAMP,
    ontime_score NUMERIC,
    fuel_consumption NUMERIC,
    vehicle_utilization SMALLINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT
    'ontime_score' AS problem_type,
    sd.shipment_id AS shipment_id,
    sd.driver_name AS driver_name,
    sd.vehicle_model AS vehicle_model,
    sd.warehouse_name AS warehouse_name,
    sd.departure_time AS departure_time,
    sp.ontime_score AS ontime_score,
    sp.fuel_consumption AS fuel_consumption,
    sp.vehicle_utilization AS vehicle_utilization
    FROM shipment_descriptions sd 
    LEFT JOIN shipment_performance sp ON sp.shipment_id = sd.shipment_id
    WHERE sd.departure_time >= f_time_from AND sd.departure_time <= f_time_to
    ORDER BY sp.ontime_score 
    LIMIT 10;

    RETURN QUERY
    SELECT
    'fuel_consumption' AS problem_type,
    sd.shipment_id AS shipment_id,
    sd.driver_name AS driver_name,
    sd.vehicle_model AS vehicle_model,
    sd.warehouse_name AS warehouse_name,
    sd.departure_time AS departure_time,
    sp.ontime_score AS ontime_score,
    sp.fuel_consumption AS fuel_consumption,
    sp.vehicle_utilization AS vehicle_utilization
    FROM shipment_descriptions sd 
    LEFT JOIN shipment_performance sp ON sp.shipment_id = sd.shipment_id
    WHERE sd.departure_time >= f_time_from AND sd.departure_time <= f_time_to
    ORDER BY sp.fuel_consumption DESC 
    LIMIT 10;

    RETURN QUERY
    SELECT
    'vehicle_utilization' AS problem_type,
    sd.shipment_id AS shipment_id,
    sd.driver_name AS driver_name,
    sd.vehicle_model AS vehicle_model,
    sd.warehouse_name AS warehouse_name,
    sd.departure_time AS departure_time,
    sp.ontime_score AS ontime_score,
    sp.fuel_consumption AS fuel_consumption,
    sp.vehicle_utilization AS vehicle_utilization
    FROM shipment_descriptions sd 
    LEFT JOIN shipment_performance sp ON sp.shipment_id = sd.shipment_id
    WHERE sd.departure_time >= f_time_from AND sd.departure_time <= f_time_to
    ORDER BY sp.vehicle_utilization 
    LIMIT 10;
END;
$$ LANGUAGE plpgsql;

-- средний рейтинг доставок за период времени
CREATE OR REPLACE FUNCTION get_average_shipment_rating(f_time_from TIMESTAMP, f_time_to TIMESTAMP)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    result NUMERIC;
BEGIN
    SELECT ROUND(AVG(dr.client_rating)::numeric, 2) INTO result
    FROM delivery_results dr 
    LEFT JOIN orders o ON o.order_id = dr.order_id
    LEFT JOIN shipments s ON s.shipment_id = o.shipment_id
    WHERE s.departure_time >= f_time_from AND s.departure_time <= f_time_to;

    RETURN 'Средний рейтинг ' || result::text;
END;
$$;

-- функция вычисления расстояния между двумя точками (вспомогательная функция)
CREATE OR REPLACE FUNCTION get_distance(f_point1 POINT, f_point2 POINT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    result NUMERIC;
BEGIN
    SELECT round(ST_Distance(
        ST_SetSRID(ST_MakePoint(f_point1[0], f_point1[1]), 4326)::geography,
        ST_SetSRID(ST_MakePoint(f_point2[0], f_point2[1]), 4326)::geography
    )) INTO result;
    RETURN result;
END;
$$;

--топ-10 худших доставок за последний месяц по отклонению от запланированного километража
CREATE OR REPLACE FUNCTION get_deviate_shipments()
RETURNS TABLE (
    shipment_id INTEGER,
    expected_distance NUMERIC,
    actual_distance NUMERIC,
    difference NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    shipment_ids INTEGER[];
    row_count INTEGER;
    segment_count INTEGER;
    point_arr POINT[];
    dist NUMERIC;
    expected_dist NUMERIC;
    actual_dist NUMERIC;
    diff NUMERIC;
BEGIN
    -- временная таблица
    DROP TABLE IF EXISTS temp_results;
    CREATE TEMP TABLE temp_results (
        t_shipment_id INTEGER,
        t_expected_distance NUMERIC,
        t_actual_distance NUMERIC,
        t_difference NUMERIC
    );

    -- id доставок за последний месяц
    SELECT ARRAY_AGG(s.shipment_id) INTO shipment_ids
    FROM shipments s
    WHERE (CURRENT_DATE - s.departure_time::date) <= 30;

    row_count := array_length(shipment_ids, 1);
    FOR i IN 1..row_count LOOP
        -- ожидаемое время доставки
        point_arr := ARRAY(
            SELECT a.coords
            FROM route_points rp 
            LEFT JOIN orders o ON o.order_id = rp.order_id
            LEFT JOIN customers c ON c.customer_id = o.customer_id
            LEFT JOIN addresses a ON c.address_id = a.address_id
            WHERE rp.shipment_id = shipment_ids[i]
            ORDER BY rp.point_number
        );

        segment_count := array_length(point_arr, 1) - 1;
        expected_dist := 0;
        FOR j IN 1..segment_count LOOP
            dist := get_distance(point_arr[j], point_arr[j + 1]);
            expected_dist := expected_dist + dist;
        END LOOP;
        expected_dist := ROUND(expected_dist / 1000);

        -- действительное время доставки
        point_arr := ARRAY(
            SELECT t.point_coords
            FROM trackings t
            WHERE t.shipment_id = shipment_ids[i]
            ORDER BY t.tracking_id
        );

        segment_count := array_length(point_arr, 1) - 1;
        actual_dist := 0;
        FOR j IN 1..segment_count LOOP
            dist := get_distance(point_arr[j], point_arr[j + 1]);
            actual_dist := actual_dist + dist;
        END LOOP;
        actual_dist := ROUND(actual_dist / 1000);

        diff := ABS(expected_dist - actual_dist);

        -- добавление строки во временную таблицу
        INSERT INTO temp_results (t_shipment_id, t_expected_distance, t_actual_distance, t_difference)
        VALUES (shipment_ids[i], expected_dist, actual_dist, diff);
    END LOOP;

    -- возвращение результата
    RETURN QUERY 
    SELECT
        t_shipment_id AS shipment_id,
        t_expected_distance AS expected_distance,
        t_actual_distance AS actual_distance,
        t_difference AS difference
    FROM temp_results
    ORDER BY difference DESC
    LIMIT 10;
END;
$$;