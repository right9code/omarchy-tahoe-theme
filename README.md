# Tahoe

![Tahoe theme preview](preview.png)

**A macOS-style dark glass theme for [Omarchy](https://omarchy.org).** Apple's
dark system palette: graphite windows, hairline white borders, system blue
accent, traffic-light terminal colors, frosted shell panels and deep blur.

## Install

```bash
omarchy theme install https://github.com/right9code/omarchy-tahoe-theme
```

Omarchy clones the repo to `~/.config/omarchy/themes/tahoe`, applies it, and
retints the apps it knows how to theme. That includes **Chrome, Chromium, Edge
and Brave**: `chromium.theme` sets the managed browser policy to
`BrowserThemeColor: #2c2c2e` so the browser frame matches the theme.

### Extras: Hyprland glass + Zen Browser

Omarchy never runs Lua or code from a theme installed from a git repo, and it
has no built-in Zen Browser theming. The one-time extras installer adds both:

```bash
~/.config/omarchy/themes/tahoe/extras/install.sh
```

It is safe to re-run and needs no root. It installs a single `theme-set` hook
(`~/.config/omarchy/hooks/theme-set.d/60-omarchy-theme-extras`) that:

- **Hyprland glass** — while `tahoe` is active, replaces Omarchy's generated
  `current/theme/hyprland.lua` with `extras/hyprland.lua` (hairline borders,
  12px rounding, 6/12 gaps, 0.92/0.85 opacity, blur + vibrancy, soft shadow,
  layer-blur rules for the bar, dock, menus and panels) and reloads Hyprland.
  Switching to any other theme puts Omarchy's generated file back.
- **Zen Browser** — copies `zen/zen-userChrome.css` into every opened Zen
  profile's `chrome/userChrome.css` and turns on
  `toolkit.legacyUserProfileCustomizations.stylesheets` in `user.js`. When
  another theme is selected, it restores the profile's previous look from the
  backup it took the first time.

Zen reads `userChrome.css` only at startup, so **restart Zen** after installing
or switching themes. If Zen is running, the hook shows a desktop notification.

## Uninstall

```bash
~/.config/omarchy/themes/tahoe/extras/uninstall.sh
omarchy theme remove tahoe
```

`uninstall.sh` restores Zen's previous `userChrome.css` and `user.js`, restores
Omarchy's generated Hyprland config if Tahoe is active, and removes the shared
hook when no other installed theme uses it. `omarchy theme remove tahoe` then
deletes the theme folder. Restart Zen to see its restored look.

## Contents

| Path | What it is |
| --- | --- |
| `colors.toml` | macOS dark palette — Omarchy generates terminal, btop, Helix, Neovim, VS Code, GTK/Qt, shell, keyboard and boot/login colors from it |
| `backgrounds/` | Four wallpapers: Mojave dunes, liquid waves, Monterey waves, Yosemite mist (1920×1080+) |
| `chromium.theme` | `44,44,46` — managed frame color for Chrome, Chromium, Edge and Brave |
| `shell.*.toml` | Glass shell overrides for bar, controls, launcher, lock, menu, notifications, polkit, popups and tooltip |
| `zen/zen-userChrome.css` | Zen Browser theme (graphite gradient, system blue accent, blue focus ring) |
| `extras/` | Opt-in `install.sh` / `uninstall.sh`, `hyprland.lua` glass module, and the shared `theme-set-hook` |
| `preview.png` | Theme preview |

## Palette

| Role | Hex | Role | Hex |
| --- | --- | --- | --- |
| background | `#1c1c1e` | accent | `#0a84ff` |
| dark background | `#141416` | selection | `#0058d0` |
| darker background | `#0e0e10` | muted | `#8e8e93` |
| lighter background | `#2c2c2e` | foreground | `#f5f5f7` |
| red | `#ff453a` | green | `#30d158` |
| yellow | `#ffd60a` | cyan | `#64d2ff` |
| orange | `#ff9f0a` | blue | `#0a84ff` |
| magenta | `#bf5af2` | brown | `#ac8e68` |

Foreground on background is 15.6:1; every ANSI color clears 4.9:1.

## Notes

- Omarchy drops top-level `*.lua`, terminal configs (`alacritty.toml`,
  `foot.ini`, `ghostty.conf`, `kitty.conf`) and `vscode.json` from themes
  installed out of a git repo, and regenerates them from `colors.toml`. That is
  why the glass Hyprland module lives in `extras/` and is applied by the hook
  instead of being shipped as a root `hyprland.lua`.
- Your own Hyprland overrides (for example Hyprforge or `~/.config/hypr/`)
  load after the theme module and still win where they overlap.
- Wallpapers are from [Wallhaven](https://wallhaven.cc): `gpeme3`,
  `7jr8jv`, `3z91ey`, `4dy8g3`. They remain the work of their authors.

## License

MIT — see [LICENSE](LICENSE).
