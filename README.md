# Lumen Series

**English** | [简体中文](README.zh-CN.md)

![Lumen Series for Typora](assets/preview/lumen-series-poster-en.png)

Lumen Series (`v2.0.0`) is a quiet, modern editorial theme family for Typora, built for long-form writing, technical notes, and clean A4 PDF export.

It pairs serif reading typography with a restrained sans-serif interface, keeping borders, accents, and spacing out of your way so the writing stays in focus.

## Themes

| Palette | Light | Dark | Character |
| --- | --- | --- | --- |
| Azure | **Lumen Azure Light** | **Lumen Azure Dark** | Clear, rational, crisp blue |
| Forest | **Lumen Forest Light** | **Lumen Forest Dark** | Calm, natural, deep emerald |

## Design Highlights

- **Adaptive Screen & Print Typography:** On screen, Lumen prioritizes `Georgia` paired with Song-style Chinese serif fonts (`Noto Serif SC`, `Songti SC`, `SimSun`) for sharp 1080p and HiDPI rendering. When exporting to PDF, print styles automatically switch to `Times New Roman` and `KaiTi` for a formal, publication-grade look.
- **Editorial Hierarchy:** Clean H1–H6 scale with a subtle accent rule on H2 and a compact `//` monospace prefix on H3. Blockquotes, YAML Front Matter, and tables of contents use fine borders and quiet surface tints without heavy shadows.
- **Distraction-Free Code & Diagrams:** Code blocks use a clean, border-framed layout with unified semantic syntax highlighting across both fenced blocks and Typora's source code mode. Mermaid diagrams adapt cleanly to light and dark surfaces.
- **Readable Tables:** Horizontal-only dividers keep tables airy. Compact tables hug their content, while wide tables scroll locally inside the table container without breaking words mid-identifier or causing page-level horizontal overflow.
- **Cohesive Typora UI:** Sidebars, outline, quick-open, search panels, table toolbars, and Typora's Preferences window all follow the active theme's light or dark palette consistently.

## Installation

### Option 1: Download from Releases (Recommended)

1. Download `lumen-series-v2.0.0.zip` from [GitHub Releases](https://github.com/HenryK39B5/typora_theme_custom/releases).
2. In Typora, open `File` -> `Preferences` -> `Appearance` and click `Open Theme Folder`.
3. Extract the zip directly into the theme folder so the four `.css` files and the `lumen-series/` directory sit at its root:

```text
themes/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
    code-mermaid.css
    components.css
    layout.css
    print.css
    tables.css
    tokens-bridge.css
    typography.css
    ui-chrome.css
```

4. Restart Typora and select your preferred Lumen theme from the `Themes` menu.

### Option 2: Clone Repository

Clone this repository and copy the contents of `src/` into your Typora theme folder following the layout above.

## PDF Export

Lumen includes dedicated A4 print rules with white paper backgrounds, repeated table headers, row-break protection, and formal `Times New Roman` + `KaiTi` typography.

On Windows and Linux, Typora's native PDF header and footer sit outside theme CSS, so exporting from a Dark theme with `Current Theme` can leave the native header/footer dark. Set up two Light-based export presets once, and you can export directly from any active theme (Light or Dark):

| Export Preset | Theme | Use With |
| --- | --- | --- |
| `PDF - Lumen Azure` | `Lumen Azure Light` | Lumen Azure Light / Dark |
| `PDF - Lumen Forest` | `Lumen Forest Light` | Lumen Forest Light / Dark |

1. Open `Preferences` (`Ctrl + ,`) -> `Export`.
2. Click `+` at the bottom left, choose `PDF (Typora / WebKit)`, and rename it to `PDF - Lumen Azure` (or `PDF - Lumen Forest`).
3. Set `Theme` to the matching Light theme and configure your A4 margins/headers/footers.
4. For future exports, pick the preset directly from `File` -> `Export`. Keep the built-in `PDF` (`Current Theme`) item for unrelated themes.

## Fonts

Lumen relies on locally installed system fonts with graceful fallbacks—no font installation is required:

- **Screen reading:** `Georgia`, `Newsreader`, `Source Serif 4`, `Noto Serif SC`, `Songti SC`, `SimSun`, `Microsoft YaHei`
- **Print / PDF:** `Times New Roman`, `Georgia`, `KaiTi`, `SimKai`, `STKaiti`, `Microsoft YaHei`
- **UI & tables:** `Segoe UI`, `Microsoft YaHei`
- **Code:** `JetBrains Mono`, `Cascadia Code`, `Fira Code`, `Consolas`

Installing **JetBrains Mono** (or using Windows built-in **Cascadia Code**) is recommended for the best code block appearance.

## Development

Validate theme tokens, contrast ratios, and print normalization:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\validate-theme.ps1
```

Regenerate the bilingual 4K preview posters:

```powershell
node tools/poster/render.mjs
```

See [CHANGELOG.md](CHANGELOG.md) for release notes.

## License

[MIT](LICENSE)
