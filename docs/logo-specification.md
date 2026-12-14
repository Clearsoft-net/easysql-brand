# esql — Logo Specification

> Brand usage guide · Version 2.0 (Monochrome Edition)
> A Clearsoft Product

---

## 1. Color Palette

The **esql** visual identity is strictly monochrome — pure black and pure white contrast with neutral gray structural surfaces. No chromatic colors, tints, or gradients belong to the brand marks.

### Primary Brand Colors

| Element | Dark mode | Light mode |
|---|---|---|
| Primary canvas / background | `#000000` (Pure Black) | `#FFFFFF` (Pure White) |
| Original outline mark & wordmark | `#FFFFFF` (Pure White) | `#000000` (Pure Black) |
| Solid mark tile fill | `#FFFFFF` (Pure White) | `#000000` (Pure Black) |
| Solid mark Dual Join cutout | `#000000` (Pure Black) | `#FFFFFF` (Pure White) |

### Neutral UI & Loader Surfaces

| Token / Role | Hex | Usage |
|---|---|---|
| Surface Black (`Neutral 950`) | `#0A0A0A` | Elevated dark surfaces, cards, sidebars |
| Elevated Neutral (`Neutral 900`) | `#171717` | Controls, interactive badges, pills |
| Hairline Border (`Neutral 800`) | `#262626` | Dividers, card borders in dark mode |
| Light Track (`Neutral 200`) | `#E5E5E5` | Light-mode loader tracks, subtle dividers |
| Muted Neutral (`Neutral 400`) | `#A3A3A3` | Secondary text and technical metadata |
| Dark loader track | `#FFFFFF` at `14%` opacity | Indeterminate bar and orbit tracks on `#000000` |

---

## 2. Typography

| Element | Typeface | Weight | Details |
|---|---|---|---|
| Wordmark (`esql`) | **JetBrains Mono** | Bold (700) | Always lowercase `esql`, `letter-spacing: -0.025em` |
| UI & Documentation | **Inter** | 400–800 | Clean sans-serif interface copy |
| Code & SQL Context | **JetBrains Mono** | 500–700 | Queries, tokens, schema labels |

- **Fallback:** `ui-monospace, SFMono-Regular, Menlo, monospace` (wordmark / code) and `system-ui, -apple-system, sans-serif` (UI).
- All shipped SVGs in `logo/exports/svg/` and `icon/exports/svg/` are outlined paths and render identically without installed fonts. **JetBrains Mono Bold** (weight `700`) is required only when regenerating exports from `logo/source/`.

---

## 3. Logo Proportions

The **Dual Join** mark consists of two `18×14` rectangular table nodes positioned at `(19, 21)` and `(43, 45)` inside an `80×80` icon frame, linked by two `3.5 px` miter-joined orthogonal paths (`M37 28H52V45` and `M28 35V52H43`, always with `fill="none"`).

- **Original (`01`–`04`, `07o`–`08o`)** wraps the Dual Join circuit in a `72×72` transparent rounded square (`rx="16"`) with a `2.5 px` stroke.
- **Solid (`01s`–`04s`, `07`–`08`)** fills the `72×72` rounded square (`rx="16"`) and knocks the Dual Join circuit out in the opposing contrast color.

### Horizontal (`01`/`02` & `01s`/`02s`) — master viewBox `210×120`

```
←———————— 210px ————————→
┌────────────────────────┐
│                        │
│  [▣]   esql            │
│  72px   ↑              │
│         36px Bold      │
│                        │
└────────────────────────┘
```

| Element | Size | Reference |
|---|---|---|
| Dual Join tile | `72×72` | `x="12" y="24" rx="16"`, stroke `2.5px` (Original) or filled (Solid) |
| Table nodes | `18×14` | `(27, 41)` and `(51, 65)` |
| Join connectors | `3.5px` stroke | `M45 48H60V65` and `M36 55V72H51`, `fill="none" stroke-linejoin="miter"` |
| Wordmark `esql` | `36px` | `x="104" y="70"`, JetBrains Mono Bold 700, `letter-spacing="-0.025em"` |

### Stacked (`03`/`04` & `03s`/`04s`) — master viewBox `160×144`

```
┌────── 160px ──────┐
│                   │
│       [▣]         │  ← tile 72×72, centered (x=44, y=12)
│                   │
│       esql        │  ← 32px Bold, centered (x=80, y=122)
│                   │
└───────────────────┘
       144px height
```

