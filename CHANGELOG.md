# Changelog

## v1.1.0 - 2026-08-23

This release focuses on real-document use, especially table editing, narrow windows, source code mode, and PDF export.

### Added

- Semantic Typora variable bridge for the shared Lumen base.
- Source code mode highlighting for headings, comments, strings, operators, variables, and other syntax roles.
- Visible keyboard focus states for document links, the outline, task checkboxes, table controls, and Typora UI panels.
- Dedicated styling for Typora search, quick-open, context-menu, popover, modal, and table-editing controls.
- A compact table, a wide table, and a long table to the test document.
- Static contrast checks for syntax comments and headings in all four themes.

### Changed

- Compact document tables now fit their content while wide tables scroll inside the table instead of widening the page.
- Table cells wrap long URLs, code, and unbroken tokens without forcing a fixed layout on ordinary documents.
- Typora's resize grid keeps its fixed table layout and no longer inherits document-table overflow rules.
- Narrow-screen editor padding is reduced at 600px and 420px breakpoints.
- Print rules restore normal table layout, repeat table headers, avoid row splitting, and keep long content printable on A4 pages.
- The table of contents uses container indentation, preventing link-level margins from causing horizontal overflow.

### Verification

- `scripts/validate-theme.ps1` passes in Windows PowerShell and PowerShell 7.
- Browser geometry checks pass at desktop and 420px widths with no page-level horizontal overflow.
- A4 PDF rendering passes with repeated table headers and no clipped or split rows.
- Final visual acceptance was completed in Typora on 2026-08-23.
