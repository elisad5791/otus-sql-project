-- клиенты с адресами
CREATE VIEW customers_with_addresses AS
SELECT
  c.customer_id,
  c.name,
  c.contact_person,
  c.phone,
  c.email,
  a.city,
  a.address_text->>'street' AS street,
  a.address_text->>'house' AS house
FROM customers c
LEFT JOIN addresses a ON a.address_id = c.address_id;

-- склады с адресами
CREATE VIEW warehouses_with_addresses AS
SELECT
  w.warehouse_id,
  w.name,
  w.capacity_m2,
  w.current_occupancy_m2,
  a.city,
  a.address_text->>'street' AS street,
  a.address_text->>'house' AS house
FROM warehouses w
LEFT JOIN addresses a ON a.address_id = w.address_id;

-- загруженность складов
CREATE VIEW warehouse_occupancies AS
SELECT
  warehouse_id,
  name,
  capacity_m2,
  current_occupancy_m2,
  ROUND(current_occupancy_m2 / capacity_m2 *100) AS occupancy_procent,
  CASE
    WHEN ROUND(current_occupancy_m2 / capacity_m2 *100) < 50 THEN 'Низкая загрузка'
    WHEN ROUND(current_occupancy_m2 / capacity_m2 *100) BETWEEN 50 AND 80 THEN 'Средняя загрузка'
    WHEN ROUND(current_occupancy_m2 / capacity_m2 *100) > 80 THEN '!!! Высокая загрузка'
END AS status
FROM warehouses;

-- количество клиентов по городам
CREATE VIEW customer_cities AS
SELECT
  a.city,
  COUNT(c.customer_id) AS customer_count
FROM customers c
LEFT JOIN addresses a ON a.address_id = c.address_id
GROUP BY a.city 
ORDER BY 2, 1;

-- склады с координатами (представление для отчета)
CREATE VIEW warehouses_with_coords AS
SELECT
  w.warehouse_id,
  w.name,
  w.capacity_m2,
  a.city,
  a.coords[0] AS latitude,
  a.coords[1] AS longitude
FROM warehouses w
LEFT JOIN addresses a ON a.address_id = w.address_id;
