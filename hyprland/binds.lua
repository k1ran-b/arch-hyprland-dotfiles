
--------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local terminal = "foot"
local fileManager = "thunar"
local menu = "rofi -show drun -theme $HOME/.config/rofi/themes/monochrome.rasi"


-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("SUPER + Print", hl.dsp.exec_cmd('grim - | wl-copy'))


-- TEMPERATURE
hl.bind("CTRL + XF86AudioMute",
    hl.dsp.exec_cmd("hyprctl hyprsunset identity >/dev/null 2>&1"),
    { locked = true }
)

-- BRIGHTNESS
hl.bind("SUPER + XF86AudioMute",
    hl.dsp.exec_cmd("hyprctl hyprsunset gamma 100 >/dev/null 2>&1"),
    { locked = true }
)


--------------------------
---- MONITOR CONTROLS ----
--------------------------

-- Increase monitor 1 brightness by 10%
hl.bind("ALT + XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("ddcutil --display 1 setvcp 10 + 10 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)

-- Decrease monitor 1 brightness by 10%
hl.bind("ALT + XF86AudioLowerVolume",
    hl.dsp.exec_cmd("ddcutil --display 1 setvcp 10 - 10 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)

-- Reset monitor 1 brightness to 100%
hl.bind("ALT + XF86AudioMute",
    hl.dsp.exec_cmd("ddcutil --display 1 setvcp 10 50 >/dev/null 2>&1"),
    { locked = true }
)

-- Brightness controls (gamma)
hl.bind("SUPER + XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("hyprctl hyprsunset gamma +10 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)

hl.bind("SUPER + XF86AudioLowerVolume",
    hl.dsp.exec_cmd("hyprctl hyprsunset gamma -10 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)

-- Night Light temperature controls
hl.bind("CTRL + XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("hyprctl hyprsunset temperature +500 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)

hl.bind("CTRL + XF86AudioLowerVolume",
    hl.dsp.exec_cmd("hyprctl hyprsunset temperature -500 >/dev/null 2>&1"),
    { locked = true, repeating = true }
)


-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind("Super_L", hl.dsp.exec_cmd(menu), { release = true })

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

