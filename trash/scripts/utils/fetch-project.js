/**
 * client API access for project records
 * @module scripts/utils/fetch-project
 */

const API_URL = 'http://localhost:3000/api/v1/projects';

/**
 * load projects from the backend API
 * @async
 * @returns {Promise<Object[]>} project records, or an empty array on failure
 */
export async function fetchProjects() {
    try {
        const response = await fetch(API_URL);
        if (!response.ok) {
            console.error('Failed to fetch projects');
        }

        const projects = await response.json();

        return projects;

    } catch (error) {
        console.error('Error fetching projects:', error);
        return [];
    }
}