### Text only (`05` / `06`) — master viewBox `140×56`

```
←——— 140px ———→
┌──────────────────┐
│                  │
│       esql       │  ← 40px Bold, centered (x=70, y=38)
│                  │
└──────────────────┘
       56px height
```

### Icon only (`07`/`08` & `07o`/`08o`) — `80×80`

```
┌─── 80px ───┐
│            │
│    [▣]     │  ← tile 72×72 (x=4, y=4, rx=16)
│            │
└────────────┘
```

- **Solid icons (`07` / `08`)** are the default for app icons, taskbars, favicons, and avatars (`08` uses a `#000000` tile with `#FFFFFF` circuit for universal light/desktop contrast; `07` uses `#FFFFFF` tile with `#000000` circuit for dark themes).
- **Original Outline icons (`07o` / `08o`)** use a transparent `2.5 px` stroke tile and circuit for subtle UI surfaces.
- **Small cut (`16×16` and `24×24`):** dedicated pixel-grid cut on a `16×16` viewBox (`rx="3.5"` full-bleed for Solid; `15×15 rx="3"` `1px` stroke for Outline) with `5×3` nodes at `(2, 3)` and `(9, 10)` and `1 px` paths aligned to half-integer centers (`M7 4.5H11.5V10`, `M4.5 6V11.5H9`).

> The dimensions above are the master viewBox in `logo/source/`. Distribution SVGs in `logo/exports/svg/` are cropped to the artwork (including half stroke widths) plus an 8 px transparent border at 1× — horizontal `193×92` (Original) / `191×88` (Solid), stacked `92×134` (Original) / `88×132` (Solid), text-only `105×54` — so the SVG and the 1× PNG share the same canvas. PNGs use `-trim +repage -bordercolor none -border 8` at 1× (16 px at 2×, 24 px at 3×). Icons keep the full canvas (`80×80`, `16×16`, or `108×108`) because their sizes are absolute. The `-bg` sources use the distribution crop viewBox so the opaque canvas matches the export exactly.

---

## 4. Clear Space

- Maintain minimum clear space around any logo lockup equal to the cap-height of the `l` in `esql`.
- No element (text, icon, border, or container edge) may enter that buffer.

---

## 5. Minimum Size

| Variation | Recommended minimum |
|---|---|
| Horizontal (`01`/`02`, `01s`/`02s`) | `120px` width |
| Stacked (`03`/`04`, `03s`/`04s`) | `72px` width |
| Text only (`05`/`06`) | `64px` width |
| Icon only (`07`/`08`, `07o`/`08o`) | `16px` (uses small cut below `32px`) |

Below `64px` width, switch to the icon-only mark (`07`/`08`). All exports at `16×16` and `24×24` (plus ICO frames `16/20/24`, `favicon.svg`, and the `16px` ICNS frame) automatically use the pixel-grid small cut.

---

## 6. Tile Geometry & Border Radius

The official Dual Join tile is a **72×72 px rounded square** with `rx="16"` corner radius (`~22.2%` of width), paired with the orthogonal Dual Join circuit.

Rectangular UI containers, cards, and layout surfaces inherit this **~22.2%** corner ratio ($R \approx 0.222 \times \text{size}$):

### Brand Container Ratio (~22.2%)

| Container Size | Corner Radius | Application |
|---|---|---|
| **16×16 px** | `3.5px` | Browser favicon (Solid small-size cut) |
| **24×24 px** | `5px` | Compact menus, icon buttons |
| **32×32 px** | `7px` | Toolbar items, small avatars |
| **48×48 px** | `10px` | Integration cards, database connectors |
| **64×64 px** | `14px` | Feature highlights, dialogs |
| **72×72 px** | `16px` | **Reference brand tile (`rx="16"`)** |
| **128×128 px** | `28px` | Web store listing, splash screen |
| **256×256 px** | `56px` | Desktop app icon (macOS / Windows) |
| **512×512 px** | `112px` | PWA splash, App Store listing |

### UI Design System Scale

