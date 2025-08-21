REVOKE CREATE ON SCHEMA public FROM PUBLIC;

-- администратор (есть все права на базу logistics)
CREATE USER logistics_admin WITH PASSWORD 'logistics_admin';
GRANT CREATE ON SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON DATABASE logistics TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA public TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL PROCEDURES IN SCHEMA public TO logistics_admin;
ALTER SCHEMA public OWNER TO logistics_admin;

-- старший менеджер (может просматривать все данные, не может ничего изменять)
CREATE ROLE logistics_readonly NOLOGIN;
GRANT CONNECT ON DATABASE logistics TO logistics_readonly;
GRANT USAGE ON SCHEMA public TO logistics_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO logistics_readonly;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO logistics_readonly;

CREATE USER logistics_senior_manager WITH PASSWORD 'logistics_senior_manager';
GRANT logistics_readonly TO logistics_senior_manager;

-- младший менеджер (может только просматривать представления)
CREATE ROLE logistics_views_only NOLOGIN;
GRANT CONNECT ON DATABASE logistics TO logistics_views_only;
GRANT USAGE ON SCHEMA public TO logistics_views_only;

CREATE OR REPLACE FUNCTION grant_select_views(f_schema TEXT, f_role TEXT)
RETURNS void AS
$$
DECLARE
    rec RECORD;
BEGIN
    FOR rec IN SELECT viewname FROM pg_views WHERE schemaname = f_schema
    LOOP
        EXECUTE format('GRANT SELECT ON %I.%I TO %I', f_schema, rec.viewname, f_role);
    END LOOP;
END;
$$ LANGUAGE plpgsql;

SELECT grant_select_views('public', 'logistics_views_only');

CREATE USER logistics_junior_manager WITH PASSWORD 'logistics_junior_manager';
GRANT logistics_views_only TO logistics_junior_manager;