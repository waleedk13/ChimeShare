-- ChimeShare Database Initialization Script
-- This script sets up the initial database structure and permissions

-- Create additional databases for testing if needed
-- CREATE DATABASE chimeshare_test;

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE chimeshare_dev TO chimeshare;

-- Create extensions that might be needed
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Set default timezone
ALTER DATABASE chimeshare_dev SET timezone TO 'UTC';

-- Log the initialization
SELECT 'ChimeShare database initialization completed' AS status;