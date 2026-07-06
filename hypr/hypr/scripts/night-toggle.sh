#!/usr/bin/env bash
# ==============================================================================
# HYPRLAND BLUE-LIGHT FILTER (NIGHT MODE) TOGGLE
# ==============================================================================
# Toggle utility for hyprsunset (a blue-light filter for Hyprland).
# Sets the color temperature to a comfortable warm tone (4500K) during night.
# ==============================================================================

# Check if hyprsunset is currently running
if pgrep -x hyprsunset >/dev/null; then
    # Disable night mode by terminating the daemon
    pkill hyprsunset
    notify-send -a "System" -i "display-brightness" "☀️ Night Mode Disabled" "Display color temperature restored to normal."
else
    # Enable night mode at 4500 Kelvin (warm color temperature)
    hyprsunset -t 4500 >/dev/null 2>&1 &
    notify-send -a "System" -i "night-light" "🌙 Night Mode Enabled" "Warm screen filter activated (4500K)."
fi
