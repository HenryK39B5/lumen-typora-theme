# Preferences and Dark PDF Export Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Keep Typora Preferences readable under all four Lumen themes and document the reliable dark-theme PDF export workflow.

**Architecture:** Treat Preferences as a Typora-owned neutral-light application surface scoped by `.ty-preferences` and `.megamenu-*`, while retaining the active theme's accent for selection and focus. Keep the existing light-paper print CSS because Typora's generated PDF header/footer template is outside the document theme stylesheet; document disabling that export option and preferring Light themes for physical printing.

**Tech Stack:** Typora theme CSS, PowerShell static contract checks, Markdown documentation

---

### Task 1: Add regression contracts

**Files:**
- Modify: `scripts/validate-theme.ps1`

- [ ] **Step 1: Add failing Preferences and README checks**

Require scoped neutral-light Preferences rules, accent-preserving active navigation, and README guidance containing both the dark-theme header/footer instruction and Light-theme printing recommendation.

- [ ] **Step 2: Run the contract and verify RED**

Run: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/validate-theme.ps1`

Expected: FAIL because the new Preferences selectors and export guidance are absent.

### Task 2: Scope Preferences as a neutral-light surface

**Files:**
- Modify: `src/lumen-series/_base.css`

- [ ] **Step 1: Add shared Preferences tokens and scoped selectors**

Add neutral white/silver surfaces, dark primary and secondary text, visible borders, and theme-accent focus/active states under `.ty-preferences`, `.megamenu-menu`, `.megamenu-menu-header`, `.megamenu-menu-panel`, and `#megamenu-content`. Do not alter document colors or create a second dark Preferences implementation.

- [ ] **Step 2: Run the contract and confirm the CSS checks pass**

Run: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/validate-theme.ps1`

Expected: README checks may still fail, but Preferences checks pass.

### Task 3: Document reliable PDF export behavior

**Files:**
- Modify: `README.md`

- [ ] **Step 1: Correct the PDF export claim**

Explain that the light-paper body remains supported for Dark themes, but Typora-generated headers and footers may retain dark application colors because they are rendered outside the theme-controlled document. Tell users to disable PDF headers/footers for Dark exports and prefer the matching Light theme for physical printing.

- [ ] **Step 2: Run the full contract and verify GREEN**

Run: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/validate-theme.ps1`

Expected: `Lumen theme contract passed.`

### Task 4: Review and checkpoint

**Files:**
- Review: `src/lumen-series/_base.css`
- Review: `scripts/validate-theme.ps1`
- Review: `README.md`

- [ ] **Step 1: Inspect the diff and verify scope**

Run: `git diff --check` and `git diff -- src/lumen-series/_base.css scripts/validate-theme.ps1 README.md docs/superpowers/plans/2026-07-15-preferences-and-dark-pdf-export.md`

Expected: no whitespace errors; only Preferences styling, export documentation, plan, and regression contracts changed.

- [ ] **Step 2: Commit the completed checkpoint**

Run: `git add docs/superpowers/plans/2026-07-15-preferences-and-dark-pdf-export.md scripts/validate-theme.ps1 src/lumen-series/_base.css README.md` then `git commit -m "fix: clarify preferences and dark PDF export"`.
