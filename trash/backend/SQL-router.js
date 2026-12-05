import express from 'express';
import Controller from './SQL-controller.js';

/**
 * router for project API endpoints
 * @module backend/SQL-router
 */
const router = express.Router();

router.get('/projects', Controller);

export default router;