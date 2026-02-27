# PostgreSQL Database Setup Script for Windows
# This script helps set up the goodmorning_db database

Write-Host "=== PostgreSQL Database Setup ===" -ForegroundColor Cyan
Write-Host ""

# Common PostgreSQL installation paths
$possiblePaths = @(
    "E:\Program Files\PostgreSQL\bin",  # Direct installation (no version folder)
    "E:\Program Files\PostgreSQL\16\bin",
    "E:\Program Files\PostgreSQL\15\bin",
    "E:\Program Files\PostgreSQL\14\bin",
    "E:\Program Files\PostgreSQL\13\bin",
    "C:\Program Files\PostgreSQL\bin",  # Direct installation (no version folder)
    "C:\Program Files\PostgreSQL\16\bin",
    "C:\Program Files\PostgreSQL\15\bin",
    "C:\Program Files\PostgreSQL\14\bin",
    "C:\Program Files (x86)\PostgreSQL\16\bin",
    "C:\Program Files (x86)\PostgreSQL\15\bin",
    "C:\Program Files (x86)\PostgreSQL\14\bin"
)

$psqlPath = $null

# Try to find psql
foreach ($path in $possiblePaths) {
    if (Test-Path "$path\psql.exe") {
        $psqlPath = $path
        Write-Host "Found PostgreSQL at: $path" -ForegroundColor Green
        break
    }
}

if (-not $psqlPath) {
    Write-Host "PostgreSQL not found in common locations." -ForegroundColor Yellow
    Write-Host "Please enter the path to PostgreSQL bin folder:" -ForegroundColor Yellow
    Write-Host "Example: C:\Program Files\PostgreSQL\15\bin" -ForegroundColor Gray
    $customPath = Read-Host "Path"
    
    if (Test-Path "$customPath\psql.exe") {
        $psqlPath = $customPath
    } else {
        Write-Host "Error: psql.exe not found at that path!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Alternative: Use pgAdmin GUI:" -ForegroundColor Yellow
        Write-Host "1. Open pgAdmin" -ForegroundColor Gray
        Write-Host "2. Create database 'goodmorning_db'" -ForegroundColor Gray
        Write-Host "3. Open Query Tool and run database/schema.sql" -ForegroundColor Gray
        exit 1
    }
}

# Get PostgreSQL password
Write-Host ""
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
    Write-Host "1. Start the backend: cd backend && npm start" -ForegroundColor Gray
    Write-Host "2. Start the frontend: cd frontend && npm start" -ForegroundColor Gray
    Write-Host "3. Run the mobile app: cd mobile && flutter run" -ForegroundColor Gray
} else {
    Write-Host "Error running schema: $schemaResult" -ForegroundColor Red
    exit 1
}

# Clear password from environment
Remove-Item Env:\PGPASSWORD

