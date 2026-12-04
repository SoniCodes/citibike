-- Runs once, the first time Postgres starts with an empty data volume, inside the citibike database.
-- No passwords in this file: set them afterwards with \password in psql.

-- The analyst's login. Its password is set separately.
CREATE ROLE analyst LOGIN;

-- raw: data the loaders write. The analyst can read it but not change it.
CREATE SCHEMA raw;
GRANT USAGE ON SCHEMA raw TO analyst;
ALTER DEFAULT PRIVILEGES IN SCHEMA raw GRANT SELECT ON TABLES TO analyst;

-- One sandbox each, for experiments.
CREATE SCHEMA sandbox_analyst AUTHORIZATION analyst;
CREATE SCHEMA sandbox_vraj;

-- New tables the analyst makes land in the sandbox; raw tables are found without typing "raw.".
ALTER ROLE analyst SET search_path = sandbox_analyst, raw;

-- Only the analyst (and the admin) can connect to citibike. Nobody else gets into Metabase's own database.
REVOKE CONNECT ON DATABASE citibike FROM PUBLIC;
GRANT CONNECT ON DATABASE citibike TO analyst;
REVOKE CONNECT ON DATABASE metabase FROM PUBLIC;
