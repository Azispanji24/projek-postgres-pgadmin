-- ============================
-- CREATE ROLES DAN HAK AKSES
-- ============================

-- Buat role backend_dev
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'backend_dev') THEN
        CREATE ROLE backend_dev LOGIN PASSWORD '12345';
    END IF;
END$$;

-- Buat role bi_dev
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'bi_dev') THEN
        CREATE ROLE bi_dev LOGIN PASSWORD '12345';
    END IF;
END$$;

-- Buat role data_engineer
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'data_engineer') THEN
        CREATE ROLE data_engineer LOGIN PASSWORD '12345';
    END IF;
END$$;

-- ============================
-- GRANT HAK AKSES
-- ============================

-- Grant akses ke database postgres
GRANT CONNECT ON DATABASE postgres TO backend_dev, bi_dev, data_engineer;

-- Grant akses ke schema SALAM
GRANT USAGE ON SCHEMA SALAM TO backend_dev, bi_dev, data_engineer;

-- ============================
-- backend_dev: CRUD semua tabel
-- ============================
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA SALAM
TO backend_dev;

-- Supaya table baru otomatis diwariskan haknya juga
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;

-- ============================
-- bi_dev: hanya SELECT
-- ============================
GRANT SELECT
ON ALL TABLES IN SCHEMA SALAM
TO bi_dev;

ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT ON TABLES TO bi_dev;

-- ============================
-- data_engineer: CRUD + CREATE OBJECTS
-- ============================
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA SALAM
TO data_engineer;

GRANT CREATE ON SCHEMA SALAM TO data_engineer;

ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO data_engineer;
