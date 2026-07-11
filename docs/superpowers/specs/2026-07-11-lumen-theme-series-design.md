# Lumen Theme Series Design

## Purpose

Evolve the existing Azure Series into Lumen Series: a quieter, modern Typora theme family with a shared design system, refined Azure colors, and a new Forest color family. The result must remain elegant, readable, Windows-friendly, and reliable when exported to PDF.

## Scope

This design covers four themes:

- Lumen Azure Light
- Lumen Azure Dark
- Lumen Forest Light
- Lumen Forest Dark

It also covers the shared CSS architecture, typography, component refinements, README updates, test content, and PDF verification.

The repository and installed theme structure will migrate directly to Lumen. No Azure compatibility entry point or legacy directory will remain. The repository may be renamed to `lumen-typora-theme` after the local migration.

The preview poster must be redesigned for all four themes, but poster production is deferred until the user selects the image-generation tool and provides further direction. The implementation must not silently reuse the current Azure poster as the final Lumen artwork.

## Naming

`Azure` has an explicit blue-color meaning, so it becomes a color-family name rather than the umbrella brand. `Lumen` is the neutral family name because it conveys light, clarity, and readable visual hierarchy without binding the theme to one hue.

Theme filenames and displayed names will be:

```text
lumen-azure-light.css   -> Lumen Azure Light
lumen-azure-dark.css    -> Lumen Azure Dark
lumen-forest-light.css  -> Lumen Forest Light
lumen-forest-dark.css   -> Lumen Forest Dark
```

## File Architecture

The source layout will be:

```text
src/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
```

Each entry file imports `lumen-series/_base.css`, defines semantic tokens, and contains only the small number of overrides that are genuinely specific to its light or dark color mode.

The shared base owns typography, spacing, component structure, responsive behavior, Typora UI selectors, and print rules. It must not contain hard-coded Azure blue or Forest green values. Neutral values may be literal only when they are mode-independent, such as the red, yellow, and green macOS window controls.

## Semantic Tokens

The primary token layer is purpose-based rather than component-based:

```css
--color-bg
--color-surface
--color-surface-muted
--color-text
--color-text-muted
--color-heading
--color-accent
--color-accent-strong
--color-accent-interactive
--color-accent-soft
--color-border
--color-selection
--color-focus
--shadow-subtle
--shadow-elevated
```

Component-specific tokens are allowed only where a component has a distinct semantic need that cannot be expressed by the shared layer. Repeated transparent variants for the sidebar, table of contents, and metadata block should be derived from the primary tokens instead of copied into every entry file.

All color-dependent rules in the current base file must be audited. Existing literal Azure values in selections, inline markers, headings, and UI states must move into entry-file tokens.

## Color Direction

### Lumen Azure

Azure retains its clear, rational, modern identity. The existing visual character is refined rather than replaced.

- Blue owns brand identity, links, navigation, selection, focus, and active indicators.
- Cyan is limited to code syntax and does not compete as a second general-purpose accent.
- Light mode uses neutral white surfaces with restrained cool-blue tints.
- Dark mode uses a neutral charcoal background rather than a large blue field.
- Blue gradients, glows, and shadows are reduced in favor of border and surface contrast.

### Lumen Forest

Forest combines the approved Deep Forest Emerald direction with the modern clarity of Pine Teal.

- Deep forest emerald owns headings, stable component accents, and brand identity.
- Pine teal is reserved for interactive states such as links, hover, selection, focus, and caret.
- Light mode remains close to a neutral paper white with subtle cool-green surfaces; it must not become an all-green reading canvas.
- Dark mode uses charcoal with a very slight green bias, not pure black and not a saturated dark-green field.
- The theme must feel modern and precise rather than rustic, terminal-like, or overtly ecological.

## Component Language

Azure and Forest share identical component dimensions, spacing, and behavior. Color changes atmosphere without changing the reading rhythm or interaction model.

### Visual Hierarchy

- Body text and headings are the first visual layer.
- Color serves navigation, emphasis, and state rather than decorating every component.
- Content cards use a default radius near `6px`; larger radii remain limited to UI contexts where Typora already establishes them.
- Borders and subtle surface differences replace most persistent shadows.
- Elevated shadows remain for images, overlays, and genuinely floating elements.
- Decorative gradients and glows are removed unless they communicate an active or focus state.

### Blockquotes

The oversized quotation-mark watermark is removed. A blockquote uses measured padding, a subtle surface, a thin border, and a stronger left accent. Typography and line height provide elegance without ornamental competition.

### Table Of Contents And Metadata

The table of contents and YAML metadata remain structured components, but lose strong gradients, large shadows, and halos. Compact labels, clear indentation, restrained active rows, and fine borders preserve navigation and information hierarchy.

### Code

