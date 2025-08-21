CREATE  TABLE orders ( 
	order_id             serial  NOT NULL  ,
	customer_id          integer  NOT NULL  ,
	shipment_id          integer    ,
	warehouse_id         integer    ,
	order_date           date DEFAULT CURRENT_DATE   ,
	total_weight         numeric    ,
	total_volume         numeric    ,
	priority             varchar(20) DEFAULT 'medium'::character varying   ,
	status               varchar(20) DEFAULT 'waiting'::character varying   ,
	CONSTRAINT orders_pkey PRIMARY KEY ( order_id ),
	CONSTRAINT orders_warehouse_id_fkey FOREIGN KEY ( warehouse_id ) REFERENCES warehouses( warehouse_id ),
	CONSTRAINT orders_customer_id_fkey FOREIGN KEY ( customer_id ) REFERENCES customers( customer_id )
 );

CREATE  TABLE order_items ( 
	item_id              serial  NOT NULL  ,
	order_id             integer  NOT NULL  ,
	product_id           integer  NOT NULL  ,
	quantity             smallint  NOT NULL  ,
	unit_price           integer  NOT NULL  ,
	CONSTRAINT order_items_pkey PRIMARY KEY ( item_id ),
	CONSTRAINT order_items_product_id_fkey FOREIGN KEY ( product_id ) REFERENCES products( product_id ),
	CONSTRAINT order_items_order_id_fkey FOREIGN KEY ( order_id ) REFERENCES orders( order_id )
 );

