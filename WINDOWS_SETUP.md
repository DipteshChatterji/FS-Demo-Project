# Windows Setup Guide for PostgreSQL

## Finding PostgreSQL Installation

PostgreSQL is likely installed but `psql` is not in your PATH. Here are ways to find and use it:

### Method 1: Find PostgreSQL Installation Path

Common installation paths:
- `C:\Program Files\PostgreSQL\15\bin\` (or version 14, 16, etc.)
- `C:\Program Files (x86)\PostgreSQL\15\bin\`

### Method 2: Use Full Path to psql

Replace `15` with your PostgreSQL version:

```powershell
# Check if PostgreSQL is installed
& "C:\Program Files\PostgreSQL\15\bin\psql.exe" --version

# If that works, use full path for commands
& "C:\Program Files\PostgreSQL\15\bin\psql.exe" -U postgres -c "CREATE DATABASE goodmorning_db;"
```

### Method 3: Add PostgreSQL to PATH (Recommended)

1. Find your PostgreSQL installation folder (usually `C:\Program Files\PostgreSQL\15\bin`)
2. Add it to PATH:
   - Press `Win + X` → System → Advanced system settings
   - Click "Environment Variables"
   - Under "System variables", find "Path" and click "Edit"
   - Click "New" and add: `C:\Program Files\PostgreSQL\15\bin` (replace 15 with your version)
   - Click OK on all dialogs
   - **Restart PowerShell/Command Prompt**

3. Verify:
   ```powershell
   psql --version
   ```

### Method 4: Use pgAdmin (GUI - Easiest)

1. Open **pgAdmin** (should be in Start Menu)
2. Connect to PostgreSQL server (enter your postgres password)
3. Right-click on "Databases" → Create → Database
   - Name: `goodmorning_db`
   - Click Save
4. Right-click on `goodmorning_db` → Query Tool
5. Copy and paste the contents of `database/schema.sql`
6. Click Execute (F5)

## Quick Setup Script

Save this as `setup-database.ps1` and run it (adjust the PostgreSQL path):

```powershell
# Adjust this path to match your PostgreSQL installation
$pgPath = "C:\Program Files\PostgreSQL\15\bin"

# Set PostgreSQL password (you'll be prompted)
$env:PGPASSWORD = Read-Host "Enter PostgreSQL password for user 'postgres'" -AsSecureString | ConvertFrom-SecureString -AsPlainText

# Create database
& "$pgPath\createdb.exe" -U postgres goodmorning_db

# Run schema
& "$pgPath\psql.exe" -U postgres -d goodmorning_db -f "database\schema.sql"

Write-Host "Database setup complete!" -ForegroundColor Green
```

## Alternative: SQL Script for pgAdmin

If using pgAdmin, you can run this in Query Tool:

```sql
-- Create database (run this in default postgres database first)
CREATE DATABASE goodmorning_db;

-- Then connect to goodmorning_db and run:
CREATE TABLE IF NOT EXISTS submissions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_submissions_email ON submissions(email);
CREATE INDEX IF NOT EXISTS idx_submissions_created_at ON submissions(created_at);
```


