# Lumen Theme Series Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace Azure Series with a refined four-theme Lumen Series containing Azure Light/Dark and Forest Light/Dark, backed by one semantic-token-driven component layer.

**Architecture:** Four root entry stylesheets define complete color and typography tokens and import one shared `lumen-series/_base.css`. A PowerShell validator enforces filenames, imports, required tokens, removal of legacy paths, and absence of brand-color literals from the shared layer; Typora and PDF checks cover rendering behavior that static tests cannot prove.

**Tech Stack:** Typora theme CSS, CSS custom properties, Markdown, PowerShell 7, Git, Typora/Chromium PDF export

---

## File Map

- Create `scripts/validate-theme.ps1`: static contract checks for the four entry files, shared base, token declarations, imports, legacy cleanup, and forbidden brand colors.
- Create `src/lumen-azure-light.css`: Azure light semantic tokens and light-only overrides.
- Create `src/lumen-azure-dark.css`: Azure dark semantic tokens, dark syntax colors, and dark-only overrides.
- Create `src/lumen-forest-light.css`: Forest light semantic tokens and light-only overrides.
- Create `src/lumen-forest-dark.css`: Forest dark semantic tokens, dark syntax colors, and dark-only overrides.
- Create `src/lumen-series/_base.css`: all shared layout, typography, components, Typora chrome, responsive rules, and print behavior.
- Delete `src/azure-light.css`, `src/azure-dark.css`, and `src/azure-series/_base.css`: no compatibility layer remains.
- Modify `README.md`: Lumen identity, four-theme installation, fonts, validation, and poster status.
- Modify `Theme_Showcase.md`: Lumen names and four-theme showcase copy.
- Modify `Theme_Test_Kitchen_Sink.md`: add focus-state, overflow, mixed-language, and Mermaid edge cases.
- Rename `assets/preview/azure-series-poster.png` to `assets/preview/legacy-azure-series-poster.png`: retain as explicitly historical until the user directs poster generation.

## Task 1: Establish The Static Theme Contract

**Files:**
- Create: `scripts/validate-theme.ps1`

- [ ] **Step 1: Create a validator that initially fails against the Azure layout**

Create `scripts/validate-theme.ps1` with this complete contract:

```powershell
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'
$entries = @(
    'lumen-azure-light.css',
    'lumen-azure-dark.css',
    'lumen-forest-light.css',
    'lumen-forest-dark.css'
)
$requiredTokens = @(
    '--color-bg', '--color-surface', '--color-surface-muted',
    '--color-text', '--color-text-muted', '--color-heading',
    '--color-accent', '--color-accent-strong', '--color-accent-interactive',
    '--color-accent-soft', '--color-border', '--color-selection',
    '--color-focus', '--shadow-subtle', '--shadow-elevated',
    '--font-reading', '--font-ui', '--font-code'
)
$failures = [System.Collections.Generic.List[string]]::new()

foreach ($entry in $entries) {
    $path = Join-Path $src $entry
    if (-not (Test-Path $path)) {
        $failures.Add("Missing entry: $entry")
        continue
    }
    $content = Get-Content -Raw $path
    if ($content -notmatch '@import\s+"lumen-series/_base\.css";') {
        $failures.Add("Incorrect import: $entry")
    }
    foreach ($token in $requiredTokens) {
        if ($content -notmatch [regex]::Escape("${token}:")) {
            $failures.Add("Missing $token in $entry")
        }
    }
}

$basePath = Join-Path $src 'lumen-series/_base.css'
if (-not (Test-Path $basePath)) {
    $failures.Add('Missing shared base: lumen-series/_base.css')
} else {
    $base = Get-Content -Raw $basePath
    foreach ($literal in @('#007aff', '#3e69d7', '0, 122, 255', '62, 105, 215')) {
        if ($base -match [regex]::Escape($literal)) {
            $failures.Add("Brand color literal in shared base: $literal")
        }
    }
    foreach ($font in @('var(--font-reading)', 'var(--font-ui)', 'var(--font-code)')) {
        if ($base -notmatch [regex]::Escape($font)) {
            $failures.Add("Shared base does not use $font")
        }
    }
}

foreach ($legacy in @('azure-light.css', 'azure-dark.css', 'azure-series')) {
    if (Test-Path (Join-Path $src $legacy)) {
        $failures.Add("Legacy source remains: $legacy")
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ -ErrorAction Continue }
    exit 1
}

Write-Host 'Lumen theme contract passed.'
```

