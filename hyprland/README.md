# Hyprland Config — ⚠ Read Before Using

This directory contains the Hyprland Lua configuration, split into focused files.
The main entry point is `hyprland.lua`, which loads the other modules via `require()`.

---

## File overview

| File | Purpose | Machine-specific? |
|------|---------|:-----------------:|
| `hyprland.lua` | Main entry · loads all modules · default settings (animations, decorations, layouts, input) | No |
| `style.lua` | Look & feel overrides (gaps, borders, opacity) | No |
| `rules.lua` | Window rules (maximize suppression, XWayland fixes) | No |
| `monitors.lua` | Monitor layout & workspace-to-monitor assignments | **Yes ⚠** |
| `binds.lua` | All keybindings incl. DDC brightness & multimedia keys | **Yes ⚠** |
| `autostart.lua` | Environment variables & startup programs | **Yes ⚠** |

---

## ⚠ Machine-specific files

The three files marked above are written for the **author's exact hardware setup**.
Using them **without editing** on a different machine can cause:

### `monitors.lua`

- Hardcoded outputs: `HDMI-A-1`, `HDMI-A-3`, `VGA-1`
- Hardcoded resolutions and refresh rates (e.g. `1920x1080@100.00`, `1366x768@60.00Hz`)
- Workspace-to-monitor assignments (workspaces 1–5 → HDMI, 6–10 → VGA)

**Before using:** run `hyprctl monitors` to find your output names and update accordingly.

```lua
-- Example: replace with your actual output names and modes
hl.monitor({
    output = "YOUR-OUTPUT-NAME",   -- e.g. "eDP-1", "DP-1", "HDMI-A-1"
    mode   = "YOUR-RESOLUTION",    -- e.g. "1920x1080@60.00"
    position = "0x0",
    scale  = 1,
})
```

### `binds.lua`

- Uses `ddcutil` to control **external monitor brightness over DDC/CI** (`ALT + volume keys`)
  — this will fail silently or error if your monitors don't support DDC/CI
- `hyprsunset` binds for night light temperature — requires `hyprsunset` installed
- `Super_L` → opens rofi from the path `~/.config/rofi/scripts/launcher_t6`
  — this is a custom rofi script; replace with `rofi -show drun` if you don't have it

**Before using:** review every `hl.bind(...)` block and remove or remap anything that
doesn't match your keyboard layout or hardware.

### `autostart.lua`

- Starts `awww` (animated wallpaper daemon) pointing to `~/Pictures/Wallpapers/wallpaper.jpg`
  — if you don't use `awww`, replace with `swww`, `hyprpaper`, `swaybg`, etc.
- Starts `hyprsunset` on login — remove if you don't want automatic night light
- Starts `waybar` — safe to keep, but make sure waybar is configured for your monitors
- Sets `XCURSOR_THEME` and `HYPRCURSOR_THEME` to `Qogir-white-cursors`
  — install `qogir-cursor-theme` from AUR or change to a cursor theme you have

---

## Recommended editing order

1. **`monitors.lua`** — get your displays working first
2. **`autostart.lua`** — adjust startup apps and env vars for your system
3. **`binds.lua`** — remap or remove hardware-specific binds
4. **`hyprland.lua`** / **`style.lua`** — tune look & feel to your taste
5. **`rules.lua`** — add your own window rules

---

## Useful references

- [Hyprland Wiki](https://wiki.hypr.land/configuring/)
- [Hyprland Lua config docs](https://wiki.hypr.land/configuring/lua/)
- [Monitor configuration](https://wiki.hypr.land/configuring/core/monitors/)
- [Keybind reference](https://wiki.hypr.land/configuring/core/binds/)
- [Window rules](https://wiki.hypr.land/configuring/core/rules/)

