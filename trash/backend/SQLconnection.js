import dotenv from 'dotenv';
import mysql from 'mysql2';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

/**
 * configures MySQL promise pool loaded from env variables
 * @module backend/SQLconnection
 * @type {import('mysql2/promise').Pool}
 */
dotenv.config({
  path: resolve(dirname(fileURLToPath(import.meta.url)), '../.env'),
});
console.log('DB_HOST:', process.env.DB_HOST);
console.log('DB_USER:', process.env.DB_USER);
console.log('DB_NAME:', process.env.DB_NAME);
console.log('DB_PASSWORD loaded:', Boolean(process.env.DB_PASSWORD));
const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
});
const promisePool = pool.promise();
export default promisePool;