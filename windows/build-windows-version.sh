#!/bin/bash
#
# Build Windows MAME CMI executable on Linux using MinGW cross-compiler
#

set -e  # Exit on error

echo "=========================================================="
echo "  Build Windows MAME CMI (cmi.exe) on Linux"
echo "=========================================================="
echo ""

# Check if we're in the windows directory
if [ ! -f "launch-fairlight.bat" ]; then
    echo "❌ Error: Run this script from the windows/ directory"
    exit 1
fi

# Check if MAME source exists
if [ ! -d "../mame-cmi2x-fairlight" ]; then
    echo "❌ Error: MAME source not found at ../mame-cmi2x-fairlight"
    exit 1
fi

echo "Step 1: Checking for MinGW cross-compiler"
echo "=========================================================="
echo ""

if ! command -v x86_64-w64-mingw32-g++ &> /dev/null; then
    echo "MinGW not found. Installing..."
    echo ""
    sudo apt-get update
    sudo apt-get install -y \
        mingw-w64 \
        mingw-w64-tools \
        mingw-w64-x86-64-dev
    echo ""
    echo "✓ MinGW installed"
else
    echo "✓ MinGW found: $(x86_64-w64-mingw32-g++ --version | head -1)"
fi

echo ""
echo "Step 2: Building Windows executable"
echo "=========================================================="
echo ""
echo "This will compile MAME CMI for Windows using MinGW..."
echo "Estimated time: 10-20 minutes"
echo ""
read -p "Continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

cd ../mame-cmi2x-fairlight

echo ""
echo "Compiling Windows build with MinGW..."
echo "Command: make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j$(nproc) CROSS_BUILD=1 TARGETOS=windows NOWERROR=1"
echo ""

# Clean previous Windows build if exists
if [ -f "cmi.exe" ]; then
    echo "Cleaning previous Windows build..."
    rm -f cmi.exe
fi

# Build for Windows
make SUBTARGET=cmi \
    SOURCES=src/mame/fairlight/cmi.cpp \
    -j$(nproc) \
    CROSS_BUILD=1 \
    TARGETOS=windows \
    NOWERROR=1 \
    OVERRIDE_CC=x86_64-w64-mingw32-gcc \
    OVERRIDE_CXX=x86_64-w64-mingw32-g++ \
    OVERRIDE_AR=x86_64-w64-mingw32-ar

echo ""
echo "=========================================================="
echo "  Build Complete"
echo "=========================================================="
echo ""

if [ -f "cmi.exe" ]; then
    echo "✅ Windows executable built successfully!"
    echo ""
    echo "Copying cmi.exe to windows/ directory..."
    cp cmi.exe ../windows/

    echo "✓ Copied to: $(pwd)/../windows/cmi.exe"
    echo ""

    # Check file info
    echo "File info:"
    file ../windows/cmi.exe
    ls -lh ../windows/cmi.exe

    echo ""
    echo "=========================================================="
    echo "  Next Steps"
    echo "=========================================================="
    echo ""
    echo "The Windows executable is ready!"
    echo ""
    echo "To test under Wine:"
    echo "  cd ../windows"
    echo "  ./test-wine-execution.sh"
    echo ""
    echo "To use on actual Windows:"
    echo "  1. Copy windows/ folder to Windows machine"
    echo "  2. Add ROM files to windows/roms/"
    echo "  3. Extract disk images"
    echo "  4. Edit launch-fairlight.bat paths"
    echo "  5. Double-click launch-fairlight.bat"
    echo ""
else
    echo "❌ Build failed - cmi.exe not found"
    echo ""
    echo "Check build output above for errors"
    exit 1
fi
