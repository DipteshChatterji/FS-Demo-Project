const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(express.json());

// PostgreSQL connection pool
const pool = new Pool({
    user: process.env.DB_USER || 'postgres',
    host: process.env.DB_HOST || 'localhost',
    database: process.env.DB_NAME || 'goodmorning_db',
    password: process.env.DB_PASSWORD || 'root',
    port: process.env.DB_PORT || 5432,
});

// Test database connection
pool.on('connect', () => {
    console.log('Connected to PostgreSQL database');
});

pool.on('error', (err) => {
    console.error('Unexpected error on idle client', err);
    process.exit(-1);
});

// Create table if it doesn't exist
const createTableQuery = `
  CREATE TABLE IF NOT EXISTS submissions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
  );
`;

pool.query(createTableQuery)
    .then(() => console.log('Table checked/created successfully'))
    .catch(err => console.error('Error creating table:', err));

// API Routes
app.get('/api/health', (req, res) => {
    res.json({ status: 'OK', message: 'Server is running' });
});

app.post('/api/submit', async (req, res) => {
    try {
        const { name, phone, email } = req.body;

        // Validation
        if (!name || !phone || !email) {
            return res.status(400).json({
                error: 'All fields (name, phone, email) are required'
            });
        }

        // Email validation
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            return res.status(400).json({
                error: 'Invalid email format'
            });
        }

        // Insert into database
        const insertQuery = `
      INSERT INTO submissions (name, phone, email)
      VALUES ($1, $2, $3)
      RETURNING id, name, phone, email, created_at;
    `;

        const result = await pool.query(insertQuery, [name, phone, email]);

        res.status(201).json({
            message: 'Submission successful',
            data: result.rows[0]
        });
    } catch (error) {
        console.error('Error submitting form:', error);
        res.status(500).json({
            error: 'Internal server error',
            details: error.message
        });
    }
});

// Get all submissions (optional - for testing)
app.get('/api/submissions', async (req, res) => {
    try {
        const result = await pool.query(
            'SELECT * FROM submissions ORDER BY created_at DESC'
        );
        res.json({ submissions: result.rows });
    } catch (error) {
        console.error('Error fetching submissions:', error);
        res.status(500).json({ error: 'Internal server error' });
    }
});

app.listen(PORT, () => {
    console.log(`Server is running on http://localhost:${PORT}`);
});


