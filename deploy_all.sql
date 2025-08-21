SET client_encoding TO 'UTF8';
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

\i objects/create.sql
\i objects/insert_addresses.sql
\i objects/insert_warehouses.sql
\i objects/insert_customers.sql
\i objects/views.sql
\i objects/functions.sql
\i objects/procedures.sql
\i objects/triggers.sql

\i transport/create.sql
\i transport/insert_vehicle_types.sql
\i transport/insert_vehicles.sql
\i transport/insert_drivers.sql
\i transport/views.sql
\i transport/functions.sql
\i transport/procedures.sql
\i transport/triggers.sql

\i products/create.sql
\i products/insert_categories.sql
\i products/insert_products.sql
\i products/insert_inventories.sql
\i products/views.sql
\i products/functions.sql
\i products/procedures.sql
\i products/triggers.sql

\i orders/create.sql
\i orders/insert_orders.sql
\i orders/insert_order_items.sql
\i orders/views.sql
\i orders/functions.sql
\i orders/procedures.sql
\i orders/triggers.sql

\i shipments/create.sql
\i shipments/insert_shipments.sql
\i shipments/insert_route_points.sql
\i shipments/insert_trackings.sql
\i shipments/update_orders.sql
\i shipments/views.sql
\i shipments/functions.sql
\i shipments/procedures.sql
\i shipments/triggers.sql

\i efficiency/create.sql
\i efficiency/insert_shipment_performance.sql
\i efficiency/insert_delivery_results.sql
\i efficiency/views.sql
\i efficiency/functions.sql
\i efficiency/procedures.sql

\i indexes.sql
\i users.sql