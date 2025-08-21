CREATE  TABLE delivery_results ( 
	delivery_id            serial  NOT NULL  ,
	order_id               integer  NOT NULL  ,
	expected_delivery_time timestamp  NOT NULL  ,
	actual_delivery_time   timestamp  NOT NULL,
	client_rating          decimal(3,1) NOT NULL,
	CONSTRAINT delivery_results_pkey PRIMARY KEY ( delivery_id ),
    CONSTRAINT delivery_results_order_id_fkey FOREIGN KEY ( order_id ) REFERENCES orders( order_id )
 );

CREATE  TABLE shipment_performance ( 
	performance_id      serial  NOT NULL  ,
	shipment_id         integer  NOT NULL  ,
	ontime_score        decimal(3,1) NOT NULL,
	fuel_consumption    decimal(4,1) NOT NULL,
	vehicle_utilization smallint NOT NULL,
	CONSTRAINT shipment_performance_pkey PRIMARY KEY ( performance_id ),
    CONSTRAINT shipment_performance_shipment_id_fkey FOREIGN KEY ( shipment_id ) REFERENCES shipments( shipment_id )
 );