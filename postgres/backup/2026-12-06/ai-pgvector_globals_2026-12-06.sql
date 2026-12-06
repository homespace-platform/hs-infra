--
-- PostgreSQL database cluster dump
--

-- Started on 2026-12-06 04:10:31 UTC

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE homespace;
ALTER ROLE homespace WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:t9+fYFInVorKlOaIoAK1Nw==$axpFbDhjbRb1wN8LSAAVpn7/LsXVaBhJ1sEYFbqDMwE=:1SqYBgEnwxc8zbLVm/AZ0ezjdwhIll6A0g3VlCuV4W8=';

--
-- User Configurations
--








-- Completed on 2026-12-06 04:10:31 UTC

--
-- PostgreSQL database cluster dump complete
--

