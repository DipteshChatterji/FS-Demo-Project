# Manual Database Setup for E:\Program Files\PostgreSQL

Since PostgreSQL is installed at `E:\Program Files\PostgreSQL`, here are the manual commands:

## Step 1: Find Your PostgreSQL Version

Open PowerShell and run:
```powershell
Get-ChildItem "E:\Program Files\PostgreSQL" -Directory
```

This will show folders like `15`, `16`, etc. (the version number).

## Step 2: Set Up Database (Replace `15` with your version)

```powershell
# Set your PostgreSQL version (change 15 to your version)
$pgVersion = "15"
$pgPath = "E:\Program Files\PostgreSQL\$pgVersion\bin"

# Enter your postgres password when prompted
$env:PGPASSWORD = Read-Host "Enter PostgreSQL password" -AsSecureString | ConvertFrom-SecureString -AsPlainText

# Create database
& "$pgPath\createdb.exe" -U postgres goodmorning_db

# Create table
& "$pgPath\psql.exe" -U postgres -d goodmorning_db -f database\schema.sql

# Verify
& "$pgPath\psql.exe" -U postgres -d goodmorning_db -c "SELECT * FROM submissions;"
```

## Step 3: Or Use the Automated Script

Just run:
```powershell
.\setup-database-direct.ps1
```

This script will automatically find your PostgreSQL version and set everything up!

## Alternative: Use pgAdmin

1. Open **pgAdmin** from Start Menu
2. Connect with your postgres password
3. Right-click **"Databases"** → **Create** → **Database**
   - Name: `goodmorning_db`
4. Right-click `goodmorning_db` → **Query Tool**
5. Copy and paste the SQL from `database\setup-complete.sql`
6. Click **Execute** (F5)