- [ ] **Step 2: Run the validator and confirm the red state**

Run:

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
```

Expected: exit code `1` with missing `lumen-*` entries and `lumen-series/_base.css`.

- [ ] **Step 3: Commit the failing contract**

```powershell
git add scripts/validate-theme.ps1
git commit -m "test: define Lumen theme contract"
```

## Task 2: Create The Four Token Entry Files

**Files:**
- Create: `src/lumen-azure-light.css`
- Create: `src/lumen-azure-dark.css`
- Create: `src/lumen-forest-light.css`
- Create: `src/lumen-forest-dark.css`

- [ ] **Step 1: Create all four entries with a complete common token interface**

Each file must start with:

```css
@import "lumen-series/_base.css";
```

Use these exact identity values, then provide the remaining required tokens from the same neutral/accent family:

```css
/* lumen-azure-light.css */
:root {
    --color-bg: #ffffff;
    --color-surface: #fcfdff;
    --color-surface-muted: #f4f8fc;
    --color-text: #22272e;
    --color-text-muted: #5d6875;
    --color-heading: #143f78;
    --color-accent: #2777cf;
    --color-accent-strong: #175da9;
    --color-accent-interactive: #126bd6;
    --color-accent-soft: rgba(39, 119, 207, 0.10);
    --color-border: #dce6f1;
    --color-selection: rgba(39, 119, 207, 0.20);
    --color-focus: #126bd6;
    --shadow-subtle: 0 2px 8px rgba(24, 59, 96, 0.05);
    --shadow-elevated: 0 10px 28px rgba(24, 59, 96, 0.11);
}

/* lumen-azure-dark.css identity */
--color-bg: #1b1d21;
--color-surface: #21242a;
--color-heading: #edf3fb;
--color-accent: #6f9deb;
--color-accent-interactive: #78b7f4;

/* lumen-forest-light.css identity */
--color-bg: #ffffff;
--color-surface: #fbfdfb;
--color-heading: #174b35;
--color-accent: #2f7d57;
--color-accent-interactive: #147d6a;

/* lumen-forest-dark.css identity */
--color-bg: #191d1b;
--color-surface: #202622;
--color-heading: #edf5f0;
--color-accent: #68a383;
--color-accent-interactive: #62b7a6;
```

Add the approved font tokens identically to every entry:

```css
--font-reading: "Times New Roman", "Georgia", "KaiTi", "SimKai", "STKaiti", "Microsoft YaHei", serif;
--font-ui: "Segoe UI", "Microsoft YaHei", sans-serif;
--font-code: "JetBrains Mono", "Cascadia Code", "Fira Code", "SFMono-Regular", Consolas, monospace;
```

Also define component semantics used by the shared base: blockquote surface/text, table header/stripe, inline-code surface/text, sidebar surface/active text, TOC surface/active row, metadata surface/text, scrollbar thumb, marker, code surface/border, and Mermaid text/grid/task colors. Dark entries additionally define CodeMirror syntax tokens for keyword, operator, variable, string, number, comment, tag, property, and cursor.

- [ ] **Step 2: Run the validator and confirm only the shared base and legacy cleanup fail**

Run:

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
```

Expected: no missing-entry, import, or required-token errors; failures remain for the missing Lumen base and existing Azure sources.

- [ ] **Step 3: Commit the token interface**

```powershell
git add src/lumen-azure-light.css src/lumen-azure-dark.css src/lumen-forest-light.css src/lumen-forest-dark.css
git commit -m "feat: add Lumen color token entries"
```

## Task 3: Migrate The Shared Base And Typography

**Files:**
- Create: `src/lumen-series/_base.css`
- Delete: `src/azure-series/_base.css`

