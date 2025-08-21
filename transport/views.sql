-- доступные водители
CREATE VIEW available_drivers AS
SELECT
  driver_id,
  name,
  phone,
  status,
  details->>'license' AS license,
  details->>'experience_years' AS experience_years
FROM drivers
WHERE status = 'free' OR status = 'resting'
ORDER BY status;

-- доступные транспортные средства
CREATE VIEW available_vehicles AS
SELECT
  model,
  (SELECT name 
    FROM vehicle_types 
    WHERE vehicle_types.vehicle_type_id = vehicles.vehicle_type_id) AS vehicle_type,
  capacity_kg,
  capacity_m3,
  details->>'license_plate' AS license_plate,
  details->>'year' AS year,
  details->>'last_maintenance' AS last_maintenance,
  details->>'fuel_type' AS fuel_type,
  details->>'mileage' AS mileage
FROM vehicles
WHERE status = 'free'
ORDER BY vehicle_type, model;