-- Needs: PostgreSQL 14+. Run as a superuser.
-- One database user per app, each with its own random password.
-- Generate passwords with: openssl rand -base64 32
-- Put them in your secrets manager, never in this file or in git.

CREATE ROLE app_one LOGIN PASSWORD 'REPLACE_WITH_GENERATED_PASSWORD';
CREATE DATABASE app_one OWNER app_one;
REVOKE CONNECT ON DATABASE app_one FROM PUBLIC;

CREATE ROLE app_two LOGIN PASSWORD 'REPLACE_WITH_GENERATED_PASSWORD';
CREATE DATABASE app_two OWNER app_two;
REVOKE CONNECT ON DATABASE app_two FROM PUBLIC;
