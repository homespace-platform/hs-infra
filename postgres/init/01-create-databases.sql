-- Chạy một lần khi volume Postgres còn trống (docker-entrypoint-initdb.d).
-- Keycloak uses the "keycloak" database (POSTGRES_DB).
-- Core and Payment use separate databases on this server.

CREATE DATABASE homespace_core;
GRANT ALL PRIVILEGES ON DATABASE homespace_core TO CURRENT_USER;

CREATE DATABASE homespace_payment;
GRANT ALL PRIVILEGES ON DATABASE homespace_payment TO CURRENT_USER;
