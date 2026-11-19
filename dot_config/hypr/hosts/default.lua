-- Host: default fallback for machines without their own hosts/<machine>.lua
-- To customize: copy this to hosts/<machine>.lua (machine = chezmoi data "machine")
-- and set real outputs from `hyprctl monitors`.

MONITOR1 = ""
MONITOR2 = ""
MONITOR3 = ""
PRIMARY_MONITOR = MONITOR1

-- Catch-all: every monitor at preferred mode, auto position and scale
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})
