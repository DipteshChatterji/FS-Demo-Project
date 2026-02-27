# Direct Database Setup Script for E:\Program Files\PostgreSQL
# This script uses the PostgreSQL installation at E:\Program Files\PostgreSQL

Write-Host "=== PostgreSQL Database Setup ===" -ForegroundColor Cyan
Write-Host "Using PostgreSQL at: E:\Program Files\PostgreSQL" -ForegroundColor Yellow
Write-Host ""

# Check for PostgreSQL installation
$pgBasePath = "E:\Program Files\PostgreSQL"
$psqlPath = Join-Path $pgBasePath "bin"

# First, try direct bin path (for installations without version folders)
if (Test-Path "$psqlPath\psql.exe") {
    Write-Host "Found PostgreSQL at: $psqlPath" -ForegroundColor Green
} else {
    # Try to find version-specific folders
    $versions = Get-ChildItem $pgBasePath -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d+$' } | Sort-Object Name -Descending
    
    if ($versions) {
        $latestVersion = $versions[0].Name
        $psqlPath = Join-Path $pgBasePath "$latestVersion\bin"
        
        if (Test-Path "$psqlPath\psql.exe") {
            Write-Host "Found PostgreSQL version: $latestVersion" -ForegroundColor Green
            Write-Host "Using path: $psqlPath" -ForegroundColor Green
        } else {
            Write-Host "Error: psql.exe not found at $psqlPath" -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host "Error: Could not find psql.exe in $psqlPath" -ForegroundColor Red
        Write-Host "Please verify PostgreSQL is installed at: $pgBasePath" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host ""

# Get PostgreSQL password
$securePassword = Read-Host "Enter PostgreSQL password for user 'postgres'" -AsSecureString
$password = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
)

# Set environment variable for PostgreSQL
$env:PGPASSWORD = $password

Write-Host ""
Write-Host "Creating database 'goodmorning_db'..." -ForegroundColor Cyan

# Create database
$createDbResult = & "$psqlPath\createdb.exe" -U postgres goodmorning_db 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "Database created successfully!" -ForegroundColor Green
} elseif ($createDbResult -match "already exists") {
    Write-Host "Database already exists, continuing..." -ForegroundColor Yellow
} else {
    Write-Host "Error creating database: $createDbResult" -ForegroundColor Red
    Write-Host "Exit code: $LASTEXITCODE" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Creating table and indexes..." -ForegroundColor Cyan

# Get the script directory
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$schemaFile = Join-Path $scriptDir "database\schema.sql"

if (-not (Test-Path $schemaFile)) {
    Write-Host "Error: schema.sql not found at $schemaFile" -ForegroundColor Red
    exit 1
}

# Run schema
$schemaResult = & "$psqlPath\psql.exe" -U postgres -d goodmorning_db -f $schemaFile 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "Table and indexes created successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "=== Setup Complete! ===" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can now:" -ForegroundColor Cyan
    Write-Host "1. Start the backend: cd backend; npm start" -ForegroundColor Gray
    Write-Host "2. Start the frontend: cd frontend; npm start" -ForegroundColor Gray
    Write-Host "3. Run the mobile app: cd mobile; flutter run" -ForegroundColor Gray
    Write-Host ""
    Write-Host "To verify, you can run:" -ForegroundColor Cyan
    Write-Host "& '$psqlPath\psql.exe' -U postgres -d goodmorning_db -c 'SELECT * FROM submissions;'" -ForegroundColor Gray
} else {
    Write-Host "Error running schema: $schemaResult" -ForegroundColor Red
    Write-Host "Exit code: $LASTEXITCODE" -ForegroundColor Red
    exit 1
}

# Clear password from environment
Remove-Item Env:\PGPASSWORD

