
-- ============================================
-- CLEVELAND CLINICS PROJECT
-- Create Database Schemas
-- ============================================

-- Schema for initial data loading and investigation
CREATE SCHEMA IF NOT EXISTS staging;

-- Schema for validated hospital data
CREATE SCHEMA IF NOT EXISTS hospital;


-- Verify schema creation
SELECT
    schema_name
FROM information_schema.schemata
WHERE schema_name IN ('staging', 'hospital')
ORDER BY schema_name;

