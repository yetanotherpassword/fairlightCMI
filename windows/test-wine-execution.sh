#!/bin/bash
#
# Test Windows batch file execution under Wine
# This attempts to run the Windows version on Linux
#

echo "=================================================="
echo "  Windows Batch File Execution Test (Wine)"
echo "=================================================="
echo ""

# Check if Wine is installed
if ! command -v wine &> /dev/null; then
    echo "❌ Wine is not installed"
    echo ""
    echo "Install with: sudo apt-get install wine64"
    exit 1
fi

echo "✓ Wine found: $(wine --version)"
echo ""

# Check if cmi.exe exists
if [ ! -f "cmi.exe" ]; then
    echo "❌ cmi.exe not found in windows/ directory"
    echo ""
    echo "You need the Windows MAME CMI executable:"
    echo "  Download from: https://github.com/davide-ciraolo/mame-cmi2x-fairlight/releases"
    echo "  Place as: windows/cmi.exe"
    exit 1
fi

echo "✓ cmi.exe found"
echo ""

# Check for ROM files
if [ ! -d "roms" ] || [ -z "$(ls -A roms 2>/dev/null)" ]; then
    echo "⚠️  Warning: No ROM files found in roms/ directory"
    echo ""
fi

echo "=================================================="
echo "  IMPORTANT NOTES"
echo "=================================================="
echo ""
echo "⚠️  This will run the Windows .exe under Wine"
echo "⚠️  DirectSound may not work - expect audio issues"
echo "⚠️  Performance may be worse than native Linux"
echo "⚠️  You already have a working Linux version!"
echo ""
echo "Recommendation: Use ./launch-fairlight.sh instead"
echo ""
read -p "Continue anyway? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled. Use the native Linux version: ./launch-fairlight.sh"
    exit 0
fi

echo ""
echo "Attempting to launch with Wine..."
echo ""

# Convert Linux paths to Wine paths if needed
# For now, just try to run the batch file
wine cmd /c launch-fairlight.bat

echo ""
echo "=================================================="
echo "  Test Complete"
echo "=================================================="
echo ""
echo "If you encountered issues, use the native Linux version:"
echo "  cd .."
echo "  ./launch-fairlight.sh"
echo ""
