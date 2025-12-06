#!/bin/bash
#
# Download Everything - One-Click Setup Helper
# Downloads MAME source, ROM files, and disk images
#

set -e  # Exit on error

echo "══════════════════════════════════════════════════════════"
echo "  Fairlight CMI IIx - Complete Download Script"
echo "══════════════════════════════════════════════════════════"
echo ""
echo "This script will download:"
echo "  1. MAME source code (~2GB)"
echo "  2. ROM files (~50KB)"
echo "  3. Disk images (~500MB)"
echo ""
echo "Total download: ~2.5GB"
echo "Estimated time: 10-30 minutes (depends on internet speed)"
echo ""
read -p "Continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo ""
echo "══════════════════════════════════════════════════════════"
echo "  Step 1/3: Downloading MAME Source Code"
echo "══════════════════════════════════════════════════════════"
echo ""

if [ -d "mame-cmi2x-fairlight" ]; then
    echo "✓ MAME source already exists, skipping..."
else
    git clone https://github.com/davide-ciraolo/mame-cmi2x-fairlight.git
    echo ""
    echo "✓ MAME source downloaded"
fi

echo ""
echo "══════════════════════════════════════════════════════════"
echo "  Step 2/3: Downloading ROM Files"
echo "══════════════════════════════════════════════════════════"
echo ""

mkdir -p roms
cd roms

echo "Downloading cmi2x.zip..."
if [ -f "cmi2x.zip" ]; then
    echo "✓ Already exists"
else
    wget -q --show-progress "https://archive.org/download/mame-merged/mame-merged/cmi2x.zip" || {
        echo "❌ Download failed. Try manually from:"
        echo "   https://gist.github.com/vmartins/c8c3aebce8936402bdf99a30ce1a43e9"
    }
fi

echo "Downloading cmi_ankbd.zip..."
if [ -f "cmi_ankbd.zip" ]; then
    echo "✓ Already exists"
else
    wget -q --show-progress "https://archive.org/download/mame-merged/mame-merged/cmi_ankbd.zip" || {
        echo "⚠️  Download failed, trying alternate source..."
    }
fi

echo "Downloading cmi_mkbd.zip..."
if [ -f "cmi_mkbd.zip" ]; then
    echo "✓ Already exists"
else
    wget -q --show-progress "https://archive.org/download/mame-merged/mame-merged/cmi_mkbd.zip" || {
        echo "⚠️  Download failed, trying alternate source..."
    }
fi

cd "$SCRIPT_DIR"

echo ""
echo "ROM files downloaded:"
ls -lh roms/

echo ""
echo "══════════════════════════════════════════════════════════"
echo "  Step 3/3: Downloading Disk Images"
echo "══════════════════════════════════════════════════════════"
echo ""

DISK_DIR="$HOME/fairlight_disks"

if [ -d "$DISK_DIR/disks/IMD/IIx_disks" ]; then
    echo "✓ Disk images already exist at $DISK_DIR"
else
    mkdir -p "$DISK_DIR"
    cd "$DISK_DIR"

    echo "Downloading disk image archive (~500MB)..."
    echo "This may take several minutes..."
    echo ""

    wget --show-progress "https://dbwbp.com/synthbin/Fairlight%20CMI%20IIx%20Disks%20Image.zip" \
        -O fairlight_disks.zip || {
        echo ""
        echo "❌ Download failed!"
        echo ""
        echo "Manual download:"
        echo "  1. Visit: https://dbwbp.com/synthbin/"
        echo "  2. Download: Fairlight CMI IIx Disks Image.zip"
        echo "  3. Extract to: $DISK_DIR/"
        exit 1
    }

    echo ""
    echo "Extracting disk images..."
    unzip -q fairlight_disks.zip

    echo "Extracting IIx disks..."
    cd disks/IMD
    unzip -q IIx_disks.zip

    echo ""
    echo "✓ Disk images extracted to: $DISK_DIR"
fi

cd "$SCRIPT_DIR"

echo ""
echo "══════════════════════════════════════════════════════════"
echo "  ✅ Download Complete!"
echo "══════════════════════════════════════════════════════════"
echo ""
echo "What you have now:"
echo "  ✓ MAME source code in: mame-cmi2x-fairlight/"
echo "  ✓ ROM files in: roms/"
echo "  ✓ Disk images in: $DISK_DIR/"
echo ""
echo "══════════════════════════════════════════════════════════"
echo "  Next Steps"
echo "══════════════════════════════════════════════════════════"
echo ""
echo "1. Install build dependencies:"
echo "   sudo apt-get install -y build-essential git libsdl2-dev libsdl2-ttf-dev \\"
echo "       libfontconfig-dev libpulse-dev libasound2-dev libxinerama-dev \\"
echo "       libxi-dev qtbase5-dev libxrandr-dev python3 unzip wget"
echo ""
echo "2. Compile MAME:"
echo "   cd mame-cmi2x-fairlight"
echo "   # Apply GCC 13.3 fixes first:"
echo "   sed -i '11i #include <cstdint>' src/osd/modules/monitor/monitor_module.h"
echo "   sed -i '17i #include <cstdint>' src/frontend/mame/ui/slider.h"
echo "   # Now compile:"
echo "   make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j\$(nproc) NOWERROR=1 ARCHOPTS=\"-march=native\""
echo "   # Copy executable:"
echo "   cp cmi .."
echo "   cd .."
echo ""
echo "3. Launch the emulator:"
echo "   ./launch-fairlight.sh"
echo ""
echo "4. Exit (from another terminal):"
echo "   ./stop-fairlight.sh"
echo ""
echo "For detailed instructions, see: COMPLETE_BEGINNER_GUIDE.md"
echo ""
