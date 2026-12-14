# AGENTS.md

Project instructions for AI agents working in this repository.

## What this is

**esql** Monochrome Edition brand kit (a Clearsoft product): Dual Join logos,
icons, platform packages, social cards, and monochrome loaders, plus the build
pipeline that generates every export.

Full brand guide: [`docs/logo-specification.md`](docs/logo-specification.md).
Public index: [`README.md`](README.md). Interactive showcase: `index.html`.
All assets are governed by the Clearsoft Brand & Trademark License
([`LICENSE`](LICENSE)).

## Layout

```
README.md                       Public brand kit index
AGENTS.md                       This file
LICENSE                         Clearsoft Brand & Trademark License
Makefile                        Export pipeline
docs/logo-specification.md      Brand usage guide (v2.0 Monochrome Edition)
logo/
  source/                       Editable text SVGs (Original, Solid, -bg)
  exports/svg/                  Outlined distribution SVGs (cropped + 8px border)
  exports/png/{1x,2x,3x}/       Logo rasters
icon/
  source/                       Editable icon SVGs (Solid 07/08, Outline 07o/08o, small, platform)
  exports/svg/                  Outlined distribution SVGs (full canvas)
  exports/png/<size>x<size>/    16-1024 px rasters
  exports/ico/                  Windows ICOs (16-256)
  exports/web/                  favicon, PWA, maskable, adaptive, themed, Apple touch, Android
  exports/macos/AppIcon.icns    macOS icon
loaders/                        Animated monochrome SVG loaders (dark/light variants)
  static/                       Generated reduced-motion posters
  exports/{gif,webp}/          Generated animated compatibility exports
social/
  exports/                      Generated Open Graph card and social avatar (SVG/PNG)
scripts/export.py               Raster, platform, loader and social export pipeline
scripts/loaders.json            Loader dimensions/durations for animated exports
scripts/loaders.py              Static loader poster generation
scripts/loaders_animated.mjs    Chrome/FFmpeg animated export
scripts/check_animated.py       Animated loader validation
scripts/outline.py              Text-to-path step (source -> exports/svg)
index.html                      Static brand showcase (served from repo root)
```

`variants/` is gitignored scratch for design comparisons; do not commit it.
Download links in `index.html` and docs use relative paths so copied URLs
preserve the hosting origin.

## Build

```sh
make              # show available targets (default goal: help)
make help         # show available targets
make all          # regenerate all exports and loader posters, then run check
make animated     # export GIF/WebP into loaders/exports/
make check        # validate rasters, platform layers, social cards, ICO/ICNS frames, and loaders
make check-animated # validate animated loader dimensions, frames, loops and alpha
make clean        # delete generated exports, social cards, loader posters and animated formats
make ico          # Windows ICOs
make icons        # icon PNGs 16-1024
make loaders      # generate the static loader posters in loaders/static/
make logos        # logo PNGs 1x/2x/3x
make macos        # AppIcon.icns
make outline      # rebuild logo/exports/svg/ and icon/exports/svg/ from source/
make platform     # favicon/PWA/maskable/adaptive/themed/Apple/Android set
make serve        # serve the brand showcase locally on http://127.0.0.1:8000 (PORT=...)
make social       # Open Graph card and social avatar in social/exports/
```

- `make all` requires ImageMagick 7 (built with librsvg) and Python 3.8+.
- `make animated` requires Node 22+, Chrome/Chromium and FFmpeg; `make check-animated` requires `ffprobe`.
- `make outline` requires HarfBuzz (`hb-shape`), fontTools, and **JetBrains Mono Bold** (TTF with `OS/2.usWeightClass == 700`). `scripts/outline.py` validates both family and weight via `fc-match` + `TTFont` so it cannot silently fall back to SemiBold (600) or Regular.
- Outputs are byte-reproducible; PNG date chunks are excluded.

## Release

Manual, no CI: validate, then tag and publish with `gh`.

