// @vitest-environment jsdom

import { beforeEach, describe, expect, it, vi } from "vitest";
import { createHomepageProjects } from "../trash/scripts/features/homepage-projects.js";
import { fetchProjects } from "../trash/scripts/utils/fetch-project.js";

vi.mock("../trash/scripts/utils/fetch-project.js", () => ({
  fetchProjects: vi.fn(),
}));

const sampleProjects = [
  {
    id: 1,
    Title: "Campus Garden",
    Description: "A student garden project",
    CreatedAt: "2025-04-10",
    DepartmentID: 2,
  },
  {
    id: 2,
    Title: "Study Buddy",
    Description: "A study planning app",
    CreatedAt: "2025-05-10",
    DepartmentID: 1,
  },
];

beforeEach(() => {
  document.body.innerHTML = `
    <span id="project-count"></span>
    <div id="project-grid"></div>
    <p id="empty-state"></p>
    <button id="project-previous"></button>
    <button id="project-next"></button>
  `;

  vi.mocked(fetchProjects).mockReset();
  vi.stubGlobal("requestAnimationFrame", (callback) => {
    callback();
    return 1;
  });
});

describe("homepage project integration", () => {
  it("renders API projects and displays their count", async () => {
    vi.mocked(fetchProjects).mockResolvedValue(sampleProjects);

    createHomepageProjects();

    await vi.waitFor(() => {
      expect(document.querySelectorAll(".project-row")).toHaveLength(2);
    });

    expect(document.querySelector("#project-count").textContent).toBe("2 projects");
    expect(document.querySelector("#empty-state").hidden).toBe(true);
  });

  it("shows an empty state when the API returns no projects", async () => {
    vi.mocked(fetchProjects).mockResolvedValue([]);

    createHomepageProjects();

    await vi.waitFor(() => {
      expect(document.querySelector("#empty-state").hidden).toBe(false);
    });

    expect(document.querySelectorAll(".project-row")).toHaveLength(0);
    expect(document.querySelector("#project-count").textContent).toBe("0 projects");
  });

  it("uses default labels when optional project data is missing", async () => {
    vi.mocked(fetchProjects).mockResolvedValue([
      {
        id: 3,
        Title: "New Student Work",
        Description: "A project with optional fields missing",
        CreatedAt: "2025-06-01",
        DepartmentID: 1,
      },
    ]);

    createHomepageProjects();

    await vi.waitFor(() => {
      expect(document.querySelector(".project-row")).not.toBeNull();
    });

    const card = document.querySelector(".project-row");
    expect(card.textContent).toContain("Student project");
    expect(card.getAttribute("aria-label")).toContain("Swinburne student");
  });

  it("sorts projects newest-first in the recent view", async () => {
    vi.mocked(fetchProjects).mockResolvedValue(sampleProjects);

    const homepage = createHomepageProjects();
    await vi.waitFor(() => {
      expect(document.querySelectorAll(".project-row")).toHaveLength(2);
    });

    homepage.setView("recent");

    const titles = [...document.querySelectorAll(".project-row-title")].map(
      (element) => element.textContent.trim(),
    );
    expect(titles).toEqual(["Study Buddy", "Campus Garden"]);
  });

  it("sorts the default view by department", async () => {
    vi.mocked(fetchProjects).mockResolvedValue(sampleProjects);

    createHomepageProjects();

    await vi.waitFor(() => {
      expect(document.querySelectorAll(".project-row")).toHaveLength(2);
    });

    const titles = [...document.querySelectorAll(".project-row-title")].map(
      (element) => element.textContent.trim(),
    );
    expect(titles).toEqual(["Study Buddy", "Campus Garden"]);
  });
});