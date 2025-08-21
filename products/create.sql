CREATE  TABLE categories ( 
	category_id          serial  NOT NULL  ,
	name                 varchar(50)  NOT NULL  ,
	CONSTRAINT categories_pkey PRIMARY KEY ( category_id )
 );

CREATE  TABLE products ( 
	product_id           serial  NOT NULL  ,
	name                 varchar(100)  NOT NULL  ,
	description          varchar(500)  NOT NULL  ,
	weight               numeric    ,
	volume               numeric    ,
	category_id          integer  NOT NULL  ,
	CONSTRAINT products_pkey PRIMARY KEY ( product_id ),
	CONSTRAINT products_category_id_fkey FOREIGN KEY ( category_id ) REFERENCES categories( category_id )
 );

CREATE  TABLE inventories ( 
	inventory_id         serial  NOT NULL  ,
	warehouse_id         integer  NOT NULL  ,
	product_id           integer  NOT NULL  ,
	quantity             integer  NOT NULL  ,
	last_restock_date    date  NOT NULL  ,
	CONSTRAINT inventories_pkey PRIMARY KEY ( inventory_id ),
	CONSTRAINT inventories_product_id_fkey FOREIGN KEY ( product_id ) REFERENCES products( product_id ),
	CONSTRAINT inventories_warehouset_id_fkey FOREIGN KEY ( warehouse_id ) REFERENCES warehouses( warehouse_id )
 );