- [ ] **Step 1: Copy the existing shared behavior into the new source path**

Run:

```powershell
New-Item -ItemType Directory -Force src/lumen-series | Out-Null
Copy-Item src/azure-series/_base.css src/lumen-series/_base.css
```

This is a mechanical starting point only; do not commit before the token migration passes.

- [ ] **Step 2: Replace legacy global variables with semantic tokens**

Apply these exact mappings throughout `src/lumen-series/_base.css`:

```text
--bg-color                  -> --color-bg
--text-color                -> --color-text
--primary-color             -> --color-accent
--border-color              -> --color-border
--title-color               -> --color-heading
--side-bar-bg-color         -> --color-surface
--item-hover-bg-color       -> --color-surface-muted
--scrollbar-thumb-color     -> --component-scrollbar-thumb
--inline-code-bg            -> --component-inline-code-bg
--inline-code-text          -> --component-inline-code-text
--table-header-bg           -> --component-table-header-bg
--table-header-text         -> --component-table-header-text
--table-row-even-bg         -> --component-table-stripe-bg
--strong-color              -> --color-accent-strong
--marker-color              -> --component-marker
--code-bg-color             -> --component-code-bg
```

Replace every font declaration by role:

```css
/* Reading canvas, headings, prose, blockquotes */
font-family: var(--font-reading);

/* Sidebar, outline, TOC labels, metadata labels */
font-family: var(--font-ui);

/* Code fences, inline code, metadata source text */
font-family: var(--font-code);
```

- [ ] **Step 3: Remove brand literals from shared interactions**

Replace the existing blue selection, H3 badge, task checkbox, and any `rgba(0, 122, 255, ...)` usage with `var(--color-selection)`, `var(--color-accent-soft)`, `var(--color-accent)`, or `var(--color-focus)` according to state. Keep the macOS control colors `#ff5f56`, `#ffbd2e`, and `#27c93f` unchanged because they are neutral component semantics.

- [ ] **Step 4: Delete the old base and run the contract**

```powershell
Remove-Item src/azure-series/_base.css
Remove-Item src/azure-series
pwsh -NoProfile -File scripts/validate-theme.ps1
```

Expected: only legacy `azure-light.css` and `azure-dark.css` failures remain.

- [ ] **Step 5: Commit the shared semantic base**

```powershell
git add src/lumen-series/_base.css src/azure-series/_base.css
git commit -m "refactor: migrate shared styles to Lumen tokens"
```

## Task 4: Refine Shared Components

**Files:**
- Modify: `src/lumen-series/_base.css`

- [ ] **Step 1: Simplify blockquotes**

Replace the watermark design with this structural rule and remove `blockquote::before`:

```css
blockquote {
    position: relative;
    margin: 1.5rem 0;
    padding: 1rem 1.15rem;
    border: 1px solid var(--component-blockquote-border);
    border-left: 3px solid var(--color-accent);
    border-radius: 6px;
    background: var(--component-blockquote-bg);
    color: var(--component-blockquote-text);
    box-shadow: none;
    font-family: var(--font-reading);
    line-height: 1.8;
}
```

- [ ] **Step 2: Quiet the TOC and metadata components**

Remove their decorative radial/linear pseudo-element backgrounds and large shadows. Use `6px` radii, `1px` semantic borders, `var(--component-toc-bg)` / `var(--component-meta-bg)` surfaces, compact UI labels, and `var(--color-accent-soft)` active or hover rows. Keep H1-H6 indentation and the current optimized outline indentation.

- [ ] **Step 3: Refine headings without removing identity**

Keep the existing serif hierarchy and sizes. Replace the H2 gradient light bar with a short solid `var(--color-accent)` rule at reduced opacity. Retain the H3 `//` marker, but remove its filled pill background and render it as compact accent text so it does not become a second card.

- [ ] **Step 4: Reduce persistent elevation and motion**

Set content components to `6px` radii. Remove default shadows from code, TOC, metadata, and blockquotes. Keep `var(--shadow-subtle)` for images and `var(--shadow-elevated)` only on image hover or genuinely floating UI. Remove active-file `translateX`; keep a stable left indicator and soft active surface. Respect reduced motion:

