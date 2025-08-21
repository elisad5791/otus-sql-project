CREATE  TABLE addresses ( 
	address_id           serial  NOT NULL  ,
	country              varchar(50)  NOT NULL  ,
	city                 varchar(50)  NOT NULL  ,
	postal_code          varchar(20)    ,
	address_text         jsonb  NOT NULL  ,
	coords               point  NOT NULL  ,
	CONSTRAINT addresses_pkey PRIMARY KEY ( address_id )
 );

CREATE  TABLE warehouses ( 
	warehouse_id         serial  NOT NULL  ,
	address_id           integer  NOT NULL  ,
	name                 varchar(100)  NOT NULL  ,
	capacity_m2             numeric  NOT NULL,
	current_occupancy_m2    numeric  NOT NULL,
	CONSTRAINT warehouses_pkey PRIMARY KEY ( warehouse_id ),
	CONSTRAINT warehouses_address_id_key UNIQUE ( address_id ) ,
	CONSTRAINT warehouses_address_id_fkey FOREIGN KEY ( address_id ) REFERENCES addresses( address_id )
 );

CREATE  TABLE customers ( 
	customer_id          serial  NOT NULL  ,
	name                 varchar(100)  NOT NULL  ,
	contact_person       varchar(50)  NOT NULL  ,
	phone                varchar(20)  NOT NULL  ,
	email                varchar(50)  NOT NULL  ,
	address_id           integer  NOT NULL  ,
	CONSTRAINT customers_pkey PRIMARY KEY ( customer_id ),
	CONSTRAINT unq_customers UNIQUE ( address_id ) ,
	CONSTRAINT customers_address_id_fkey FOREIGN KEY ( address_id ) REFERENCES addresses( address_id )
 );