| Token | Value | Recommended Usage |
|---|---|---|
| `--radius-none` | `0px` | Dense SQL data tables, splitters, connected tabs |
| `--radius-xs` | `4px` | SQL type badges (`VARCHAR`, `INT`), compact tooltips, tree nodes |
| `--radius-sm` | `6px` / `8px` | Form inputs, select menus, secondary buttons, context menus |
| `--radius-md` | `10px` / `12px` | Primary buttons (CTAs), query editors, SQL code blocks |
| `--radius-lg` | `16px` | Main dashboard cards, side sheets, modal dialogs *(matches `rx="16"` tile)* |
| `--radius-xl` | `24px` | Hero feature containers, callout panels |
| `--radius-full` | `9999px` | Status badges, pills, circular action buttons |

### Concentric Nesting Rule

$$\text{Inner Radius} = \text{Outer Radius} - \text{Padding}$$

---

## 7. Don'ts

- ❌ Don't introduce chromatic colors, brand gradients, drop shadows, outer glows, or bevels
- ❌ Don't stretch, skew, rotate, or distort the Dual Join tile proportions
- ❌ Don't write `ESQL`, `eSQL`, or `EasySQL` in the wordmark — the mark is always lowercase `esql`
- ❌ Don't substitute another font for **JetBrains Mono Bold** in the wordmark
- ❌ Don't remove `fill="none"` from the L-shaped connector `<path>` elements (otherwise SVG renderers fill diagonal corner triangles)
- ❌ Don't use the `80×80` icon cut at `16 px` or `24 px` — always use the dedicated small cut
- ❌ Don't add taglines, badges, or separators between the Dual Join mark and `esql`
- ❌ Don't place dark-mode white assets on light surfaces or light-mode black assets on dark surfaces

---

## 8. Files

Editable text sources live in `logo/source/` and `icon/source/`. Outlined distribution SVGs live in `logo/exports/svg/` and `icon/exports/svg/`. Logo PNGs ship at `1×`/`2×`/`3×` in `logo/exports/png/`; icon PNGs ship at `16×16` to `1024×1024` in `icon/exports/png/<size>x<size>/`; multi-resolution `.ico` files live in `icon/exports/ico/`; platform packages live in `icon/exports/web/` and `icon/exports/macos/AppIcon.icns`; social previews live in `social/exports/`.

| File | Description |
|---|---|
| `logo/exports/svg/01-dark-horizontal.svg` | Horizontal (Dark, Original outline) |
| `logo/exports/svg/02-light-horizontal.svg` | Horizontal (Light, Original outline) |
| `logo/exports/svg/01-dark-horizontal-solid.svg` | Horizontal (Dark, Solid tile) |
| `logo/exports/svg/02-light-horizontal-solid.svg` | Horizontal (Light, Solid tile) |
| `logo/exports/svg/03-dark-stacked.svg` | Stacked (Dark, Original outline) |
| `logo/exports/svg/04-light-stacked.svg` | Stacked (Light, Original outline) |
| `logo/exports/svg/03-dark-stacked-solid.svg` | Stacked (Dark, Solid tile) |
| `logo/exports/svg/04-light-stacked-solid.svg` | Stacked (Light, Solid tile) |
| `logo/exports/svg/05-dark-text-only.svg` | Wordmark only — dark mode (`#FFFFFF`) |
| `logo/exports/svg/06-light-text-only.svg` | Wordmark only — light mode (`#000000`) |
| `logo/exports/svg/*-bg.svg` (10 variants) | Opaque `#000000` / `#FFFFFF` SVG lockups (no rasters) |
| `icon/exports/svg/07-dark-icon-only.svg` | Icon — Dark Solid (`#FFFFFF` tile, `#000000` circuit) |
| `icon/exports/svg/08-light-icon-only.svg` | Icon — Light/Universal Solid (`#000000` tile, `#FFFFFF` circuit) |
| `icon/exports/svg/07-dark-icon-only-outline.svg` | Icon — Dark Original Outline (`#FFFFFF` stroke/circuit) |
| `icon/exports/svg/08-light-icon-only-outline.svg` | Icon — Light Original Outline (`#000000` stroke/circuit) |
| `icon/exports/svg/07-dark-icon-small.svg` | `16/24 px` small cut — Dark Solid |
| `icon/exports/svg/08-light-icon-small.svg` | `16/24 px` small cut — Light Solid |
| `icon/exports/svg/07-dark-icon-small-outline.svg` | `16/24 px` small cut — Dark Outline |
| `icon/exports/svg/08-light-icon-small-outline.svg` | `16/24 px` small cut — Light Outline |
| `icon/exports/svg/maskable-icon.svg` | Maskable PWA icon — full-bleed `#000000` + `#FFFFFF` Dual Join |
| `icon/exports/svg/adaptive-icon-foreground.svg` | Android adaptive icon — transparent `#FFFFFF` Dual Join foreground |
| `icon/exports/svg/adaptive-icon-background.svg` | Android adaptive icon — solid `#000000` background |
| `icon/exports/svg/themed-icon.svg` | Android themed icon — single-color Dual Join (system-tinted) |
| `social/exports/og-image.svg` | Open Graph card — `1200×630` (`#000000`) |
| `social/exports/avatar.svg` | Social avatar — `512×512` (`#000000` + `07-dark-icon-only`) |

