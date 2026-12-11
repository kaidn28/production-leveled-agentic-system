\set ON_ERROR_STOP on
\getenv app_password app_password
\getenv ai_password ai_password

-- Schemas from psql variables
CREATE SCHEMA IF NOT EXISTS :"app_schema";
CREATE SCHEMA IF NOT EXISTS :"aii_schema";
CREATE SCHEMA IF NOT EXISTS :"chpt_schema";

-- Create or update runtime roles from psql variables (-v)
SELECT format(
    'CREATE ROLE %I LOGIN PASSWORD %L',
    :'app_user',
    :'app_password'
)
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = :'app_user')
\gexec

SELECT format(
    'ALTER ROLE %I WITH LOGIN PASSWORD %L',
    :'app_user',
    :'app_password'
)
\gexec

SELECT format(
    'CREATE ROLE %I LOGIN PASSWORD %L',
    :'ai_user',
    :'ai_password'
)
WHERE NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = :'ai_user')
\gexec

SELECT format(
    'ALTER ROLE %I WITH LOGIN PASSWORD %L',
    :'ai_user',
    :'ai_password'
)
\gexec

-- Set search_path dynamically using %I identifiers
SELECT format(
    'ALTER ROLE %I SET search_path TO %I, %I, public',
    :'ai_user',
    :'aii_schema',
    :'chpt_schema'
)
\gexec

SELECT format(
    'ALTER ROLE %I SET search_path TO %I, public',
    :'app_user',
    :'app_schema'
)
\gexec

-- Database & schema usage
GRANT CONNECT ON DATABASE :"db_name" TO :"app_user", :"ai_user";

GRANT USAGE ON SCHEMA public TO :"app_user", :"ai_user";
GRANT USAGE ON SCHEMA :"app_schema" TO :"app_user";
GRANT USAGE ON SCHEMA :"aii_schema" TO :"ai_user";
GRANT USAGE ON SCHEMA :"chpt_schema" TO :"ai_user";
GRANT CREATE ON SCHEMA :"chpt_schema" TO :"ai_user";