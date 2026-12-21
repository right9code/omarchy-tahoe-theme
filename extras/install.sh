#!/bin/bash
# Install the Tahoe extras for Omarchy: Hyprland glass module hook + Zen Browser sync.
# Usage: ~/.config/omarchy/themes/tahoe/extras/install.sh
set -euo pipefail

THEME_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
HOOK_SRC="$THEME_DIR/extras/theme-set-hook"
HOOK_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/hooks/theme-set.d"
HOOK_DEST="$HOOK_DIR/60-omarchy-theme-extras"

[[ -f $HOOK_SRC ]] || { echo "Missing $HOOK_SRC" >&2; exit 1; }

mkdir -p "$HOOK_DIR"
install -m 755 "$HOOK_SRC" "$HOOK_DEST"
echo "Installed theme-set hook: $HOOK_DEST"

# Apply right away for the active theme. If Tahoe is active, its Hyprland glass
# module and Zen CSS go in now; if another theme is active, its own extras stay
# in charge.
ACTIVE=$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/current/theme.name" 2>/dev/null || true)
bash "$HOOK_DEST" "$ACTIVE" || true

echo
echo "Tahoe extras installed."
echo "  Hyprland glass: active while the tahoe theme is selected."
echo "  Zen Browser:    chrome/userChrome.css updated; restart Zen to see it."
if pgrep -x zen-bin >/dev/null 2>&1 || pgrep -x zen >/dev/null 2>&1; then
  echo "  Zen is running — restart it to load the new look."
fi
