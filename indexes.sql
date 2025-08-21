CREATE INDEX orders_status_idx ON orders(status);  
CREATE INDEX orders_order_date_idx ON orders(order_date);  
CREATE INDEX orders_shipment_id_idx ON orders(shipment_id);
CREATE INDEX order_items_order_id_idx ON order_items(order_id);
CREATE INDEX shipments_departure_time_idx ON shipments(departure_time);  
CREATE INDEX shipments_status_idx ON shipments(status);
CREATE INDEX route_points_shipment_id_idx ON route_points(shipment_id);
CREATE INDEX trackings_shipment_id_idx ON trackings(shipment_id);