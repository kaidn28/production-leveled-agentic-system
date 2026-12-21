-- roles.sql (with role inheritance)

-- 1. Login roles
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'ai_user') THEN
        CREATE ROLE ai_user LOGIN PASSWORD 'change_me_ai_user';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_user') THEN
        CREATE ROLE app_user LOGIN PASSWORD 'change_me_app_user';
    END IF;
END
$$;

-- 2. Schemas
CREATE SCHEMA IF NOT EXISTS app;
CREATE SCHEMA IF NOT EXISTS aii;
CREATE SCHEMA IF NOT EXISTS chpt;

-- 3. Group roles (no LOGIN) for schema-level inheritance
CREATE ROLE schema_app_rw NOLOGIN;
CREATE ROLE schema_aii_rw NOLOGIN;
CREATE ROLE schema_chpt_rw NOLOGIN;

-- 4. Grant privileges once per group role
GRANT USAGE, CREATE ON SCHEMA app  TO schema_app_rw;
GRANT USAGE, CREATE ON SCHEMA aii  TO schema_aii_rw;
GRANT USAGE, CREATE ON SCHEMA chpt TO schema_chpt_rw;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app  TO schema_app_rw;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA aii  TO schema_aii_rw;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA chpt TO schema_chpt_rw;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app  TO schema_app_rw;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA aii  TO schema_aii_rw;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA chpt TO schema_chpt_rw;

-- 5. Inherit groups into login users
GRANT schema_aii_rw, schema_chpt_rw TO ai_user;
GRANT schema_app_rw, schema_chpt_rw TO app_user;

-- 6. Create vector extension
CREATE VECTOR EXTENSION;