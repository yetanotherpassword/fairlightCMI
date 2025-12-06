#!/bin/bash
#
# Simple script to stop the Fairlight CMI emulator
#

echo "Stopping Fairlight CMI emulator..."
pkill -9 cmi

if [ $? -eq 0 ]; then
    echo "✓ Emulator stopped successfully"
else
    echo "No emulator process found (already stopped)"
fi
