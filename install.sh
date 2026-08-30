#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DMS_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/DankMaterialShell"
NIRI_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/niri"

echo "🌸 Installing Dark Sakura Theme for DMS & Niri..."

# 1. Copy DMS Theme
mkdir -p "$DMS_CONFIG_DIR"
cp "$REPO_DIR/theme_dark_sakura.json" "$DMS_CONFIG_DIR/theme_dark_sakura.json"
echo "  ✓ Installed theme_dark_sakura.json -> $DMS_CONFIG_DIR/"

# 2. Copy Niri Theme Override
mkdir -p "$NIRI_CONFIG_DIR/dms"
cp "$REPO_DIR/niri/theme-override.kdl" "$NIRI_CONFIG_DIR/dms/theme-override.kdl"
echo "  ✓ Installed niri/theme-override.kdl -> $NIRI_CONFIG_DIR/dms/"

# 3. Apply via DMS IPC if DMS is active
if command -v dms >/dev/null 2>&1; then
    echo "  * Applying theme through DMS..."
    dms ipc call settings set customThemeFile "$DMS_CONFIG_DIR/theme_dark_sakura.json" >/dev/null 2>&1 || true
    dms ipc call settings set currentThemeName "custom" >/dev/null 2>&1 || true
    dms ipc call theme dark >/dev/null 2>&1 || true
fi

echo "✨ Dark Sakura Theme installed successfully!"
