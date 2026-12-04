# School Project 2

## Deploying the website

The GitHub Actions workflow publishes the static website from `trash/` to GitHub
Pages whenever changes are pushed to `main`. It copies only the site's HTML,
CSS, JavaScript, scripts, and assets; backend files and environment settings
are not included.

The repository-root `index.html` also redirects to `trash/index.html` when
Pages is configured to publish the repository root directly.

In the repository's **Settings → Pages**, set the build and deployment source
to **GitHub Actions**. The first deployment can also be started from the
Actions tab with the **Deploy trash website to GitHub Pages** workflow.

GitHub Pages only hosts static files. Project data and automatic translation
currently call local API endpoints, so those features need a separately hosted
backend and API URLs before they will work on the published site.

## React + Vite

This template provides a minimal setup to get React working in Vite with HMR and some ESLint rules.

Currently, two official plugins are available:

- [@vitejs/plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react) uses [Oxc](https://oxc.rs)
- [@vitejs/plugin-react-swc](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react-swc) uses [SWC](https://swc.rs/)

## React Compiler

The React Compiler is enabled on this template. See [this documentation](https://react.dev/learn/react-compiler) for more information.

Note: This will impact Vite dev & build performances.
You can also try [the experimental native React Compiler support in plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react/README.md#rust-react-compiler) by using `compiler: true` in the plugin options instead of using the Babel plugin.

## Expanding the ESLint configuration

If you are developing a production application, we recommend using TypeScript with type-aware lint rules enabled. Check out the [TS template](https://github.com/vitejs/vite/tree/main/packages/create-vite/template-react-ts) for information on how to integrate TypeScript and [`typescript-eslint`](https://typescript-eslint.io) in your project.
