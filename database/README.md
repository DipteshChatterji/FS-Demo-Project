# PostgreSQL Database Setup

## Prerequisites
- PostgreSQL installed on your local computer
- PostgreSQL service running

## Setup Steps

### 1. Install PostgreSQL (if not already installed)
- Download from: https://www.postgresql.org/download/
- Follow installation wizard
- Remember your postgres user password

### 2. Create Database

Open PostgreSQL command line (psql) or pgAdmin and run:

```sql
CREATE DATABASE goodmorning_db;
```

### 3. Create Table

Connect to the database and run the schema.sql file:

```bash
psql -U postgres -d goodmorning_db -f schema.sql
```

Or manually in psql:
```sql
\c goodmorning_db;
\i schema.sql
```

### 4. Configure Backend

Copy `.env.example` to `.env` in the backend folder and update with your database credentials:

```env
PORT=3001
DB_USER=postgres
DB_HOST=localhost
DB_NAME=goodmorning_db
DB_PASSWORD=your_password_here
DB_PORT=5432
```

### 5. Test Connection

Start the backend server and check if it connects successfully.

## Video Recording Instructions

To create a video showing the database setup:

1. Open PostgreSQL pgAdmin or command line
2. Show the database creation process
3. Show the table creation
4. Show a sample query to verify the table structure
5. Show the backend connecting to the database
6. Show a test submission being saved

## Useful Commands

```sql
-- View all submissions
SELECT * FROM submissions ORDER BY created_at DESC;

-- Count submissions
SELECT COUNT(*) FROM submissions;

-- View table structure
\d submissions

-- Delete all submissions (for testing)
DELETE FROM submissions;
```