---

## 9. Loaders

Loaders are transient monochrome UI states, never decoration. Every loader uses strictly `#000000`, `#FFFFFF`, and `#E5E5E5` (`#FFFFFF` at `14%` opacity for dark tracks).

### Construction

- No gradients (`linearGradient`/`radialGradient`/`stop`), shadows, glows, blurs, or chromatic colors.
- `02-join-pulse-*` keeps the `72×72` `rx="16"` Solid tile static and upright while sequentially pulsing `.node-a`, `.link-top`, `.node-b`, and `.link-bot`.
- Colors are placed directly as element attributes so static posters (which strip `<style>`) render cleanly.

### Motion

| Loader | Duration | Easing | Notes |
|---|---|---|---|
| `01-orbit-{dark,light}` | `1.2 s` | `linear` | Continuous arc rotation over neutral track |
| `02-join-pulse-{dark,light}` | `1.8 s` | `ease-in-out` | `0.2 s` sequential stagger across the 4 Dual Join parts |
| `03-query-bar-{dark,light}` | `1.4 s` | `cubic-bezier(.45, 0, .2, 1)` | Indeterminate bar across dark or `#E5E5E5` track |
| `04-dots-{dark,light}` | `1.2 s` | `ease-in-out` | Three monochrome dots, `120 ms` stagger |
| `05-splash-{dark,light}` | `1.4 s` | `cubic-bezier(.45, 0, .2, 1)` | Solid Dual Join tile + query bar; app boot only |

- Keep one loader per view and pair it with a text status (`role="status"`).
- Never rotate the Dual Join tile or use the `esql` wordmark as a spinner.

### Formats & Reduced Motion

- **SVG** — resolution-independent source with embedded CSS animations and `@media (prefers-reduced-motion: reduce)`.
- **WebP** — `2×`, `25 fps`, animated WebP with alpha. **Default raster format for UI.**
- **GIF** — `2×`, `25 fps`, transparent 256-color/1-bit-alpha compatibility fallback.

Swap the static poster (`loaders/static/`) via `<picture>` when `prefers-reduced-motion: reduce` matches:

```html
<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="loaders/static/01-orbit-dark-static.svg">
  <img src="loaders/exports/webp/01-orbit-dark.webp" width="48" height="48" alt="">
</picture>
```

### Sizes & Files

- `01-orbit-{dark,light}`: `16–64 px`
- `02-join-pulse-{dark,light}`: `48–160 px`
- `03-query-bar-{dark,light}`: full width
- `04-dots-{dark,light}`: `16–40 px` tall; inline with status text
- `05-splash-{dark,light}`: `120–240 px` wide; app boot only

| File | Description |
|---|---|
| `loaders/01-orbit-{dark,light}.svg` | Monochrome orbit spinner (dark / light) |
| `loaders/02-join-pulse-{dark,light}.svg` | Dual Join sequential pulse (dark / light) |
| `loaders/03-query-bar-{dark,light}.svg` | Query progress bar (dark / light) |
| `loaders/04-dots-{dark,light}.svg` | Three-dot inline indicator (dark / light) |
| `loaders/05-splash-{dark,light}.svg` | Boot splash composition (dark / light) |
| `loaders/static/*-static.svg` | Static reduced-motion posters (`make loaders`) |
| `loaders/exports/webp/*.webp` | Animated WebP exports with alpha (`make animated`) |
| `loaders/exports/gif/*.gif` | GIF exports (`make animated`) |

All loaders are validated by `make check` (monochrome palette, no text/scripts/filters/gradients, and static-poster freshness) and `make check-animated`.
