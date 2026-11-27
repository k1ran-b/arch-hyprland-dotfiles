
-----------------------------
---- ENVIRONMENT VARIABLES ----
------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_THEME",    "Qogir-white-cursors")
hl.env("XCURSOR_SIZE",     "24")
hl.env("HYPRCURSOR_THEME", "Qogir-white-cursors")
hl.env("HYPRCURSOR_SIZE",  "24")


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function ()
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

hl.on("hyprland.start", function ()
  hl.dispatch(hl.dsp.focus({ workspace = 1 }))
  hl.exec_cmd("hyprsunset")
  hl.exec_cmd("waybar")
  hl.exec_cmd("sh -c 'awww-daemon & sleep 1; awww img ~/Pictures/Wallpapers/wallpaper.jpg'")
end)

