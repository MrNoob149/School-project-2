/**
 * HTML escaping utilities for safe insertion into generated markup
 * @module scripts/utils/html
 */

const htmlEscapes = {
  "&": "&amp;",
  "<": "&lt;",
  ">": "&gt;",
  '"': "&quot;",
  "'": "&#39;",
  "`": "&#96;",
};

/**
 * converts a value to a safely escaped HTML string
 * @param {*} value value to escape, nullish values become an empty string
 * @returns {string} HTML-escaped text
 */
export function escapeHtml(value) {
  return String(value ?? "").replace(
    /[&<>"'`]/g,
    (character) => htmlEscapes[character],
  );
}
