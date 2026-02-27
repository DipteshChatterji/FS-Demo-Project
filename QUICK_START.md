# Quick Start Guide - Windows

## Step 1: Install PostgreSQL (if not installed)

1. Download PostgreSQL: https://www.postgresql.org/download/windows/
2. Run the installer
3. **Remember your postgres user password** (you'll need it!)
4. Complete the installation

## Step 2: Set Up Database

### Option A: Use pgAdmin (Recommended for Beginners)

1. Open **pgAdmin** from Start Menu
2. Enter your postgres password when prompted
3. In the left panel, right-click **"Databases"** → **Create** → **Database**
   - Database name: `goodmorning_db`
   - Click **Save**
4. In the left panel, expand **"Databases"** → **"goodmorning_db"**
5. Right-click **"goodmorning_db"** → **Query Tool**
6. Open the file `database\setup-complete.sql` in Notepad
7. Copy **ONLY the table creation part** (lines starting from `CREATE TABLE`)
8. Paste into Query Tool and click **Execute** (or press F5)

### Option B: Use PowerShell Script

1. Open PowerShell in the project folder
2. Run:
   ```powershell
   .\setup-database.ps1
   ```
3. Enter your postgres password when prompted
4. The script will automatically set up everything

### Option C: Manual Command Line

1. Find PostgreSQL installation (usually `C:\Program Files\PostgreSQL\15\bin` or similar)
2. Open PowerShell and run:
   ```powershell
   # Replace 15 with your PostgreSQL version
   cd "C:\Program Files\PostgreSQL\15\bin"
   
   # Create database
   .\createdb.exe -U postgres goodmorning_db
   
   # Create table (go back to project folder first)
   cd E:\Project
   & "C:\Program Files\PostgreSQL\15\bin\psql.exe" -U postgres -d goodmorning_db -f database\schema.sql
   ```

## Step 3: Configure Backend

1. Go to `backend` folder
2. Copy `env.example` and rename it to `.env`
3. Open `.env` and update:
   ```env
   PORT=3001
   DB_USER=postgres
   DB_HOST=localhost
   DB_NAME=goodmorning_db
   DB_PASSWORD=your_postgres_password_here
   DB_PORT=5432
   ```

## Step 4: Install and Run

### Backend:
```powershell
cd backend
npm install
npm start
```

### Frontend (new terminal):
```powershell
cd frontend
npm install
npm start
```

### Mobile App (new terminal):
```powershell
cd mobile
flutter pub get
flutter run
```

## Verify Everything Works

1. Backend should show: "Connected to PostgreSQL database"
2. Frontend opens at http://localhost:3000
3. Fill the form and submit
4. Check backend console - should show success message
5. In pgAdmin, run: `SELECT * FROM submissions;` to see your data

## Troubleshooting

**"psql is not recognized"**
- Use pgAdmin GUI instead (Option A above)
- Or add PostgreSQL to PATH (see WINDOWS_SETUP.md)

**"Connection refused" or "password authentication failed"**
- Check PostgreSQL service is running (Services app → PostgreSQL)
- Verify password in `.env` file is correct

**"Database does not exist"**
- Make sure you created `goodmorning_db` first
- Check spelling in `.env` file


