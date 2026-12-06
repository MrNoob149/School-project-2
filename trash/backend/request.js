
import express from 'express';
import SQLRouter from './SQL-router.js';
import cors from 'cors';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = dirname(fileURLToPath(import.meta.url));

// Go up two folders to reach the root dist folder
const frontendPath = resolve(__dirname, '../../dist');

const app = express();

// Middleware
app.use(express.json());

app.use(cors({
    origin: '*',
}));

// API routes
app.use('/api/v1', SQLRouter);

// Health check
app.get('/health', (req, res) => {
    res.send('Backend server is running!');
});

// Serve the Vite frontend
app.use(express.static(frontendPath));

export default app;
