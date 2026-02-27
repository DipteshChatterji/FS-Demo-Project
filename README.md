# Good Morning Full-Stack Application

A complete full-stack application with React frontend, Node.js backend, PostgreSQL database, and Flutter mobile app.

## Project Structure

```
Project/
├── frontend/          # React JS application
├── backend/           # Node.js REST API
├── database/          # PostgreSQL setup scripts
├── mobile/            # Flutter mobile application
└── README.md          # This file
```

## Frontend (React JS)

### Setup
```bash
cd frontend
npm install
npm start
```

The app will run on `http://localhost:3000`

### Features
- Beautiful "Good Morning" greeting page
- Form with name, phone number, and email fields
- Form validation
- Success/error messaging
- Modern, responsive UI

## Backend (Node.js REST API)

### Setup
```bash
cd backend
npm install
```

### Configure Database
1. Copy `.env.example` to `.env`
2. Update database credentials in `.env`:
```env
PORT=3001
DB_USER=postgres
DB_HOST=localhost
DB_NAME=goodmorning_db
DB_PASSWORD=your_password
DB_PORT=5432
```

### Run Server
```bash
npm start
# or for development with auto-reload
npm run dev
```

The API will run on `http://localhost:3001`

### API Endpoints
- `POST /api/submit` - Submit form data
- `GET /api/submissions` - Get all submissions (for testing)
- `GET /api/health` - Health check

## Database (PostgreSQL)

### Setup Instructions

1. **Install PostgreSQL** (if not installed)
   - Download from: https://www.postgresql.org/download/
   - Install and remember your postgres user password

2. **Windows Users - Choose One Method:**

   **Method A: Use PowerShell Script (Easiest)**
   ```powershell
   .\setup-database.ps1
   ```
   This script will automatically find PostgreSQL and set up the database.

   **Method B: Use pgAdmin (GUI)**
   - Open pgAdmin from Start Menu
   - Connect to PostgreSQL server
   - Right-click "Databases" → Create → Database
   - Name: `goodmorning_db`
   - Right-click `goodmorning_db` → Query Tool
   - Copy and paste contents of `database/setup-complete.sql`
   - Execute (F5)

   **Method C: Command Line (if psql is in PATH)**
   ```powershell
   # First, add PostgreSQL to PATH or use full path
   # Common path: C:\Program Files\PostgreSQL\15\bin
   psql -U postgres -c "CREATE DATABASE goodmorning_db;"
   psql -U postgres -d goodmorning_db -f database\schema.sql
   ```

3. **Linux/Mac Users:**
   ```bash
   psql -U postgres -c "CREATE DATABASE goodmorning_db;"
   psql -U postgres -d goodmorning_db -f database/schema.sql
   ```

4. **Verify Table Creation**
   ```sql
   \d submissions
   ```
   Or in pgAdmin: Expand `goodmorning_db` → Schemas → public → Tables

### Database Schema
- Table: `submissions`
- Columns:
  - `id` (SERIAL PRIMARY KEY)
  - `name` (VARCHAR(255))
  - `phone` (VARCHAR(20))
  - `email` (VARCHAR(255))
  - `created_at` (TIMESTAMP)

## Mobile App (Flutter)

### Prerequisites
- Flutter SDK installed
- Android Studio / Xcode for mobile development

### Setup
```bash
cd mobile
flutter pub get
flutter run
```

### Important Notes for Mobile
- For Android Emulator: Use `http://10.0.2.2:3001` (already configured)
- For iOS Simulator: Use `http://localhost:3001`
- For Physical Device: Use your computer's IP address (e.g., `http://192.168.1.100:3001`)

To update the API URL in the Flutter app, edit `lib/main.dart` and change:
```dart
Uri.parse('http://10.0.2.2:3001/api/submit')
```

## Running the Complete Application

1. **Start PostgreSQL** service
2. **Start Backend**: `cd backend && npm start`
3. **Start Frontend**: `cd frontend && npm start`
4. **Run Mobile App**: `cd mobile && flutter run`

## Testing

### Test Backend API
```bash
curl -X POST http://localhost:3001/api/submit \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","phone":"1234567890","email":"john@example.com"}'
```

### View Submissions in Database
```sql
SELECT * FROM submissions ORDER BY created_at DESC;
```

## Video Recording Guide

For the database setup video, demonstrate:
1. PostgreSQL installation/verification
2. Database creation
3. Table creation using schema.sql
4. Backend connection to database
5. Form submission saving to database
6. Querying the database to show saved data

## Troubleshooting

### Backend Connection Issues
- Verify PostgreSQL is running
- Check `.env` file has correct credentials
- Ensure database exists

### CORS Issues
- Backend has CORS enabled for all origins
- If issues persist, check browser console

### Mobile App Connection
- Ensure backend is running
- Use correct IP address for your device
- Check network connectivity

## Technologies Used

- **Frontend**: React 18, Axios
- **Backend**: Node.js, Express, PostgreSQL (pg)
- **Database**: PostgreSQL
- **Mobile**: Flutter, HTTP package