```css
@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        scroll-behavior: auto !important;
        transition-duration: 0.01ms !important;
        animation-duration: 0.01ms !important;
    }
}
```

- [ ] **Step 5: Validate and commit component refinements**

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
git diff --check
git add src/lumen-series/_base.css
git commit -m "style: refine Lumen component hierarchy"
```

Expected validator state: only the two old root Azure entries remain as failures.

## Task 5: Complete Dark Modes, Syntax, And Mermaid

**Files:**
- Modify: `src/lumen-azure-dark.css`
- Modify: `src/lumen-forest-dark.css`
- Modify: `src/lumen-series/_base.css`
- Delete: `src/azure-light.css`
- Delete: `src/azure-dark.css`

- [ ] **Step 1: Move syntax colors into dark entry tokens**

Define CodeMirror tokens in both dark entries. Azure may preserve the One Dark Pro relationships; Forest uses the same semantic distinctions with only cursor, focus, link, and stable accent tied to Forest. In `_base.css`, selectors such as `.cm-keyword`, `.cm-string`, and `.cm-comment` must consume `--syntax-*` tokens rather than literal colors.

- [ ] **Step 2: Replace broad Mermaid overrides with role-based rules**

Use these shared selectors and entry tokens:

```css
.mermaid text,
.mermaid .label text,
.mermaid foreignObject div {
    fill: var(--component-mermaid-text) !important;
    color: var(--component-mermaid-text) !important;
}

.mermaid .grid .tick line {
    stroke: var(--component-mermaid-grid) !important;
}

.mermaid .task {
    fill: var(--component-mermaid-task) !important;
    stroke: var(--component-mermaid-task-border) !important;
}
```

Do not restore a universal `svg text` override.

- [ ] **Step 3: Delete legacy root entries and reach the green state**

```powershell
Remove-Item src/azure-light.css, src/azure-dark.css
pwsh -NoProfile -File scripts/validate-theme.ps1
```

Expected: exit code `0` and `Lumen theme contract passed.`

- [ ] **Step 4: Check CSS structure and commit**

```powershell
rg -n "azure-series|#007aff|#3e69d7|rgba\(0, 122, 255|rgba\(62, 105, 215" src
git diff --check
```

Expected: no old paths or old brand literals in `src`; syntax references to the word Azure are allowed only in comments inside Azure entry files.

```powershell
git add src
git commit -m "feat: complete Lumen dark themes and cleanup"
```

## Task 6: Update Documentation And Test Content

**Files:**
- Modify: `README.md`
- Modify: `Theme_Showcase.md`
- Modify: `Theme_Test_Kitchen_Sink.md`
- Rename: `assets/preview/azure-series-poster.png` to `assets/preview/legacy-azure-series-poster.png`

- [ ] **Step 1: Rename the legacy poster explicitly**

```powershell
Move-Item assets/preview/azure-series-poster.png assets/preview/legacy-azure-series-poster.png
```

Do not present it as the final Lumen poster.

- [ ] **Step 2: Rewrite README around Lumen Series**

The README must include: the four-theme matrix; Lumen design principles; exact installation filenames and `lumen-series/` directory; Windows/PDF behavior; validation command; the deferred-poster notice; and a `Fonts` section containing the approved fallback and export guidance.

Use this installation tree exactly:

```text
themes/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
```

- [ ] **Step 3: Update showcase and kitchen-sink coverage**

Replace Azure Series product copy in `Theme_Showcase.md` with Lumen Series and mention both Azure and Forest. In `Theme_Test_Kitchen_Sink.md`, add concrete samples for an extremely long URL, a 120-character unbroken token, nested tasks, mixed Chinese/English emphasis, focusable links, a wide table, and Mermaid labels in both Chinese and English.

- [ ] **Step 4: Validate names and documentation**

```powershell
rg -n "azure-light\.css|azure-dark\.css|azure-series/|Azure Series" README.md Theme_Showcase.md Theme_Test_Kitchen_Sink.md src
pwsh -NoProfile -File scripts/validate-theme.ps1
git diff --check
```

Expected: no legacy filenames or umbrella-brand references; color-family uses such as `Lumen Azure` remain valid.

- [ ] **Step 5: Commit documentation and test assets**

```powershell
git add README.md Theme_Showcase.md Theme_Test_Kitchen_Sink.md assets/preview
git commit -m "docs: migrate project identity to Lumen"
```

## Task 7: Verify All Four Themes In Typora

**Files:**
- Modify if defects are found: `src/lumen-series/_base.css`
- Modify if palette defects are found: `src/lumen-azure-light.css`, `src/lumen-azure-dark.css`, `src/lumen-forest-light.css`, `src/lumen-forest-dark.css`

- [ ] **Step 1: Install the current source into a temporary Typora theme folder**

Copy the four entry files and `lumen-series/` directory into Typora's theme directory, restart Typora, and open `Theme_Test_Kitchen_Sink.md`.

- [ ] **Step 2: Check the shared interaction matrix in every theme**

Verify headings H1-H6, prose, selection, caret, link hover/focus, nested lists, task states, blockquotes, TOC, YAML metadata, code fences, inline code, tables, images, formulas, and Mermaid. Check both 1080p at 100% scaling and a high-DPI configuration. Resize to a narrow window and confirm no horizontal page overflow except intentionally scrollable code.

- [ ] **Step 3: Check palette-specific behavior**

Confirm Azure uses blue for product/interaction and not cyan for general prose emphasis. Confirm Forest uses deep emerald for stable identity and pine teal only for interactive emphasis. Confirm neither light theme has a tinted full-page canvas and neither dark theme has pure-black or saturated brand-color backgrounds.

- [ ] **Step 4: Measure key contrast pairs**

Use browser devtools or a contrast checker on body/background, muted text/background, links/background, headings/background, focus indicator/background, and code text/code background. Expected: normal text at least `4.5:1`; large text and meaningful boundaries at least `3:1`. Adjust only the responsible entry token when a shared component structure is correct.

- [ ] **Step 5: Re-run automated checks and commit visual fixes**

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
git diff --check
git status --short
```

