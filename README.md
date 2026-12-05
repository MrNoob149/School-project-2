# Swinburne Student Showcase

<div align="center">

**A student project showcase for Swinburne University of Technology in Vietnam**

[![Vite](https://img.shields.io/badge/Vite-8-646CFF?logo=vite&logoColor=white)](https://vite.dev/)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES_Modules-F7DF1E?logo=javascript&logoColor=black)](https://developer.mozilla.org/docs/Web/JavaScript)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-4-38B2AC?logo=tailwindcss&logoColor=white)](https://tailwindcss.com/)
[![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)](https://www.mysql.com/)

**Project • Architecture • Features • Database • Setup**

</div>

---

## Table of Contents

- [Overview](#overview)
- [Presentation Summary](#presentation-summary)
- [Key Features](#key-features)
- [Application Areas](#application-areas)
- [How the Showcase Works](#how-the-showcase-works)
- [Technology Stack](#technology-stack)
- [System Architecture](#system-architecture)
- [Project Structure](#project-structure)
- [Database Design](#database-design)
- [Running the Project](#running-the-project)
- [Environment Configuration](#environment-configuration)
- [Language Support](#language-support)
- [Editing and Data Persistence](#editing-and-data-persistence)
- [Contact Behaviour](#contact-behaviour)
- [Current Scope and Known Limitations](#current-scope-and-known-limitations)
- [Future Improvements](#future-improvements)
- [Documentation](#documentation)

---

## Overview

**Swinburne Student Showcase** is a web platform designed to present student work in an accessible, visual, and professional format. It gives visitors one place to explore projects, discover the strengths of different departments, learn more about Swinburne and the project team, and contact the showcase administrators.

The current implementation is a polished front-end prototype built with Vite and modern JavaScript. Project content is stored in JavaScript data modules and browser storage, while MySQL schema work documents the intended permanent database structure.

> This README describes the complete application scope represented by the repository, including features that are implemented and components that are designed for future database or server integration.

---

## Presentation Summary

### Problem

Student achievements are often spread across separate presentation files, social media posts, PDFs, or individual portfolios. It can be difficult for visitors, employers, and industry partners to:

- discover work by department;
- compare projects from different disciplines;
- understand a student's process and results;
- find details such as clients, supervisors, tools, and deliverables; and
- contact the showcase team directly.

### Solution

Swinburne Student Showcase centralises student work into a consistent browsing experience. It presents projects in a responsive interface while offering department pages, detailed project pages, an about section, bilingual navigation, a contact route, and editing controls for demonstration purposes.

### Value

- improves the visibility of student talent;
- creates a consistent format for project presentation;
- helps employers and collaborators browse relevant expertise;
- supports discovery across Computer Science, Business, Media & Communication, and Design;
- separates project presentation from the underlying planned database model;
- provides a strong foundation for a full content-management system.

---

## Key Features

### Project discovery

- browse featured projects in horizontal carousels;
- sort the homepage project set for recent projects;
- open any project using a clean hash-based route;
- navigate between departments and related projects;
- view project cards with titles, categories, descriptions, and student names;
- receive a clear empty state when no related project is available.

### Department experiences

The showcase currently supports four departments:

| Department            | Display emphasis | Example areas                                        |
| --------------------- | ---------------- | ---------------------------------------------------- |
| Computer Science      | Blue             | Web applications, mobile experiences, data and AI    |
| Business              | Green            | Strategy, entrepreneurship, marketing                |
| Media & Communication | Purple           | Photography, video, digital media, screen production |
| Design                | Pink             | Product design, spatial design, industrial design    |

Each department page includes:

- a department introduction;
- selectable expertise categories;
- a department project carousel;
- suggested projects from other departments;
- department-specific visual styling.

### Detailed project pages

Every project page can present:

- project name and cover image;
- student or team name;
- date, campus, and year;
- category and department;
- unit name and code;
- clients and deliverables;
- platforms and supervisors;
- an introduction and additional project details;
- custom content sections;
- image highlights;
- video highlights;
- embedded Issuu presentations;
- related projects.

Project media also supports a lightbox view for enlarged images.

### About and contributors

The About area includes:

- Swinburne University and alliance-program information;
- a picture-style campus carousel;
- key values;
- real-world connections;
- mission and value statements;
- student contributor profiles;
- project timeline;
- behind-the-scenes media;
- project supervisor information.

### Project editing

A project editor is included for local demonstration and content prototyping. It can edit:

- name, date, campus, student, category, and department;
- unit, clients, deliverables, platforms, and supervisors;
- the cover image;
- the introduction;
- additional details;
- ordered content sections;
- highlight images;
- video URLs or uploaded video files;
- Issuu presentation URLs.

Edits are saved in the browser, and uploaded videos are stored with IndexedDB. The editor can also reset a project to its original data.

### Navigation and accessibility

- responsive desktop and mobile navigation;
- accessible menu and carousel controls;
- keyboard support for Escape;
- visible focus indicators;
- hash-based routes for departments, projects, and about pages;
- route-aware browser titles;
- scrollable, labelled project and media carousels.

### Bilingual experience

The interface supports English and Vietnamese. The visible language switcher updates a selected set of text strings immediately. Additional visible page text can be sent through a LibreTranslate-compatible API proxy.

### Contact

The contact form creates a pre-filled `mailto:` link that opens the user's email application. It collects:

- name;
- email;
- phone;
- organisation;
- project or enquiry description.

---

## Application Areas

```mermaid
flowchart LR
    A[Visitor] --> B[Homepage]
    A --> C[Department Pages]
    A --> D[Project Pages]
    A --> E[About Swinburne]
    A --> F[About the Project]
    A --> G[Contact]

    B --> C
    C --> D
    D --> D2[Related Projects]
    D --> D3[Media Lightbox]
    D --> H[Local Project Editor]
```

---

## How the Showcase Works

1. The homepage combines the original featured project list with department projects.
2. The user browses the result in a project carousel or filters the view to recent projects.
3. Selecting a department opens a route such as `#/department/1`.
4. Department data is loaded from the JavaScript project module.
5. Selecting a project opens a route such as `#/project/project-name`.
6. The project page retrieves local edits, then renders project details and media.
7. About, department, and project routes are managed by hash-change and history events.
8. The language switcher replaces translations and can translate remaining page text through the configured API.
9. The contact form converts form values into a pre-filled email.

---

## Technology Stack

| Area                         | Technology                         |
| ---------------------------- | ---------------------------------- |
| Front-end                    | HTML5, CSS3, JavaScript ES modules |
| Build and development server | Vite 8                             |
| Styling                      | Custom CSS and Tailwind CSS 4      |
| Project data                 | JavaScript modules                 |
| Browser persistence          | `localStorage`                     |
| Uploaded video persistence   | IndexedDB                          |
| Database design              | MySQL                              |
| Database client dependency   | `mysql2`                           |
| Environment variables        | `dotenv`                           |
| Optional translation API     | LibreTranslate-compatible HTTP API |
| Diagram format               | Mermaid                            |

---

## System Architecture

```mermaid
flowchart TD
    Browser[Web Browser] --> Vite[Vite Development Server]
    Vite --> HTML[main.html]
    Vite --> JS[JavaScript Modules]
    Vite --> CSS[main.css]

    JS --> Static[Project and Translation Data]
    JS --> LS[localStorage]
    JS --> IDB[IndexedDB]
    JS --> Mail[mailto: Email Application]

    JS --> Proxy["/api/translate"]
    Proxy --> Libre[LibreTranslate Server]

    Schema[MySQL SQL Schema] -. intended integration .-> Future[Future Backend API]
    Future -. optional .-> MySQL[(MySQL Database)]
```

### Data-flow summary

- Vite serves the application from the `trash/` directory.
- JavaScript modules render and control all major pages.
- Static project data is the current source of project information.
- Local project changes are stored only in the browser.
- MySQL and `mysql2` are prepared for future server integration.
- The translation endpoint is optional and separate from the core front end.

---

## Project Structure

```text
School-project-2/
├── front/
│   ├── main.html                 # Static front-end entry point
│   ├── main.css                  # Minimal Tailwind entry
│   └── main.js                   # Front-end placeholder entry
├── trash/
│   ├── main.html                 # Main application markup
│   ├── main.css                  # Complete application styling
│   ├── main.js                   # Application initialisation
│   ├── autotranslate.js          # LibreTranslate client
│   ├── SQLconnection.js          # Example MySQL connection pool
│   ├── database.sql              # MySQL table and foreign-key definitions
│   └── scripts/
│       ├── data/
│       │   ├── project-data.js   # Departments and project content
│       │   └── translations.js   # Selected bilingual strings
│       ├── features/
│       │   ├── navigation.js
│       │   ├── homepage-projects.js
│       │   ├── department-pages.js
│       │   ├── project-page.js
│       │   ├── language-switcher.js
│       │   └── contact-form.js
│       └── utils/
│           └── html.js
├── template/                     # PDF design references
├── database.md                   # Detailed database documentation
├── database-diagram.md           # Mermaid database diagram
├── vite.config.mjs               # Vite root and translation proxy
└── package.json
```

> `trash/` is the active Vite root, while `front/` is a separate front-end entry. The main showcase application currently runs from `trash/`.

---

## Database Design

The repository includes a complete MySQL schema proposal for persistent showcase data.

### Core entities

| Entity             | Responsibility                                       |
| ------------------ | ---------------------------------------------------- |
| `project`          | Project title, description, and timestamps           |
| `User`             | Student or contributor profile and credentials       |
| `UserProjects`     | Many-to-many relationship between users and projects |
| `Media`            | Shared project media type: video, image, or flipbook |
| `Video`            | Video URL, duration, resolution, and code            |
| `Image`            | Image URL and resolution                             |
| `Flipbook`         | Page count for flipbook media                        |
| `Tags`             | Department or project tags and descriptions          |
| `ProjectTags`      | Many-to-many relationship between projects and tags  |
| `roles`            | User role definitions                                |
| `permission`       | Available permission definitions                     |
| `user_roles`       | Relationship between users and roles                 |
| `roles_permission` | Relationship between roles and permissions           |

### Database relationships

- a project can belong to multiple users;
- a user can contribute to multiple projects;
- a project can contain one or more media records;
- media can be a video, image, or flipbook;
- projects and tags share a many-to-many relationship;
- users can have multiple roles;
- roles can contain multiple permissions.

For full field definitions and constraints, see:

- [database.md](./database.md)
- [database-diagram.md](./database-diagram.md)
- [trash/database.sql](./trash/database.sql)

```mermaid
erDiagram
    project ||--o{ UserProjects : "has contributors"
    User ||--o{ UserProjects : "joins"
    project ||--o{ Media : "contains"
    Media ||--o| Video : "can be"
    Media ||--o| Image : "can be"
    Media ||--o| Flipbook : "can be"
    project ||--o{ ProjectTags : "tagged"
    Tags ||--o{ ProjectTags : "used by"
    User ||--o{ user_roles : "assigned"
    roles ||--o{ user_roles : "includes"
    roles ||--o{ roles_permission : "grants"
    permission ||--o{ roles_permission : "mapped to"
```

---

## Running the Project

### Prerequisites

- Node.js
- npm
- A modern browser
- Optional: LibreTranslate for bilingual dynamic text translation
- Optional: MySQL for future database integration

### Install dependencies

```powershell
npm install
```

### Start the development server

```powershell
npm run dev
```

Vite opens the main application at `/main.html`.

### Build for production

```powershell
npm run build
```

The output is generated in `dist/`.

### Preview the production build

```powershell
npm run preview
```

---

## Environment Configuration

The repository includes an example MySQL pool in `trash/SQLconnection.js`. If database integration is enabled, create a local `.env` file in the project root:

```dotenv
DB_HOST=localhost
DB_USER=your_mysql_user
DB_PASSWORD=your_mysql_password
DB_NAME=swinburne_showcase
```

The file is excluded by `.gitignore`. Never commit real database passwords or credentials.

To import the proposed schema with MySQL:

```powershell
mysql -u your_mysql_user -p swinburne_showcase < trash/database.sql
```

### Translation service

Vite proxies `/api/translate` to `http://127.0.0.1:5000`. Start an available LibreTranslate-compatible server on port `5000`, or update `translationProxy.target` in `vite.config.mjs`.

The `.gitignore` also lists a LibreTranslate example command:

```powershell
libretranslate --load-only en,vi
```

Use that command only if LibreTranslate is installed in the local environment.

---

## Language Support

The English and Vietnamese buttons change the page language at runtime.

English is the original language of the static interface. Vietnamese is handled through:

1. predefined translations in `trash/scripts/data/translations.js`; and
2. dynamic translation of remaining text through `/api/translate`.

Dynamic translation:

- preserves original text for English;
- caches translated strings;
- ignores form controls and text marked as not translatable;
- gracefully falls back to the original text if the API fails.

---

## Editing and Data Persistence

Project edits are demonstration features and do not require MySQL.

| Data                         | Storage                                                   |
| ---------------------------- | --------------------------------------------------------- |
| Project text and image edits | Browser `localStorage`                                    |
| Uploaded highlight videos    | Browser IndexedDB                                         |
| Static project content       | `trash/scripts/data/project-data.js`                      |
| Cover and highlight images   | URL or browser input, depending on editor implementation  |
| Database content             | SQL schema only; not currently connected to the main page |

Browser storage is local to the current origin and browser profile. Clearing browser data removes local project edits and uploaded videos.

---

## Contact Behaviour

Submitting the contact form does not send a request to a server. It opens the visitor's default email application with:

- recipient: the configured showcase email;
- subject: `Website enquiry — Swinburne Student Showcase`;
- body: name, email, phone, organisation, and description.

The visitor must send the email from their own mail application.

For a production release, this should be replaced by a server-side form endpoint or external form provider to provide reliable delivery, spam protection, and status feedback.

---

## AI Policy

- the project's automated testing was supported by ai;
- 5 integration tests and 5 E2E tests;

---

## Current Scope and Known Limitations

- the project information currently comes from static JavaScript data;
- project edits persist only in the browser;
- uploaded videos do not use a server or public media service;
- MySQL connection code is example infrastructure, not currently the live application source;
- the contact form uses `mailto:` rather than a server-side submission service;
- translation is optional and requires a running translation service;
- some project records and media are placeholders or design samples;
- no authentication or role-based administration UI is currently implemented;
- no automated test suite is configured.

These limitations are clear integration boundaries for future development.

---

## Future Improvements

- connect project, department, tag, and media records to MySQL;
- create a server-side REST or GraphQL API;
- add secure authentication and role-based access;
- move the project editor to an authenticated content-management interface;
- support cloud image and video storage;
- replace `mailto:` with server-side email delivery;
- add project search and filtering;
- add pagination and reusable project templates;
- add automated unit, integration, and end-to-end tests;
- add full WCAG accessibility checks;
- add analytics for project and department engagement;
- synchronise project edits across devices and users;
- add moderation and publishing workflows;
- deploy the application and database to a production environment.

---

## Documentation

- [API and service communication documentation](./.github/modernize/assessment/engines/facts/api-service-contracts.md)
- [Database documentation](./database.md)
- [Database diagram](./database-diagram.md)
- [MySQL schema](./trash/database.sql)
- [Vite configuration](./vite.config.mjs)
- [Project package scripts](./package.json)
- [PDF design references](./template/)

---

<div align="center">

**Swinburne Student Showcase**  
Making student talent visible, discoverable, and presentable.

</div>
