-- ==============================================================================
-- AUTOSTART DAEMONS AND APPLICATIONS
-- ==============================================================================
-- Executes essential background systems, panel bars, panels, wallpaper engines,
-- and notification servers once Hyprland starts up.
-- ==============================================================================

hl.on("hyprland.start", function()
    -- --------------------------------------------------------------------------
    -- 1. System Bus Environment Synchronization
    -- --------------------------------------------------------------------------
    -- CRITICAL: Sync user environment variables across DBus/systemd modules.
    -- Essential for screen-sharing portal (xdg-desktop-portal) and auth agents.
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- --------------------------------------------------------------------------
    -- 2. Core UI Components & Panels
    -- --------------------------------------------------------------------------
    
    -- Status Bar Panel (Waybar)
    hl.exec_cmd("sh -c 'pkill waybar; waybar &'")

    -- Notification Server (Dunst)
    hl.exec_cmd("sh -c 'pkill dunst; dunst &'")

    -- Wallpaper Manager (Swaybg)
    hl.exec_cmd("sh -c 'pkill swaybg; swaybg -m fill -i /home/max/Downloads/Kath.png &'")

    -- --------------------------------------------------------------------------
    -- 3. System Management Services
    -- --------------------------------------------------------------------------

    -- Idle & Lock Manager (Hypridle)
    hl.exec_cmd("sh -c 'pkill hypridle; hypridle &'")

    -- Blue-light Filter (Hyprsunset)
    hl.exec_cmd("hyprsunset &")

    -- PolicyKit Authentication Agent (GNOME session agent)
    hl.exec_cmd("sh -c '/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &'")

    -- --------------------------------------------------------------------------
    -- 4. Startup Notifications / Prompts
    -- --------------------------------------------------------------------------
    hl.exec_cmd("notify-send -a 'System' -i 'system-run' 'Hyprland Initialization' 'All startup daemons and settings applied successfully.'")
end)
