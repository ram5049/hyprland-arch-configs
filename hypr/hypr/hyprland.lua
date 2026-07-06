-- ==============================================================================
-- MAIN HYPRLAND LUA CONFIGURATION ENTRYPOINT
-- ==============================================================================
-- Hyprland v0.55+ (Native Lua Config Provider)
-- Loads modular configurations and registers initial environment and startup scripts.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Modular Imports
-- ------------------------------------------------------------------------------
require("monitors")     -- Display output configurations
require("appearance")   -- Colors, window decorations, animations, and layouts
require("input")        -- Keyboard, mouse, and touchpad settings
require("binds")        -- Keyboard shortcuts and mouse gestures
require("autostart")    -- System daemons and startup apps
require("rules")        -- Window rules and overrides

-- ------------------------------------------------------------------------------
-- Environment Variables (Wayland Compatibility & Theming)
-- ------------------------------------------------------------------------------

-- Cursor styling (Bibata Modern Ice)
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Force native Wayland rendering on toolkits (prevent blurry apps under XWayland)
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- XDG Desktop Specification details
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Qt configuration
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

-- Electron / Ozone variables (forces Chrome, Electron, VSCode to run natively on Wayland)
hl.env("NIXOS_OZONE_HL", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- ------------------------------------------------------------------------------
-- Startup Event Handlers
-- ------------------------------------------------------------------------------
hl.on("hyprland.start", function ()
    -- Clipboard manager persistence
    hl.exec_cmd("wl-clip-persist --clipboard regular")
    
    -- Clipboard history watcher daemon
    -- Wrapping in sh -c forces the shell to properly handle the stream watching
    hl.exec_cmd("sh -c 'wl-paste --type text --watch cliphist store'")
    hl.exec_cmd("sh -c 'wl-paste --type image --watch cliphist store'")
end)
