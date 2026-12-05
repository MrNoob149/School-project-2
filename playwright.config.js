import { defineConfig, devices } from "@playwright/test";

export default defineConfig({
  testDir: "./tests",
  testMatch: "**/*.spec.js",
  reporter: "list",
  use: {
    ...devices["Desktop Chrome"],
    baseURL: "http://127.0.0.1:5173",
  },
  webServer: {
    command:
      "npm run dev -- --host 127.0.0.1 --port 5173 --strictPort --no-open",
    url: "http://127.0.0.1:5173/main.html",
    reuseExistingServer: !process.env.CI,
    timeout: 30_000,
  },
});
