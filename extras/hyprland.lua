-- omarchy-theme-extras: tahoe
-- Tahoe's Hyprland look: macOS-style glass. While Tahoe is the active theme,
-- Omarchy loads this file in place of the border colors it generates from
-- colors.toml: hairline window borders, big soft shadows, deeply frosted
-- blur, and slightly translucent panes.
--
-- Omarchy never runs Lua from a theme installed with `omarchy theme install`,
-- so this takes effect only for a hand-written theme folder like this one.

local active_border_color = "rgba(ffffff33)"
local inactive_border_color = "rgba(ffffff14)"

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 12,
    border_size = 1,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 12,
    rounding_power = 2.2,
    active_opacity = 0.92,
    inactive_opacity = 0.85,
    fullscreen_opacity = 1,

    blur = {
      enabled = true,
      size = 8,
      passes = 3,
      new_optimizations = true,
      xray = false,
      noise = 0.01,
      contrast = 0.92,
      brightness = 0.94,
      vibrancy = 0.22,
      vibrancy_darkness = 0.1,
      popups = true,
      special = true,
    },

    shadow = {
      enabled = true,
      range = 28,
      render_power = 4,
      color = "rgba(00000088)",
      color_inactive = "rgba(00000044)",
    },
  },

  misc = {
    -- Shown wherever no wallpaper is drawn: Tahoe's darkest graphite.
    background_color = 0x0e0e10,
  },
})

-- The bar and dock stay frosted.
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-dock)$" },
  blur = true,
  ignore_alpha = 0.3,
})

-- Frosted cards, menus, notifications and panels. Their full-screen scrims
-- sit below 0.55 alpha, so they stay sharp while the cards are blurred.
hl.layer_rule({
  match = {
    namespace = "^(omarchy-menu|omarchy-dock-apps|omarchy-dock-preview|omarchy-keyboard-panel|omarchy-clipboard|omarchy-emojis|omarchy-polkit|omarchy-reminders|omarchy-image-selector|omarchy-network-qr|omarchy-fingerprint|omarchy-notifications|omarchy-osd)$",
  },
  blur = true,
  ignore_alpha = 0.55,
})