If visual fixes were necessary:

```powershell
git add src
git commit -m "fix: address Lumen visual verification findings"
```

## Task 8: Verify PDF Export And Release State

**Files:**
- Modify if print defects are found: `src/lumen-series/_base.css`
- Modify if documentation findings occur: `README.md`

- [ ] **Step 1: Export the kitchen sink with all four themes**

Export `Theme_Test_Kitchen_Sink.md` to A4 PDF once per theme. Use default scale and backgrounds enabled. Name local outputs `lumen-azure-light-test.pdf`, `lumen-azure-dark-test.pdf`, `lumen-forest-light-test.pdf`, and `lumen-forest-dark-test.pdf`; do not commit these local QA artifacts.

- [ ] **Step 2: Inspect every exported PDF**

Check page edges, heading or paragraph orphans, code-block splitting, wide tables, long URLs, Mermaid labels, formulas, image sizing, blockquote borders, and font substitution. Printed dark themes must use the shared readable print palette rather than consume toner with dark pages.

- [ ] **Step 3: Apply print-only fixes and repeat the affected export**

Keep corrections inside `@media print`. Do not weaken the screen theme to solve an export-only defect. Re-export every affected theme until the failing page is clean.

- [ ] **Step 4: Run the final release checks**

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
rg -n "azure-light\.css|azure-dark\.css|azure-series/|Azure Series" README.md Theme_Showcase.md Theme_Test_Kitchen_Sink.md src
git diff --check
git status --short
```

Expected: validator passes, legacy search is empty, diff check is clean, and the working tree contains only deliberate final fixes.

- [ ] **Step 5: Commit final export fixes**

If print or documentation fixes were necessary:

```powershell
git add src/lumen-series/_base.css README.md
git commit -m "fix: finalize Lumen PDF export behavior"
```

The implementation is complete when four themes pass static validation, Typora visual checks, contrast checks, and A4 export checks. The new marketing poster remains a separately tracked follow-up and does not block CSS implementation completion.
