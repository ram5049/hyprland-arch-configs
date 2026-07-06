-- ==============================================================================
-- INPUT CONFIGURATION
-- ==============================================================================
-- Configures mouse settings, keyboard layouts, repeat rates, and touchpad
-- gestures for primary and individual devices.
-- ==============================================================================

hl.config({
    input = {
        -- ----------------------------------------------------------------------
        -- Keyboard Layout & Typing Behavior
        -- ----------------------------------------------------------------------
        kb_layout   = "us", -- Keyboard layout language
        kb_variant  = "",   -- Layout variant (e.g., dvorak, colemak)
        kb_model    = "",
        kb_options  = "",   -- Keyboard options (e.g., ctrl:nocaps to remap Caps to Ctrl)
        kb_rules    = "",

        repeat_rate  = 40,  -- Key repeat rate in ticks/second (higher is faster)
        repeat_delay = 300, -- Delay in milliseconds before repeating starts

        -- ----------------------------------------------------------------------
        -- Mouse Sensitivity & Behavior
        -- ----------------------------------------------------------------------
        sensitivity   = 0.0,    -- Pointer sensitivity mapping (-1.0 to 1.0)
        accel_profile = "flat", -- Mouse acceleration profile (flat/adaptive)
        follow_mouse  = 1,      -- 1 = focus follows pointer, 2 = click to focus

        -- ----------------------------------------------------------------------
        -- Touchpad Gestures & Actions
        -- ----------------------------------------------------------------------
        touchpad = {
            natural_scroll       = true, -- Reverse scroll direction (finger moves up to scroll down)
            tap_to_click         = true, -- Tap touchpad to left-click
            drag_lock            = true, -- Double tap and hold to drag, lock continues after lift
            disable_while_typing = true, -- Prevent accidental cursor jumps when typing
            clickfinger_behavior = true, -- Use two fingers to right click, three fingers to middle click
            scroll_factor        = 1.0,  -- Scroll sensitivity modifier
        },
    },
})

-- ------------------------------------------------------------------------------
-- Desktop Gestures (Touchscreen & Touchpad Swiping)
-- ------------------------------------------------------------------------------
hl.gesture({
    fingers   = 3,            -- Number of fingers required
    direction = "horizontal", -- Drag movement direction (horizontal/vertical)
    action    = "workspace",  -- Action triggered (switching workspace)
})

-- ------------------------------------------------------------------------------
-- Device-Specific Custom Overrides
-- ------------------------------------------------------------------------------
-- Overrides global sensitivities for specific hardware names.
-- Run `hyprctl devices` to locate the correct names for your hardware.
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})
