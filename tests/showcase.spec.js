import { expect, test } from "@playwright/test";

const projects = [
  {
    id: 1,
    Title: "Campus Garden",
    Description: "A student garden project",
    CreatedAt: "2025-04-10",
    DepartmentID: 1,
  },
  {
    id: 2,
    Title: "Study Buddy",
    Description: "A study planning app",
    CreatedAt: "2025-05-10",
    DepartmentID: 2,
  },
];

test.beforeEach(async ({ page }) => {
  await page.route("**/api/v1/projects", (route) =>
    route.fulfill({
      status: 200,
      contentType: "application/json",
      body: JSON.stringify(projects),
    }),
  );
  await page.route("**/api/translate", (route) =>
    route.fulfill({
      status: 200,
      contentType: "application/json",
      body: JSON.stringify({ translatedText: "Test translation" }),
    }),
  );
});

test("home page displays its showcase heading", async ({ page }) => {
  await page.goto("/main.html");

  await expect(page.getByRole("heading", { name: "SHOWCASE" })).toBeVisible();
});

test("home page displays projects returned by the API", async ({ page }) => {
  await page.goto("/main.html");

  await expect(page.getByText("Campus Garden", { exact: true })).toBeVisible();
  await expect(page.getByText("Study Buddy", { exact: true })).toBeVisible();
});

test("department tile opens its department page", async ({ page }) => {
  await page.goto("/main.html");
  await page.locator('.department-tile[data-department="1"]').click();

  await expect(page).toHaveURL(/#\/department\/1$/);
  await expect(page.locator("#department-title")).toHaveText("Computer Science");
});

test("About menu opens the About Swinburne page", async ({ page }) => {
  await page.goto("/main.html");
  await page.getByRole("button", { name: "About us" }).click();
  await page.getByRole("link", { name: "About Swinburne" }).click();

  await expect(page).toHaveURL(/#\/about\/swinburne$/);
  await expect(page.locator("#about-swinburne-page")).toBeVisible();
});

test("language button switches the introduction to Vietnamese", async ({
  page,
}) => {
  await page.goto("/main.html");
  await page.getByRole("button", { name: "Switch to Vietnamese" }).click();

  await expect(page.locator("html")).toHaveAttribute("lang", "vi");
  await expect(page.locator('[data-tns="browseProjects"]')).toHaveText(
    "Xem các dự án",
  );
});
