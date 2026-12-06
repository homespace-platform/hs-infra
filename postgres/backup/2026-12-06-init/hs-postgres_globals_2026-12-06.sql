--
-- PostgreSQL database cluster dump
--

-- Started on 2026-12-06 04:06:56 UTC

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE homespace;
ALTER ROLE homespace WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:nVRNO8E8JAMQ/fpn/UcLqw==$Y4uRhOCF+OXMEC6kpUn2U8j/FDr9IV5rC4hLuFGdeQw=:uYH62E7mbJs/4irmxpE8+VnQxKtoacoBl+3kEv0qPW8=';

--
-- User Configurations
--








-- Completed on 2026-12-06 04:06:56 UTC

--
-- PostgreSQL database cluster dump complete
--

