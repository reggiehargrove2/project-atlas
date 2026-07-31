-- ============================================
-- Project Atlas
-- Phase 1: Environment Setup
-- ============================================

-- Confirm the active PostgreSQL database.
SELECT current_database();

-- Confirm the active PostgreSQL user.
SELECT current_user;

-- Confirm the PostgreSQL version.
SELECT version();

-- Confirm the active schema.
SELECT current_schema();

-- List tables currently available in the public schema.
SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;