Code fences retain the small red, yellow, and green window controls because they provide established recognition. The container uses a smaller radius, a thin border, and a quieter header surface. Syntax highlighting remains multicolor and semantic in both dark themes instead of being recolored into a monochrome brand palette.

### Sidebar And Interaction

The selected file and active outline item use an accent indicator, a soft surface, and clear text color without translation or glow that makes the layout feel unstable. Hover, focus, selection, caret, and active-line states each remain independently visible.

### Mermaid

Dark-mode Mermaid styling must target meaningful element groups rather than force the same fill onto every SVG text node. Diagram text, grid lines, labels, and task blocks receive separate semantic colors to preserve legibility without flattening Mermaid's own visual hierarchy.

## Typography

The existing typography is a defining feature and must be preserved through three reusable font tokens:

```css
--font-reading: "Times New Roman", "Georgia", "KaiTi", "SimKai", "STKaiti", "Microsoft YaHei", serif;
--font-ui: "Segoe UI", "Microsoft YaHei", sans-serif;
--font-code: "JetBrains Mono", "Cascadia Code", "Fira Code", "SFMono-Regular", Consolas, monospace;
```

Reading content and headings use the serif and Chinese-reading stack. Typora chrome, compact labels, metadata, and navigation use the UI stack. Code fences and inline code use the code stack. Blockquotes may prefer KaiTi through the reading stack, but must retain complete fallbacks.

Scattered declarations that name only `JetBrains Mono`, `Times New Roman`, or another single font must be replaced with these tokens so missing fonts do not cause inconsistent fallback behavior.

The README must include a Fonts section with these requirements:

- Fonts are not bundled; the theme uses locally installed fonts and complete fallback stacks.
- Windows default fonts are sufficient and no installation is mandatory.
- JetBrains Mono is recommended for the intended code appearance.
- Cascadia Code and Fira Code are supported alternatives.
- Chinese text falls back through KaiTi-family fonts and Microsoft YaHei according to system availability.
- Missing optional fonts change the local appearance but must not break layout.
- PDF export uses fonts available on the exporting device, so cross-device deliverables should be checked for substitution.

## Dark Modes

Both dark modes avoid pure black and pure white to reduce eye strain. Surfaces are separated through controlled lightness and borders, with weaker shadows than light mode. Normal body text must remain neutral enough for sustained reading.

Lumen Azure Dark uses blue for product and interaction states. Lumen Forest Dark uses forest emerald for stable accents and brighter pine teal for interaction. Neither theme uses brand colors for all text or all component backgrounds.

## Accessibility And Verification

Color contrast targets WCAG AA:

- Normal text: at least `4.5:1` against its background.
- Large text and meaningful non-text boundaries: at least `3:1`.
- Interactive states must not rely only on a small hue shift.

Verification covers all four themes with `Theme_Test_Kitchen_Sink.md` and appropriate showcase content. Checks include:

- Typora preview at 1080p and high DPI
- Narrow editor windows
- Heading hierarchy and long-form reading
- Links, selection, caret, focus, hover, and active states
- Lists, task lists, tables, long words, and long URLs
- Code fences, inline code, syntax highlighting, and long lines
- Blockquotes, table of contents, and YAML metadata
- Images, formulas, and Mermaid diagrams
- A4 PDF export, pagination, page edges, table wrapping, and code-block splitting
- Static search confirming the shared base contains no brand-color literals
- Static search confirming old Azure filenames and paths are gone outside migration history or release notes

## Documentation And Release Assets

README content will be renamed from Azure Series to Lumen Series and explain the four-theme matrix, installation paths, font behavior, PDF strengths, and visual philosophy. Test and showcase documents will use Lumen naming.

The old Azure poster remains only as a temporary historical asset while implementation is underway. A new four-theme Lumen poster is required before the visual release is considered complete, but its production belongs to a later user-directed phase after the image tool is selected.

## Future Color Roadmap

The current release remains limited to Azure and Forest so the shared system can be refined against two distinct color identities before it is generalized further.

`Lumen Graphite` is the preferred next family. Its near-achromatic, professional character would add a focused writing mode while serving as an architectural test: a well-designed semantic token layer should allow Graphite Light and Dark to be introduced primarily through new entry-file values, with little or no component CSS duplication.

`Lumen Burgundy` is a later candidate. Muted wine and pomegranate accents could provide a more editorial and literary identity, but red must remain a limited accent rather than a large reading surface or pervasive emphasis color.

Neither future family is part of the present implementation or verification scope. Their eventual design requires a separate brainstorming, specification, and visual review cycle.

## Non-Goals

- Preserving old Azure filenames or directory compatibility
- Adding color families beyond Azure and Forest in the current release
- Replacing the existing reading-font character with a generic sans-serif design
- Bundling or redistributing font files
- Turning Forest into a terminal-green or high-saturation theme
- Producing the new poster before the user specifies the image workflow