1. From a clean `main`, `make outline && make all` must leave `git status` clean,
   and `make check` plus `make check-animated` must pass.
2. Tag and publish in one step on the `main` commit (`v3.0.0` for the esql Monochrome Edition refresh):

```sh
git archive --format=zip --prefix=brand-kit/ -o /tmp/easysql-brand-kit.zip \
  HEAD README.md LICENSE docs logo/exports icon/exports loaders social/exports
gh release create vX.Y.Z /tmp/easysql-brand-kit.zip --target <sha> \
  --title "esql Brand Kit vX.Y.Z" --latest --notes-file -
```

- Bump the major when a pinned asset changes shape or file (`v3.0.0` = `esql` Monochrome Edition / Dual Join).
- `easysql-brand-kit.zip` ships distribution only (`README.md`, `LICENSE`, `docs/`, `*/exports/`, `loaders/`, `social/`); sources, `scripts/`, `Makefile`, and `index.html` stay in the repo.
- Publish the release directly (never draft); `gh` requires `repo` scope on `Clearsoft-net/easysql-brand`.

## Source vs exports

- Edit only `*/source/`. `*/exports/` is generated; never hand-edit it.
- `logo/source/` SVGs use live `<text>` (`JetBrains Mono`, `700`, `letter-spacing="-0.025em"`). After editing a source, run `make outline` then `make all`.
- `logo/exports/svg/` files are cropped to artwork (including stroke half-widths) with an 8 px transparent border at 1× (`193×92` horizontal Original, `191×88` horizontal Solid, `92×134` stacked Original, `88×132` stacked Solid, `105×54` wordmark); icon SVGs keep the full canvas. The `-bg` sources use the distribution crop viewBox and `<rect x="..." y="..." width="100%" height="100%">`.
- `loaders/*.svg` are animated sources; `loaders/static/` is generated by `make loaders` and `loaders/exports/` by `make animated`.
- `social/exports/` is generated by `make social`.

## Brand hard constraints

- The wordmark is strictly lowercase **`esql`** — never `ESQL`, `eSQL`, `EasySQL`, or `Easy SQL`. No subtitle, tagline, or separator.
- Typography: **JetBrains Mono Bold (700)** with `-0.025em` tracking for `esql`.
- Palette is strictly monochrome: `#000000` (Pure Black), `#FFFFFF` (Pure White), and neutral grays (`#0A0A0A`, `#171717`, `#262626`, `#E5E5E5`, `#A3A3A3`). Zero chromatic accents, gradients, shadows, or glows.
- Dual Join mark: `72×72` rounded tile (`rx="16"`) with two `18×14` nodes and `3.5 px` miter orthogonal paths. Always keep explicit `fill="none"` on stroked `<path>` and `<rect>` elements so SVG renderers never fill L-corner triangles.
- **Solid (`07`/`08`)** is the default for icons, favicons, app bundles (`AppIcon.icns`, `apple-touch-icon.png`, Android), and social avatars (`08` `#000000` tile for universal/light/desktop; `07` `#FFFFFF` tile for dark). **Original (`01`–`04`, `07o`–`08o`)** uses a transparent `2.5 px` outline frame.
- `16 px` and `24 px` icons use the pixel-grid small cuts (`icon/source/*-small*.svg`); `32 px` and up use the `80×80` icons.
- Loaders allow only `#000000`, `#FFFFFF`, `#E5E5E5` (`#FFFFFF` at 14% opacity for dark tracks), must keep `fill`/`stroke` attributes inline for static posters, and ship a static poster in `loaders/static/` (`<picture>` for `prefers-reduced-motion`). WebP is the default animated loader format; GIF is the fallback.

## Conventions

- Documentation, code comments, and commit messages: English.
- Conventional commits (`feat:`, `fix:`, `docs:`, `chore:`), imperative.
- Do not commit `variants/` or hand-edit generated exports (`*/exports/`, `loaders/static/`, `loaders/exports/`).
- Do not push or tag without explicit permission.
