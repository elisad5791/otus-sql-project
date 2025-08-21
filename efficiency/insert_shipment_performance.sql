-- результативность полных доставок 10000
INSERT INTO shipment_performance (shipment_id, ontime_score, fuel_consumption, vehicle_utilization)
SELECT
    gsid AS shipment_id,
    ROUND((random() * 5 + 4.5)::numeric, 1) AS ontime_score,
    ROUND((random() * 40 + 4.0)::numeric, 1) AS fuel_consumption,
    (random() * 75 + 20)::integer AS vehicle_utilization
FROM generate_series(1, 10000) gsid;