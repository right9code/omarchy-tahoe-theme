#!/bin/bash
# Remove the Tahoe extras: shared theme-set hook (when no other installed theme
# uses it), restore Zen's previous userChrome.css/user.js, and put Omarchy's
# generated Hyprland config back if Tahoe is the active theme.
set -euo pipefail

THEME_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
SLUG=$(basename -- "$THEME_DIR")
STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
HOOK_DEST="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/hooks/theme-set.d/60-omarchy-theme-extras"
THEMES_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/themes"
ACTIVE=$(cat "$STATE_HOME/omarchy/current/theme.name" 2>/dev/null || true)

# If this theme is active, undo its Hyprland module and Zen profile changes now.
if [[ $ACTIVE == "$SLUG" && -x $HOOK_DEST ]]; then
  bash "$HOOK_DEST" --restore || true
fi

# The hook is shared by any installed theme that ships extras. Keep it when
# another one is still installed; remove it otherwise.
keep_hook=0
for dir in "$THEMES_DIR"/*; do
  [[ -d $dir && $dir != "$THEME_DIR" ]] || continue
  if [[ -f $dir/zen/zen-userChrome.css || -f $dir/extras/hyprland.lua ]]; then
    keep_hook=1
    break
  fi
done

if (( keep_hook )); then
  echo "Kept shared theme-set hook: another installed theme still uses it."
  # If another theme is active, make sure its extras are what is on screen.
  if [[ -n $ACTIVE && $ACTIVE != "$SLUG" && -x $HOOK_DEST ]]; then
    bash "$HOOK_DEST" "$ACTIVE" || true
  fi
else
  rm -f "$HOOK_DEST"
  echo "Removed theme-set hook."
fi

rm -rf "$STATE_HOME/omarchy-theme-extras/$SLUG" 2>/dev/null || true

echo
echo "Tahoe extras uninstalled."
echo "  Restart Zen to restore its previous look."
echo "  Then remove the theme itself with: omarchy theme remove $SLUG"
