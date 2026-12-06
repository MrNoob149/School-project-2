/**
 * send, receive data from database
 * @module backend/SQL-controller
 */

import getAllProjects from './SQL-model.js';

/**
 * sends project data and error handling
 * @param {import('express').Request} req express request
 * @param {import('express').Response} res express response
 * @returns {Promise<void>}
 */
const Controller = async (req, res) => {
    try { 
        const project = await getAllProjects();
        res.json(project);
    } catch (error) { 
        console.error('Error fetching projects:', error);
        res.status(500).json({ error: 'Internal Server Error' });
    }}

    export default Controller;