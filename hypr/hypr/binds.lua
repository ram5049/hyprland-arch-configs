-- ==============================================================================
-- KEYBINDINGS CONFIGURATION
-- ==============================================================================
-- Defines applications, shortcuts, window controls, media binds, and gestures.
-- Includes window resizing via keyboard and custom performance modes.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- 1. Default Applications & Modifier Keys
-- ------------------------------------------------------------------------------
local terminal    = "kitty"
local launcher    = "wofi --show drun"
local browser     = "firefox"
local filemanager = "nemo"

local mod = "SUPER"

-- ------------------------------------------------------------------------------
-- 2. Application Shortcuts
-- ------------------------------------------------------------------------------

-- Terminal (Kitty)
hl.bind(mod .. " + Q", hl.dsp.exec_cmd(terminal), { description = "Launch terminal" })

-- Launcher (Wofi)
hl.bind(mod .. " + R", hl.dsp.exec_cmd(launcher), { description = "Open application launcher" })

-- File Manager (Nemo)
hl.bind(mod .. " + E", hl.dsp.exec_cmd(filemanager), { description = "Open file manager" })

-- Web Browser (Firefox)
hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser), { description = "Open web browser" })

-- Lock Screen (Hyprlock)
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })

-- ------------------------------------------------------------------------------
-- 3. Session & Utility Controls
-- ------------------------------------------------------------------------------

-- Logout (Gently log out to display manager)
-- RESOLVED: Changed from SUPER + SHIFT + M to SUPER + SHIFT + Q to avoid conflict with magic workspace.
hl.bind(mod .. " + SHIFT + Q", hl.dsp.exec_cmd("pkill -15 -u $USER Hyprland"), { description = "Logout to SDDM" })

-- Suspend System
hl.bind(mod .. " + SHIFT + O", hl.dsp.exec_cmd("systemctl suspend"), { description = "Suspend system" })

-- Toggle Night Light (Warm screen temperature)
hl.bind(mod .. " + SHIFT + N", hl.dsp.exec_cmd("~/.config/hypr/scripts/night-toggle.sh"), { description = "Toggle Night Light" })

-- Clipboard History Selector
hl.bind(mod .. " + SHIFT + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"), { description = "Clipboard manager history" })

-- ------------------------------------------------------------------------------
-- 4. Window Management & Focus
-- ------------------------------------------------------------------------------

-- Close active window
hl.bind(mod .. " + C", hl.dsp.window.close(), { description = "Close active window" })

-- Toggle floating state
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle window floating state" })

-- Toggle pseudotiling (tiled window stays at its preferred floating size)
hl.bind(mod .. " + P", hl.dsp.window.pseudo(), { description = "Toggle pseudotiling" })

-- Toggle dwindle layout split direction
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle layout split" })

-- Move window focus (Arrow Keys)
hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }),  { description = "Focus left window" })
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Focus right window" })
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }),    { description = "Focus upper window" })
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }),  { description = "Focus lower window" })

-- Move active window (SUPER + SHIFT + Arrow Keys)
hl.bind(mod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }),  { description = "Move window left" })
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })
hl.bind(mod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }),    { description = "Move window up" })
hl.bind(mod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }),  { description = "Move window down" })

-- Resize active window (SUPER + ALT + Arrow Keys)
hl.bind(mod .. " + ALT + left",  hl.dsp.window.resize({ x = -20, y = 0, relative = true }),  { repeating = true, description = "Shrink window horizontally" })
hl.bind(mod .. " + ALT + right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }),   { repeating = true, description = "Expand window horizontally" })
hl.bind(mod .. " + ALT + up",    hl.dsp.window.resize({ x = 0, y = -20, relative = true }),  { repeating = true, description = "Shrink window vertically" })
hl.bind(mod .. " + ALT + down",  hl.dsp.window.resize({ x = 0, y = 20, relative = true }),   { repeating = true, description = "Expand window vertically" })

-- Fullscreen Toggles
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { description = "Toggle total fullscreen" })
hl.bind(mod .. " + D", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),  { description = "Toggle maximized layout" })

-- ------------------------------------------------------------------------------
-- 5. Workspace Management
-- ------------------------------------------------------------------------------

-- Switch to workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Switch to workspace " .. i })
end

-- Move active window to workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end

-- Special Workspace (Scratchpad) Controls
hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle scratchpad workspace" })

-- Move window to Special Workspace (Magic)
hl.bind(mod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Move window to scratchpad" })

-- Scroll through active workspaces (SUPER + Mouse Wheel)
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Switch to next workspace" })
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }), { description = "Switch to previous workspace" })

-- Drag / resize windows with mouse (SUPER + Left/Right click drag)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true, description = "Drag window with mouse" })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window with mouse" })

-- ------------------------------------------------------------------------------
-- 6. Hardware & Media Controls
-- ------------------------------------------------------------------------------

-- Audio Volume Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true, description = "Raise volume" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),   { locked = true, repeating = true, description = "Lower volume" })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true, repeating = true, description = "Toggle audio mute" })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true, description = "Toggle mic mute" })

-- Monitor Brightness Control
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true, description = "Increase screen brightness" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true, description = "Decrease screen brightness" })

-- Media Player Control (using playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true, description = "Media: Play next track" })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true, description = "Media: Play previous track" })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Media: Play / Pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Media: Pause" })

-- ------------------------------------------------------------------------------
-- 7. Screen Capture (grim + slurp)
-- ------------------------------------------------------------------------------

-- Capture entire display -> Save to Pictures/Screenshots -> Send notification
hl.bind("Print", hl.dsp.exec_cmd([[bash -c 'mkdir -p ~/Pictures/Screenshots && path="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" && grim "$path" && notify-send -a "System" -i "camera-photo" "Screenshot Saved" "Full screen captured successfully."']]), { description = "Take full screenshot" })

-- Select screen region -> Copy to clipboard -> Send notification
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd([[bash -c 'grim -g "$(slurp)" - | wl-copy && notify-send -a "System" -i "edit-paste" "Screenshot Copied" "Region copied straight to clipboard."']]), { description = "Copy region screenshot to clipboard" })

-- Select screen region -> Save to Pictures/Screenshots -> Send notification
hl.bind(mod .. " + Print", hl.dsp.exec_cmd([[bash -c 'mkdir -p ~/Pictures/Screenshots && path="$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" && grim -g "$(slurp)" "$path" && notify-send -a "System" -i "camera-photo" "Screenshot Saved" "Selected region saved successfully."']]), { description = "Save region screenshot" })
