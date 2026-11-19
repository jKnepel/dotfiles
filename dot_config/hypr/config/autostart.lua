-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    -- update env, then hand session env to the PAM-unlocked ksecretd (kwallet-pam), then start noctalia (which reads secrets)
    hl.exec_cmd("sh -c 'dbus-update-activation-environment --systemd --all; /usr/lib/pam_kwallet_init; exec noctalia'")
    hl.exec_cmd("xhost +SI:localuser:root")
end)
