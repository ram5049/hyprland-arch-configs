-- ==============================================================================
-- MONITOR CONFIGURATION
-- ==============================================================================
-- Defines display settings, resolutions, coordinates, and scales.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Primary Monitor: Laptop Built-in Display (eDP-1)
-- ------------------------------------------------------------------------------
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred", -- Automatically detect native resolution and refresh rate
    position = "auto",      -- Automatically position relative to other displays
    scale    = 1.0,         -- Set display scaling factor (1.0 = normal, 1.25 = HiDPI zoom)
})

-- ------------------------------------------------------------------------------
-- Secondary / External Displays (Fallback Configuration)
-- ------------------------------------------------------------------------------
-- Automatically handles external monitors connected via HDMI or DisplayPort,
-- positioning them to the right of the primary display.
hl.monitor({
    output   = "",          -- Empty string acts as wildcard matching any other monitor
    mode     = "preferred",
    position = "auto-right",
    scale    = 1.0,
})
