#!/bin/sh

profile=$(powerprofilesctl get)

case "$profile" in
    power-saver)
        echo "󰌪 Power"
        ;;
    balanced)
        echo "󰾅 Balanced"
        ;;
    performance)
        echo "󰓅 Performance"
        ;;
    *)
        echo "$profile"
        ;;
esac
