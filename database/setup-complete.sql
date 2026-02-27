-- Complete Database Setup Script
-- Use this in pgAdmin Query Tool
-- Step 1: Run this in the default 'postgres' database to create the database

CREATE DATABASE goodmorning_db;

-- Step 2: Connect to 'goodmorning_db' database (right-click -> Query Tool)
-- Step 3: Run the commands below:

-- Create submissions table
CREATE TABLE IF NOT EXISTS submissions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on email for faster lookups
CREATE INDEX IF NOT EXISTS idx_submissions_email ON submissions(email);

-- Create index on created_at for sorting
CREATE INDEX IF NOT EXISTS idx_submissions_created_at ON submissions(created_at);

-- Verify table was created
SELECT * FROM information_schema.tables WHERE table_name = 'submissions';


