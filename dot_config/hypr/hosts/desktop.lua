-- Host: desktop (two Dell U2414H, right one in portrait)
-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Outputs can be found with `hyprctl monitors`.

MONITOR1 = "DP-6"      -- Dell U2414H, landscape
MONITOR2 = "HDMI-A-5"  -- Dell U2414H, portrait
MONITOR3 = ""
PRIMARY_MONITOR = MONITOR1

-- Main monitor: landscape
hl.monitor({
    output    = MONITOR1,
    mode      = "1920x1080@60",
    position  = "0x0",
    scale     = 1,
    transform = 0,
})

-- Secondary monitor: portrait on the right
hl.monitor({
    output    = MONITOR2,
    mode      = "1920x1080@60",
    position  = "1920x-360",
    scale     = 1,
    transform = 3,
})

-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = MONITOR1, default = true, persistent = true })
hl.workspace_rule({ workspace = "3", monitor = MONITOR1, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "4", monitor = MONITOR2, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "5", monitor = MONITOR2, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "6", monitor = MONITOR2, default = true, persistent = true })

-- For other layouts such as scrolling, see example below
-- hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true, layout = "scrolling" })
