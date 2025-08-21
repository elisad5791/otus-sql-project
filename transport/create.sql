CREATE  TABLE drivers ( 
	driver_id            serial  NOT NULL  ,
	name                 varchar(100)  NOT NULL  ,
	phone                varchar(20)  NOT NULL  ,
	status               varchar(20)  NOT NULL  ,
	details              jsonb  NOT NULL  ,
	CONSTRAINT drivers_pkey PRIMARY KEY ( driver_id )
 );

CREATE  TABLE vehicle_types ( 
	vehicle_type_id      serial  NOT NULL  ,
	name                 varchar(50)  NOT NULL  ,
	description          varchar(300)    ,
	min_capacity_kg      numeric    ,
	max_capacity_kg      numeric    ,
	min_capacity_m3      numeric    ,
	max_capacity_m3      numeric    ,
	CONSTRAINT vehicle_types_pkey PRIMARY KEY ( vehicle_type_id )
 );

CREATE  TABLE vehicles ( 
	vehicle_id           serial  NOT NULL  ,
	model                varchar(50)  NOT NULL  ,
	vehicle_type_id      integer  NOT NULL  ,
	capacity_kg          numeric    ,
	capacity_m3          numeric    ,
	status               varchar(20)  NOT NULL  ,
	details              jsonb  NOT NULL  ,
	CONSTRAINT vehicles_pkey PRIMARY KEY ( vehicle_id ),
	CONSTRAINT vehicles_vehicle_type_id_fkey FOREIGN KEY ( vehicle_type_id ) REFERENCES vehicle_types( vehicle_type_id )   NOT VALID
 );
