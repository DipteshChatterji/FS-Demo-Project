# Complete Setup Guide

## Quick Start

### 1. Database Setup (PostgreSQL)

#### Windows:
1. Download PostgreSQL from https://www.postgresql.org/download/windows/
2. Run the installer and complete the setup
3. Remember your postgres user password
4. Open pgAdmin or psql command line

#### Create Database:
```sql
CREATE DATABASE goodmorning_db;
```

#### Create Table:
```bash
# Using psql command line
psql -U postgres -d goodmorning_db -f database/schema.sql
```

Or in pgAdmin:
1. Connect to PostgreSQL server
2. Right-click on "Databases" → Create → Database
3. Name it: `goodmorning_db`
4. Open Query Tool
5. Copy and paste contents of `database/schema.sql`
6. Execute

### 2. Backend Setup

```bash
cd backend
npm install
```

Create `.env` file in backend folder:
```env
PORT=3001
DB_USER=postgres
DB_HOST=localhost
DB_NAME=goodmorning_db
DB_PASSWORD=your_postgres_password
DB_PORT=5432
```

Start backend:
```bash
npm start
```

### 3. Frontend Setup

```bash
cd frontend
npm install
npm start
```

Frontend will open at http://localhost:3000

### 4. Mobile App Setup (Flutter)

#### Prerequisites:
- Install Flutter SDK: https://flutter.dev/docs/get-started/install
- Install Android Studio or Xcode

#### Setup:
```bash
cd mobile
flutter pub get
```

#### Run on Android:
```bash
flutter run
```

#### Run on iOS (Mac only):
```bash
flutter run
```

#### Important: API URL Configuration
- **Android Emulator**: Already configured to use `http://10.0.2.2:3001`
- **iOS Simulator**: Change to `http://localhost:3001` in `lib/main.dart`
- **Physical Device**: Use your computer's IP address (e.g., `http://192.168.1.100:3001`)

To find your computer's IP:
- Windows: `ipconfig` (look for IPv4 Address)
- Mac/Linux: `ifconfig` or `ip addr`

## Testing the Application

### 1. Test Backend API directly:
```bash
curl -X POST http://localhost:3001/api/submit \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"John Doe\",\"phone\":\"1234567890\",\"email\":\"john@example.com\"}"
```

### 2. Test Frontend:
- Open http://localhost:3000
- Fill in the form and submit
- Check backend console for confirmation

### 3. Test Database:
```sql
SELECT * FROM submissions ORDER BY created_at DESC;
```

### 4. Test Mobile App:
- Run on emulator/device
- Fill form and submit
- Verify data appears in database

## Video Recording Checklist

For the database setup video, include:

1. ✅ Show PostgreSQL installation/verification
2. ✅ Create database `goodmorning_db`
3. ✅ Run schema.sql to create table
4. ✅ Show table structure (`\d submissions`)
5. ✅ Start backend server
6. ✅ Show backend connecting to database
7. ✅ Submit form from frontend
8. ✅ Query database to show saved data
9. ✅ Show mobile app submitting data
10. ✅ Verify data in database again

## Troubleshooting

### Backend won't connect to database:
- Check PostgreSQL service is running
- Verify `.env` file has correct credentials
- Test connection: `psql -U postgres -d goodmorning_db`

### Frontend can't reach backend:
- Ensure backend is running on port 3001
- Check CORS settings in backend
- Verify no firewall blocking port 3001

### Mobile app can't connect:
- Ensure backend is running
- Check IP address is correct
- For Android emulator, use `10.0.2.2` not `localhost`
- Check network permissions in AndroidManifest.xml

### Database errors:
- Verify table exists: `\d submissions` in psql
- Check user permissions
- Ensure database exists: `\l` to list databases


