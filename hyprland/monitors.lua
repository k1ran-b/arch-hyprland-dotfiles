
--------------------
---- MONITORS ----
--------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@100.00",
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-3",
    mode = "1920x1080@100.00",
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "VGA-1",
    mode = " 1366x768@60.00Hz",
    position = "1920x0",
    scale = 1,
})

-- HDMI workspaces
for i = 1, 5 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = "HDMI-A-1",
        default    = (i == 1),
        persistent = true,
    })
end

-- VGA workspaces
for i = 6, 10 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = "VGA-1",
        default    = (i == 6),
        persistent = true,
    })
end

