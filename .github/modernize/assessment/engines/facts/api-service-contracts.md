# API & Service Communication Contracts

The application exposes one project-read endpoint through an Express API and a separate translation request through the Vite proxy. The project API communicates synchronously with MySQL; translation requests are forwarded synchronously to a LibreTranslate-compatible service.

## Service Catalog

| Service | Port | Category | Purpose |
| --- | --- | --- | --- |
| Vite frontend and development proxy | 5173 (dev default); 4173 (preview default) | API Layer | Serves the browser application and proxies translation requests in dev and preview mode. |
| Express project API | 3000 (default; `PORT` overrides) | API Layer | Serves the project collection from MySQL. |
| MySQL | Not set in application config (driver default is 3306) | Infrastructure | Stores project, media, and expertise records read by the API. |
| LibreTranslate-compatible service | 5000 (configured proxy target) | External | Translates text requested by the browser. |

The Express API is started from `trash/backend/server.js`; there is no package script for starting it. The Vite proxy is configured in `vite.config.mjs` for development and preview, not as a production API deployment.

## API Endpoints Inventory

| Service | Method | Path | Request Type | Response Type |
| --- | --- | --- | --- | --- |
| Express project API | GET | `/` | None | `200` text: `Backend server is running!` |
| Express project API | GET | `/api/v1/projects` | None | `200` JSON array of project objects; `500` JSON error object if the controller's database query fails. |
| Vite proxy → LibreTranslate | POST | Browser path `/api/translate` (upstream `/translate`) | JSON object with `q`, `source`, `target`, and `format` | JSON object with `translatedText` from the upstream service. |

The project API is versioned by the `/api/v1` URL prefix. It currently has no pagination, filters, or write endpoints. The Vite proxy removes the `/api` prefix before forwarding to `http://127.0.0.1:5000`.

## Management & Observability Endpoints

| Service | Endpoint | Custom Metrics |
| --- | --- | --- |
| Express project API | `GET /` — basic server-running response; not a standardized health check | None found |

No metrics export, tracing, or dedicated health/readiness endpoints were found.

## DTOs & Contracts

- The project endpoint returns plain JavaScript objects assembled by `getAllProjects` in `trash/backend/SQL-model.js`; there are no named request/response DTO classes or records.
- Project objects include project properties and `images` and `expertise` arrays. The implementation uses property names such as `Title`, `CreatedAt`, and `DepartmentID`; consumers should not assume an OpenAPI-generated schema.
- The translation request and response are plain JSON objects created/consumed in `trash/autotranslate.js`. There are no named DTO classes.
- Express serializes the project response with `res.json`; the translation proxy forwards JSON to the upstream service.
- No OpenAPI/Swagger, GraphQL, or protobuf schema was found. Persistence entities and schema details are documented separately in [database.md](../../../../../database.md).

## Communication Patterns

- **Project reads:** Browser → Express API over synchronous HTTP GET → controller → model → MySQL. The model performs a project/media query and then a separate expertise query; it assembles the rows into project objects before returning them.
- **Schema compatibility:** The model queries `project.DepartmentID`, `project.popularity`, and the `projectexpertise`/`expertise` tables, which are not all defined in the bundled [backend SQL schema](../../../../../trash/backend/database.sql). The deployed database must provide the queried schema; otherwise the endpoint returns `500`.
- **Translation:** Browser → Vite proxy over synchronous HTTP POST → LibreTranslate-compatible service. `/api/translate` is rewritten to `/translate`. The proxy exists in Vite development and preview configuration only.
- **Gateway behavior:** The Vite proxy forwards translation requests; it does not aggregate project API responses. The browser calls the project API directly at `http://localhost:3000/api/v1/projects`.
- **Resilience:** No API retry, timeout, circuit-breaker, or fallback policy is configured in the Express service. A project-query exception is logged and returns `500 {"error":"Internal Server Error"}`. The browser project fetch helper logs request exceptions and returns an empty array; a non-2xx response is logged but still parsed as JSON. Translation failures are logged and the original text is used.
- **Discovery and load balancing:** None found; the project API URL and proxy target are configured directly.
- **Security:** No API authentication, authorization, or TLS configuration was found. The Express app enables CORS with `origin: '*'` and also sets a fixed `Access-Control-Allow-Origin` header; review this before production deployment. The API uses HTTP in the documented local setup.
- **Startup dependency:** The Express API needs MySQL configuration in `trash/.env` and a reachable database. The Vite server and Express API must both be started for project data to load. Translation additionally requires a service at the configured proxy target.

## Service Technology Matrix

| Service | Web | Data Access | Discovery | Gateway | Health | Cache | Metrics |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Vite frontend and development proxy | Vite | None | None | Translation proxy | None | In-memory translation response cache in browser | None |
| Express project API | Express 5 | `mysql2` promise pool | None | None | Basic `GET /` response | None | None |
| MySQL | MySQL | Native database | None | None | None configured here | None configured here | None configured here |
| LibreTranslate-compatible service | External HTTP service | Not applicable | None | None | Not configured here | None configured here | None configured here |

## Service Communication Sequence

<!-- mermaid-checked: every participant uses `participant Id as "Label"`, no \n in aliases/messages/notes, every alt/opt/loop closed by end, no `:` inside any alias -->
```mermaid
sequenceDiagram
    participant Browser as "Browser"
    participant Api as "Express Project API"
    participant Controller as "Projects Controller"
    participant Model as "Project Data Model"
    participant Db as "MySQL Database"
    participant Vite as "Vite Proxy"
    participant Translate as "Translation Service"

    Browser->>Api: GET /api/v1/projects
    Api->>Controller: Route request
    Controller->>Model: getAllProjects()
    Model->>Db: Query projects and images
    Db-->>Model: Project and image rows
    Model->>Db: Query project expertise
    Db-->>Model: Expertise rows
    alt Database queries succeed
        Model-->>Controller: Array of project objects
        Controller-->>Browser: 200 JSON project array
    else Database query fails
        Model-->>Controller: Query error
        Controller-->>Browser: 500 JSON error
    end
    opt Translation requested
        Browser->>Vite: POST /api/translate
        Vite->>Translate: POST /translate
        Translate-->>Vite: JSON translatedText
        Vite-->>Browser: JSON translatedText
    end
```
