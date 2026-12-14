# esql Brand Kit — export pipeline
#
# Requires ImageMagick 7 (built with librsvg) and Python 3.8+.
# `make all` regenerates every raster, platform and social export and validates the result.

MAGICK ?= magick
PYTHON ?= python3
PORT ?= 8000
export MAGICK

EXPORT = $(PYTHON) scripts/export.py

.DEFAULT_GOAL := help

.PHONY: help all animated check check-animated clean ico icons loaders logos macos outline platform serve social

help: ## Show this help message
	@echo "esql Brand Kit — export pipeline"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  help            Show this help message"
	@echo "  all             Regenerate all exports and loader posters, then run check"
	@echo "  animated        Export animated GIF and WebP into loaders/exports/"
	@echo "  check           Validate rasters, platform layers, social cards, ICO/ICNS frames, and loaders"
	@echo "  check-animated  Validate animated loader dimensions, frames, loops, and alpha"
	@echo "  clean           Delete generated exports, social cards, loader posters, and animated formats"
	@echo "  ico             Build Windows multi-resolution ICOs (16-256)"
	@echo "  icons           Render icon PNGs (16x16 to 1024x1024)"
	@echo "  loaders         Generate static loader posters in loaders/static/"
	@echo "  logos           Render logo PNGs at 1x, 2x, and 3x"
	@echo "  macos           Build macOS AppIcon.icns"
	@echo "  outline         Rebuild logo/exports/svg/ and icon/exports/svg/ from source/"
	@echo "  platform        Build favicon, PWA, maskable, adaptive, themed, Apple touch, and Android set"
	@echo "  serve           Serve the brand showcase locally on http://127.0.0.1:$(PORT)"
	@echo "  social          Build Open Graph card and social avatar in social/exports/"

all: ## Regenerate all exports and loader posters, then run check
	$(PYTHON) scripts/loaders.py
	$(EXPORT) all

animated: ## Export animated GIF and WebP into loaders/exports/
	node scripts/loaders_animated.mjs

check: ## Validate rasters, platform layers, social cards, ICO/ICNS frames, and loaders
	$(EXPORT) check

check-animated: ## Validate animated loader dimensions, frames, loops, and alpha
	$(PYTHON) scripts/check_animated.py

clean: ## Delete generated exports, social cards, loader posters, and animated formats
	rm -rf logo/exports/svg logo/exports/png icon/exports/svg icon/exports/png icon/exports/ico icon/exports/web icon/exports/macos social loaders/static loaders/exports

ico: ## Build Windows multi-resolution ICOs (16-256)
	$(EXPORT) ico

icons: ## Render icon PNGs (16x16 to 1024x1024)
	$(EXPORT) icons

loaders: ## Generate static loader posters in loaders/static/
	$(PYTHON) scripts/loaders.py

logos: ## Render logo PNGs at 1x, 2x, and 3x
	$(EXPORT) logos

macos: ## Build macOS AppIcon.icns
	$(EXPORT) macos

outline: ## Rebuild logo/exports/svg/ and icon/exports/svg/ from source/
	$(PYTHON) scripts/outline.py

platform: ## Build favicon, PWA, maskable, adaptive, themed, Apple touch, and Android set
	$(EXPORT) platform

serve: ## Serve the brand showcase locally on http://127.0.0.1:$(PORT)
	@echo "Serving brand showcase at http://127.0.0.1:$(PORT)"
	@if [ -n "$$DISPLAY$$WAYLAND_DISPLAY" ] && command -v xdg-open >/dev/null 2>&1; then (sleep 1 && xdg-open "http://127.0.0.1:$(PORT)") >/dev/null 2>&1 & elif [ "$$(uname)" = "Darwin" ] && command -v open >/dev/null 2>&1; then (sleep 1 && open "http://127.0.0.1:$(PORT)") >/dev/null 2>&1 & fi
	$(PYTHON) -m http.server $(PORT) --bind 127.0.0.1

social: ## Build Open Graph card and social avatar in social/exports/
	$(EXPORT) social
