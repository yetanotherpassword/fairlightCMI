#!/bin/bash
#
# Quick Launch Script for Fairlight CMI IIx Emulator
#

cd /home/acampton/fairlightCMI/mame-cmi2x-fairlight

# Default disks
SYSTEM_DISK="/home/acampton/fairlight_disks/disks/IMD/IIx_disks/IIx System Rev 19/SYSV19.IMD"
PRESET_DISK="/home/acampton/fairlight_disks/disks/IMD/IIx_disks/IIx Library/STRINGS4.IMD"

echo "Launching Fairlight CMI IIx Emulator..."
echo "System Disk: $(basename "$SYSTEM_DISK")"
echo "Preset Disk: $(basename "$PRESET_DISK")"
echo ""
echo "Controls:"
echo "  Click in window    - Mouse captures for light pen"
echo "  F1-F5              - Fairlight function keys"
echo "  Arrow keys         - Navigate menus"
echo ""
echo "⚠️  TO EXIT: Alt+Tab to another window, then in terminal run:"
echo "    ./stop-fairlight.sh  OR  pkill -9 cmi"
echo ""
echo "💡 Keep a second terminal open before launching!"
echo ""

./cmi cmi2x \
    -flop1 "$SYSTEM_DISK" \
    -flop2 "$PRESET_DISK" \
    -video opengl \
    -sound sdl \
    -window \
    -nomaximize \
    -ui_active \
    -mouse \
    -resolution 2400x1800
