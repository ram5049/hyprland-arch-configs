-- ==============================================================================
-- APPEARANCE CONFIGURATION
-- ==============================================================================
-- Customizes themes, colors, window decorations, layout options, and animations.
-- Supports switching color presets and animation speed profiles.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Theme Configuration (Presets & Selection)
-- ------------------------------------------------------------------------------
-- Set your preferred color theme below.

local themes = {
    -- Clean professional dark steel (user's original theme)
    steel_dark = {
        active_border   = "rgba(7c818cAA)",
        inactive_border = "rgba(222222AA)",
    },
    -- Vibrant warm/cool violet gradient
    catppuccin_mocha = {
        active_border   = { colors = { "rgba(cba6f7ee)", "rgba(89b4faee)" }, angle = 45 },
        inactive_border = "rgba(11111bfe)",
    },
    -- Soft blue arctic theme
    nord = {
        active_border   = { colors = { "rgba(81a1c1ee)", "rgba(88c0d0ee)" }, angle = 45 },
        inactive_border = "rgba(2e3440ee)",
    }
}

-- ACTIVE THEME: Change this variable to match your desired style.
local current_theme = themes.steel_dark

-- ------------------------------------------------------------------------------
-- 2. General Look & Feel Config
-- ------------------------------------------------------------------------------
hl.config({
    general = {
        gaps_in  = 3,        -- Space between adjacent windows
        gaps_out = 0,        -- No gaps at screen borders (utilizes maximum real estate)

        border_size = 2,     -- Window border thickness

        col = {
            active_border   = current_theme.active_border,
            inactive_border = current_theme.inactive_border,
        },

        resize_on_border = true,  -- Click and drag on borders to resize
        allow_tearing    = false, -- Allow screen tearing (keep false unless gaming)
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 6,   -- Subtle curved corners. Set to 0 for perfectly square corners.
        rounding_power = 2,

        active_opacity   = 1.0,  -- Opacity for focused window
        inactive_opacity = 0.96, -- Slight opacity fade for unfocused windows

        shadow = {
            enabled      = false, -- Disabled shadows for rendering speed and sharp lines
            range        = 16,
            render_power = 3,
            color        = "rgba(00000055)",
        },

        blur = {
            enabled  = true,
            size     = 6,
            passes   = 2,
            vibrancy = 0.17,
        },
    },

    dwindle = {
        preserve_split = true, -- Retain window split directions when opening new windows
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        disable_hyprland_logo    = true, -- Turn off standard anime wallpapers
        force_default_wallpaper  = 0,
        disable_splash_rendering = true,
    },
})

-- ------------------------------------------------------------------------------
-- 3. Animation Profiles Configuration
-- ------------------------------------------------------------------------------
-- TOGGLE: Set to 'true' for gorgeous smooth transitions, or 'false' for hyper-snappy (instant) response.
local use_smooth_animations = true

if use_smooth_animations then
    -- Define premium smooth easing curves
    hl.curve("easeOutBack",    { type = "bezier", points = { {0.34, 1.3},  {0.64, 1} } })
    hl.curve("easeOutExpo",    { type = "bezier", points = { {0.16, 1},    {0.3, 1}  } })
    hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
    hl.curve("pageFlip",       { type = "bezier", points = { {0.25, 1},    {0.5, 1}  } })

    -- Apply smooth easing animations
    hl.animation({ leaf = "global",      enabled = true,  speed = 4,   bezier = "easeOutExpo" })
    hl.animation({ leaf = "windows",     enabled = true,  speed = 3.5, bezier = "easeOutBack", style = "popin 90%" })
    hl.animation({ leaf = "windowsIn",   enabled = true,  speed = 3.5, bezier = "easeOutBack", style = "popin 90%" })
    hl.animation({ leaf = "windowsOut",  enabled = true,  speed = 3,   bezier = "easeInOutCubic", style = "popin 90%" })
    hl.animation({ leaf = "fade",        enabled = true,  speed = 3,   bezier = "easeOutExpo" })
    hl.animation({ leaf = "fadeIn",      enabled = true,  speed = 3,   bezier = "easeOutExpo" })
    hl.animation({ leaf = "fadeOut",     enabled = true,  speed = 3,   bezier = "easeOutExpo" })
    hl.animation({ leaf = "layers",      enabled = true,  speed = 3,   bezier = "easeOutExpo" })
    hl.animation({ leaf = "layersIn",    enabled = true,  speed = 3,   bezier = "easeOutExpo", style = "fade" })
    hl.animation({ leaf = "layersOut",   enabled = true,  speed = 3,   bezier = "easeInOutCubic", style = "fade" })
    hl.animation({ leaf = "workspaces",  enabled = true,  speed = 2.5, bezier = "pageFlip" })
    hl.animation({ leaf = "workspacesIn", enabled = true,  speed = 2.5, bezier = "pageFlip" })
    hl.animation({ leaf = "workspacesOut",enabled = true,  speed = 2.5, bezier = "pageFlip" })
else
    -- Original hyper-fast minimalist curves
    hl.curve("instant", { type = "bezier", points = { {0, 1}, {0, 1} } })
    hl.curve("linear",  { type = "bezier", points = { {0, 0}, {1, 1} } })
    hl.curve("pageFlip", { type = "bezier", points = { {0.25, 1}, {0.5, 1} } })

    -- Apply instant animations
    hl.animation({ leaf = "global",      enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "border",      enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "windows",     enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "windowsIn",   enabled = true, speed = 2,   bezier = "instant", style = "popin 98%" })
    hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2,   bezier = "linear",  style = "popin 98%" })
    hl.animation({ leaf = "fade",        enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "fadeIn",      enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "fadeOut",     enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "layers",      enabled = true, speed = 2,   bezier = "instant" })
    hl.animation({ leaf = "layersIn",    enabled = true, speed = 2,   bezier = "instant", style = "fade" })
    hl.animation({ leaf = "layersOut",   enabled = true, speed = 2,   bezier = "linear",  style = "fade" })
    hl.animation({ leaf = "workspaces",  enabled = true, speed = 2.5, bezier = "pageFlip" })
    hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2.5, bezier = "pageFlip" })
    hl.animation({ leaf = "workspacesOut",enabled = true, speed = 2.5, bezier = "pageFlip" })
end
