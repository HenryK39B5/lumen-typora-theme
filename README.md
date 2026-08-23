# Lumen Series: A Clear, Quiet Typora Theme

**English** | [简体中文](README.zh-CN.md)

![Lumen Series for Typora](assets/preview/lumen-series-poster-en.png)

Lumen Series is a Typora theme family for long-form writing, technical documentation, and reliable PDF export. It combines serif reading typography with a modern application interface, using restrained radii, borders, and accent colors so the content remains the visual center.

Current release: `v1.1.0` (2026-08-23). See [CHANGELOG.md](CHANGELOG.md) for the release notes.

| Palette | Light | Dark | Character |
| --- | --- | --- | --- |
| Azure | Lumen Azure Light | Lumen Azure Dark | Clear, rational, modern |
| Forest | Lumen Forest Light | Lumen Forest Dark | Quiet, natural, comfortable |

## Design Principles

- **Content first:** Body text and headings carry the hierarchy; color supports navigation, emphasis, and interaction.
- **One component language:** Azure and Forest share typography, spacing, radii, and interaction rules.
- **Restrained modernity:** Quotes, tables of contents, metadata, and code blocks use fine borders and quiet surface colors instead of decorative glow.
- **Distinct palette identities:** Azure communicates clarity through blue; Forest uses deep emerald and pine teal for a calmer reading experience.
- **Reliable export:** A4 margins, pagination, tables, code blocks, images, and print colors have dedicated rules.

## Features

### Long-form Typography

The content width, paragraph leading, and H1-H6 hierarchy are tuned for desktop reading. Headings retain serif typography while short accent rules and compact `//` markers provide a modern identity.

### Quiet Structured Components

Blockquotes use a fine border and a left accent rule. The table of contents and YAML metadata retain clear hierarchy while avoiding oversized radii, strong gradients, and persistent floating shadows.

### Code And Technical Content

Code blocks retain the small red, yellow, and green window controls and use multicolor semantic highlighting. Azure and Forest accents do not replace the distinct colors for strings, keywords, numbers, and other syntax roles. The same semantic palette now covers Typora's source code mode. Mermaid text, grids, and task blocks are adjusted separately for light and dark themes.

Compact tables stay close to their content width, while wide data tables scroll locally instead of forcing the whole document sideways or crushing columns in narrow windows. Row hover and cell focus improve tracking, and Typora's table toolbar and resize grid receive separate UI-safe styling.

### Windows-Friendly Defaults

The themes prioritize common Windows fonts including Segoe UI, Microsoft YaHei, Cascadia Code, and Consolas. The sidebar, outline, editor, and code surfaces each use an appropriate font role. Scrollbars have a wider pointer target, and editor padding tightens in narrower windows.

## PDF Export

Print styles use a white page and compact A4 layout. Azure and Forest retain their blue or green heading rules, statuses, diagrams, and inline-code labels while tables, code blocks, blockquotes, and pagination follow paper-specific rules.

Typora's native PDF header and footer are outside theme CSS. When a Dark theme is exported with `Current Theme`, the document body can be normalized to paper colors, but the native header and footer may still inherit the dark page background. According to [Typora's export documentation](https://support.typoraio.cn/Export/#pdf), Windows and Linux PDF export should use a Light theme. Create the following presets once, then choose them directly from the Export menu without changing the editor theme:

| PDF preset | Theme | Use with |
| --- | --- | --- |
| `PDF - Lumen Azure` | `Lumen Azure Light` | Lumen Azure Light / Dark |
| `PDF - Lumen Forest` | `Lumen Forest Light` | Lumen Forest Light / Dark |

One-time setup:

1. Press `Ctrl + ,` to open Preferences, then select `Export`.
2. Click `+` at the bottom of the left list and choose `PDF (Typora / WebKit)`.
3. Use the pencil button to rename the item to `PDF - Lumen Azure` or `PDF - Lumen Forest`.
4. Under `Theme`, choose the matching Lumen Light theme.
5. Configure A4, margins, title header, and page-number footer as needed. Each preset stores these options independently.
6. For later exports, select the matching Lumen preset directly from `File` -> `Export`.

Typora cannot automatically choose an export preset from the active editor theme. When using unrelated themes, keep using the built-in `PDF` item with `Current Theme`. Users who use only one Lumen palette need to create only its corresponding preset.

## Fonts

Lumen does not bundle fonts. It uses locally installed fonts with complete fallback chains:

- Reading and headings: `Times New Roman`, `Georgia`, Kai-style Chinese fonts, `Microsoft YaHei`, `serif`
- Interface and labels: `Segoe UI`, `Microsoft YaHei`, `sans-serif`
- Code: `JetBrains Mono`, `Cascadia Code`, `Fira Code`, `SFMono-Regular`, `Consolas`

Windows default fonts are sufficient. Installing **JetBrains Mono** is recommended for the intended code appearance; Cascadia Code and Fira Code are suitable alternatives. Chinese body text falls back to a Kai-style font or Microsoft YaHei according to the system.

Missing optional fonts do not break the layout, but they change its character. PDF export uses fonts available on the exporting device, so check pagination and text width when delivering files across devices.

## Installation

1. Download or clone this repository.
2. In Typora, open `File` -> `Preferences` -> `Appearance`.
3. Click `Open Theme Folder`.
4. Copy the four entry files and the `lumen-series` folder from `src` into the theme folder.
5. Restart Typora and choose a Lumen theme from the `Themes` menu.

```text
themes/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
```

## File Structure

```text
src/                              Theme entry points and shared base styles
scripts/validate-theme.ps1        Theme and release contract validation
assets/preview/                   English and Chinese 4K posters
tools/poster/                     Deterministic bilingual poster source and renderer
```

Regenerate both posters with:

```powershell
node tools/poster/render.mjs
```

The renderer starts a temporary local server, verifies the `3840 x 1920` layout and page boundaries with Playwright, writes both PNG files, and then closes the server.

## Development And Validation

```powershell
pwsh -NoProfile -File scripts/validate-theme.ps1
```

If `pwsh` is unavailable, run `powershell -NoProfile -ExecutionPolicy Bypass -File scripts\validate-theme.ps1` in Windows PowerShell.

- Preview all four themes with `Theme_Test_Kitchen_Sink.md`.
- Check common Windows scaling settings and narrow-window layouts.
- Check links, selection, caret, keyboard focus, source code mode, and sidebar active states.
- Check compact and wide tables, local horizontal scrolling, cell focus, and Typora's table toolbar and resize grid.
- Check long links, long code, formulas, and Mermaid.
- Export A4 PDFs and inspect pagination, font substitution, table wrapping, and code-block splitting.

## Future Directions

After Azure and Forest stabilize, Lumen Graphite will test whether semantic tokens can expand efficiently into a near-achromatic professional theme. Lumen Burgundy is a later editorial and literary candidate and is outside the current release scope.

## License

[MIT](LICENSE)
