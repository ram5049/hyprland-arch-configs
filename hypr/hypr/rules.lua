-- ==============================================================================
-- WINDOW AND WORKSPACE RULES
-- ==============================================================================
-- Customizes how windows are initialized, positioned, and scaled based on 
-- matching criteria such as window class, title, or state (e.g. floating).
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Standard System Overrides
-- ------------------------------------------------------------------------------

-- Prevent applications from automatically requesting to maximize themselves
hl.window_rule({
    name = "suppress-maximize",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

-- Fix drag-and-drop / popups issues with XWayland clients
hl.window_rule({
    name = "xwayland-fix",
    match = {
        class    = "^$",
        title    = "^$",
        xwayland = true,
        float    = true,
    },
    no_focus = true,
})

-- ------------------------------------------------------------------------------
-- 2. Floating Application Rules
-- ------------------------------------------------------------------------------
-- Force system managers, control centers, and dialogue components to float.

local floating_apps = {
    "pavucontrol",          -- PulseAudio Volume Control
    "blueman-manager",      -- Bluetooth Manager
    "nm-connection-editor", -- Network Manager Settings
    "org.gnome.Nautilus",   -- GNOME File Manager (backup)
    "file-roller",          -- Archive Manager
    "polkit",               -- PolicyKit authentication prompts
    "gcr-prompter",         -- GNOME Keyring prompt
}

for _, app in ipairs(floating_apps) do
    hl.window_rule({
        match = {
            class = app,
        },
        float  = true,
        center = true,
    })
end

-- ------------------------------------------------------------------------------
-- 3. Dialogs, Popups, and Overlays
-- ------------------------------------------------------------------------------

-- File pickers and save window dialogues
hl.window_rule({
    match = {
        title = "Open File",
    },
    float  = true,
    center = true,
})

hl.window_rule({
    match = {
        title = "Save File",
    },
    float  = true,
    center = true,
})

-- Picture-in-Picture mode (browsers / media players)
hl.window_rule({
    match = {
        title = "Picture in Picture",
    },
    pin   = true, -- Keeps window on screen even when switching workspaces
    float = true,
})

-- Application Launcher (Wofi)
hl.window_rule({
    match = {
        class = "wofi",
    },
    float  = true,
    center = true,
})

-- ------------------------------------------------------------------------------
-- 4. Workspace Assignments (Template/Examples)
-- ------------------------------------------------------------------------------
-- Uncomment or adapt the rules below to automatically boot apps into dedicated workspaces.

-- -- Assign Web Browsers to Workspace 2
-- hl.window_rule({
--     match = { class = "firefox" },
--     workspace = "2",
-- })

-- -- Assign Communication Apps to Workspace 4
-- hl.window_rule({
--     match = { class = "discord" },
--     workspace = "4",
-- })
