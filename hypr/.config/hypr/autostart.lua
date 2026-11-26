-- vim: filetype=lua

-- hypridle and hyprpolkitagent run as systemd user services (graphical-session.target),
-- xdg-desktop-portal(-hyprland) is started on demand by D-Bus.
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    hl.exec_cmd("mako")
    hl.exec_cmd("waybar")
    hl.exec_cmd("kitty")
end)
