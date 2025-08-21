CREATE  TABLE shipments ( 
	shipment_id           serial  NOT NULL  ,
	vehicle_id            integer  NOT NULL  ,
	driver_id             integer  NOT NULL  ,
	warehouse_id          integer  NOT NULL  ,
	departure_time        timestamp  NOT NULL  ,
	expected_arrival_time timestamp  NOT NULL  ,
	actual_arrival_time   timestamp  ,
	status               varchar DEFAULT 'plan'::character varying   ,
	CONSTRAINT shipments_pkey PRIMARY KEY ( shipment_id ),
    CONSTRAINT shipments_vehicle_id_fkey FOREIGN KEY ( vehicle_id ) REFERENCES vehicles( vehicle_id ),
    CONSTRAINT shipments_driver_id_fkey FOREIGN KEY ( driver_id ) REFERENCES drivers( driver_id ),
    CONSTRAINT shipments_warehouse_id_fkey FOREIGN KEY ( warehouse_id ) REFERENCES warehouses( warehouse_id )
 );

CREATE  TABLE trackings ( 
	tracking_id          serial  NOT NULL  ,
	shipment_id          integer  NOT NULL  ,
	point_time           timestamp  NOT NULL  ,
	point_coords         point  NOT NULL  ,
	CONSTRAINT trackings_pkey PRIMARY KEY ( tracking_id ),
	CONSTRAINT trackings_shipment_id_fkey FOREIGN KEY ( shipment_id ) REFERENCES shipments( shipment_id )
 );

CREATE  TABLE route_points ( 
	point_id             serial  NOT NULL  ,
	shipment_id          integer  NOT NULL  ,
	order_id             integer  NOT NULL  ,
	point_number         smallint  NOT NULL  ,
	CONSTRAINT route_points_pkey PRIMARY KEY ( point_id ),
	CONSTRAINT route_points_shipment_id_fkey FOREIGN KEY ( shipment_id ) REFERENCES shipments( shipment_id )
 );

 ALTER TABLE IF EXISTS orders
    ADD CONSTRAINT orders_shipment_id_fkey FOREIGN KEY (shipment_id)
    REFERENCES shipments (shipment_id) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION;

