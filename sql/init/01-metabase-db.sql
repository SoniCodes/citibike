-- Runs once, the first time Postgres starts with an empty data volume.
-- Metabase keeps its own users and dashboards here, and it won't create this database itself.
CREATE DATABASE metabase;
