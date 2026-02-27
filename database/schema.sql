-- Good Morning Database Schema
-- Run this script to create the database and table

-- Create database (run this as superuser)
-- CREATE DATABASE goodmorning_db;

-- Connect to the database
-- \c goodmorning_db;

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

-- Sample query to view all submissions
-- SELECT * FROM submissions ORDER BY created_at DESC;


