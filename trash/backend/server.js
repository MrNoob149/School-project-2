import app from './request.js';

/** backend HTTP port, using the PORT environment variable or 3000 */
const PORT = Number(process.env.PORT) || 3000;

app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}/api/v1/projects`);
});

