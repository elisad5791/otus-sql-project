-- добавить клиента
CREATE OR REPLACE PROCEDURE add_new_client(
    p_name VARCHAR(100),
    p_contact_person VARCHAR(50),
    p_phone VARCHAR(20),
    p_email VARCHAR(50),
    p_country VARCHAR(50),
    p_city VARCHAR(50),
    p_postal_code VARCHAR(20),
    p_address_text JSONB,
    p_coords POINT
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_id INTEGER;
BEGIN
    INSERT INTO addresses(country, city, postal_code, address_text, coords)
    VALUES (p_country, p_city, p_postal_code, p_address_text, p_coords)
    RETURNING address_id INTO new_id;

    INSERT INTO customers(name, contact_person, phone, email, address_id)
    VALUES (p_name, p_contact_person, p_phone, p_email, new_id);
    
    RAISE NOTICE 'Клиент успешно добавлен';
END;
$$;

-- добавить склад
CREATE OR REPLACE PROCEDURE add_new_warehouse(
    p_name VARCHAR(100),
    p_capacity_m2 NUMERIC,
    p_current_occupancy_m2 NUMERIC,
    p_country VARCHAR(50),
    p_city VARCHAR(50),
    p_postal_code VARCHAR(20),
    p_address_text JSONB,
    p_coords POINT
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_id INTEGER;
BEGIN
    INSERT INTO addresses(country, city, postal_code, address_text, coords)
    VALUES (p_country, p_city, p_postal_code, p_address_text, p_coords)
    RETURNING address_id INTO new_id;

    INSERT INTO warehouses(name, capacity_m2, current_occupancy_m2, address_id)
    VALUES (p_name, p_capacity_m2, p_current_occupancy_m2, new_id);
    
    RAISE NOTICE 'Склад успешно добавлен';
END;
$$;