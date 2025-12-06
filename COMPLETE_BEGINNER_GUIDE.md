# Complete Beginner's Guide - Fairlight CMI IIx Emulator

**Never used an emulator before? Start here!**

This guide assumes you know nothing and walks you through everything step-by-step.

---

## What You're Getting

A complete Fairlight CMI IIx synthesizer from the 1980s, running on your computer. Used by Peter Gabriel, Kate Bush, and many others. Originally cost $25,000 - now free!

---

## Choose Your Platform

### 🐧 **Linux Users** → Continue below

### 🪟 **Windows Users** → Go to [windows/README_WINDOWS.md](windows/README_WINDOWS.md)

---

## Linux Setup - Complete Instructions

### Step 0: What You Need to Download

You need **3 things** that are NOT included in this repository:

1. **MAME Source Code** - The emulator software (~2GB)
2. **ROM Files** - The Fairlight's firmware (3 files, ~50KB)
3. **Disk Images** - The Fairlight's operating system and sounds (~500MB)

**Why aren't they included?**
- MAME source is 2GB+ (too large for GitHub)
- ROM files are copyrighted (legal gray area)
- Disk images are 500MB+ (too large)

Don't worry - I'll tell you exactly where to get them!

### 🚀 Easy Mode: Automatic Download

**Want to download everything automatically?**

```bash
cd /home/acampton/fairlightCMI/
./download-everything.sh
```

This script downloads all 3 items for you (MAME source, ROMs, disk images).

Then skip to **Step 5** below!

### 📋 Manual Mode: Step-by-Step

**Prefer to do it manually? Continue reading:**

---

### Step 1: Install Build Tools

Open a terminal and run:

```bash
sudo apt-get update
sudo apt-get install -y \
    build-essential \
    git \
    libsdl2-dev \
    libsdl2-ttf-dev \
    libfontconfig-dev \
    libpulse-dev \
    libasound2-dev \
    libxinerama-dev \
    libxi-dev \
    qtbase5-dev \
    libxrandr-dev \
    python3 \
    unzip \
    wget
```

**What this does:** Installs compilers and libraries needed to build MAME.

**Time:** 2-5 minutes

---

### Step 2: Get MAME Source Code

```bash
cd /home/acampton/fairlightCMI/
git clone https://github.com/davide-ciraolo/mame-cmi2x-fairlight.git
```

**What this does:** Downloads the modified MAME emulator with Fairlight support.

**Size:** ~2GB

**Time:** 5-10 minutes (depends on internet speed)

---

### Step 3: Get ROM Files

You need these 3 ROM files:
- `cmi2x.zip`
- `cmi_ankbd.zip`
- `cmi_mkbd.zip`

**Where to get them:**

**Option A - Direct Link (Recommended):**
```bash
cd /home/acampton/fairlightCMI/
mkdir -p roms
cd roms

# Download from Archive.org MAME ROM set
wget "https://archive.org/download/mame-merged/mame-merged/cmi2x.zip"
wget "https://archive.org/download/mame-merged/mame-merged/cmi_ankbd.zip"
wget "https://archive.org/download/mame-merged/mame-merged/cmi_mkbd.zip"
```

**Option B - GitHub Gist:**
See: https://gist.github.com/vmartins/c8c3aebce8936402bdf99a30ce1a43e9

**IMPORTANT:** Keep the files as `.zip` - don't extract them!

---

### Step 4: Get Disk Images

**Download the disk image archive:**

```bash
cd ~
mkdir -p fairlight_disks
cd fairlight_disks

wget "https://dbwbp.com/synthbin/Fairlight%20CMI%20IIx%20Disks%20Image.zip" -O fairlight_disks.zip
```

**Extract it:**

```bash
unzip fairlight_disks.zip
cd disks/IMD
unzip IIx_disks.zip
```

**Verify you have the files:**

```bash
ls -la IIx_disks/
```

You should see folders like:
- `IIx System Rev 19/` (contains SYSV19.IMD)
- `IIx Library/` (contains STRINGS4.IMD, VOICES.IMD, etc.)

**Size:** ~500MB

**Time:** 5-10 minutes

---

### Step 5: Apply Build Fixes

The MAME source has compatibility issues with modern GCC. We've already fixed them!

```bash
cd /home/acampton/fairlightCMI/mame-cmi2x-fairlight

# Add missing include to monitor_module.h
sed -i '11i #include <cstdint>' src/osd/modules/monitor/monitor_module.h

# Add missing include to slider.h
sed -i '17i #include <cstdint>' src/frontend/mame/ui/slider.h
```

**What this does:** Adds missing C++ headers for GCC 13.3 compatibility.

---

### Step 6: Compile MAME

```bash
cd /home/acampton/fairlightCMI/mame-cmi2x-fairlight

make SUBTARGET=cmi \
    SOURCES=src/mame/fairlight/cmi.cpp \
    -j$(nproc) \
    NOWERROR=1 \
    ARCHOPTS="-march=native"
```

**What this does:** Compiles only the Fairlight CMI emulator (not all of MAME).

**Time:** 5-15 minutes (depends on CPU cores)

**Progress:** You'll see lots of compilation messages - this is normal!

**Success:** When done, you'll have a `cmi` executable

**Verify:**
```bash
ls -lh cmi
# Should show: cmi (30-40 MB)
```

---

### Step 7: Copy Executable

```bash
cp cmi /home/acampton/fairlightCMI/
```

---

### Step 8: Configure Launch Script

Edit the launch script to point to your disk images:

```bash
cd /home/acampton/fairlightCMI/
nano launch-fairlight.sh
```

Find these lines (around line 24-25):

```bash
SYSTEM_DISK="$HOME/fairlight_disks/disks/IMD/IIx_disks/IIx System Rev 19/SYSV19.IMD"
PRESET_DISK="$HOME/fairlight_disks/disks/IMD/IIx_disks/IIx Library/STRINGS4.IMD"
```

**Make sure they match where you extracted the disk images!**

If you followed Step 4 exactly, these paths should already be correct.

**Save and exit:** Ctrl+X, then Y, then Enter

---

### Step 9: Launch!

```bash
./launch-fairlight.sh
```

**What happens:**
1. A window opens at 2400x1800 pixels
2. Black screen for 30-60 seconds (Fairlight is booting)
3. Fairlight CMI interface appears!
4. Click in the window to capture the mouse

**If you see the Fairlight interface - SUCCESS!** 🎉

---

### Step 10: How to Exit

**IMPORTANT:** ESC and the X button DON'T WORK!

**To exit, open a second terminal:**

```bash
./stop-fairlight.sh
```

**Or use this command directly:**

```bash
pkill -9 cmi
```

**Recommended:** Create a keyboard shortcut (Ctrl+Alt+K) - see [CREATE_EXIT_SHORTCUT.txt](CREATE_EXIT_SHORTCUT.txt)

---

## Troubleshooting

### "Command not found" when running launch-fairlight.sh

Make it executable:
```bash
chmod +x launch-fairlight.sh stop-fairlight.sh
```

### "cmi: No such file or directory"

You didn't copy the executable from Step 7. Run:
```bash
cp mame-cmi2x-fairlight/cmi .
```

### "Required files are missing" error

ROM files aren't in the right place. Make sure:
```bash
ls -la roms/
# Should show: cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip
```

### "Unable to open disk image"

Disk paths are wrong in `launch-fairlight.sh`. Edit the file and check:
- SYSTEM_DISK points to SYSV19.IMD
- PRESET_DISK points to STRINGS4.IMD (or another preset)

### Black screen forever

Wait 60 seconds. If still black:
- Check system disk exists: `ls -la ~/fairlight_disks/disks/IMD/IIx_disks/IIx\ System\ Rev\ 19/SYSV19.IMD`
- Check launch script paths are correct

### Compilation fails

See [BUILD_FIXES.md](BUILD_FIXES.md) for detailed compilation troubleshooting.

### Can't switch away from window (Alt+Tab not working)

Emergency exit:
1. Press **Ctrl+Alt+F3** (switches to text console)
2. Login with your username and password
3. Type: `pkill -9 cmi`
4. Press **Ctrl+Alt+F2** (back to desktop)

---

## Quick Reference

### Launch
```bash
./launch-fairlight.sh
```

### Exit
```bash
./stop-fairlight.sh
```

### Basic Controls
- **Click in window** - Capture mouse
- **F1-F5** - Function keys
- **Arrow keys** - Navigate
- **Enter** - Select
- **A-Z, 0-9** - Type

---

## What's Next?

1. **Learn the Fairlight** - See [CONTROLS.txt](CONTROLS.txt)
2. **Try different sounds** - Edit `PRESET_DISK` in launch script to load different libraries (BRASS1.IMD, VOICES.IMD, etc.)
3. **Create exit shortcut** - See [CREATE_EXIT_SHORTCUT.txt](CREATE_EXIT_SHORTCUT.txt)

---

## File Locations Summary

```
/home/acampton/fairlightCMI/
├── cmi                          ← Compiled emulator
├── launch-fairlight.sh          ← Launch script
├── stop-fairlight.sh            ← Exit script
├── roms/
│   ├── cmi2x.zip               ← ROM files (keep zipped!)
│   ├── cmi_ankbd.zip
│   └── cmi_mkbd.zip
└── mame-cmi2x-fairlight/        ← Source code

~/fairlight_disks/
└── disks/
    └── IMD/
        └── IIx_disks/
            ├── IIx System Rev 19/
            │   └── SYSV19.IMD    ← System disk
            └── IIx Library/
                ├── STRINGS4.IMD  ← Preset disks
                ├── VOICES.IMD
                └── (many more...)
```

---

## Need Help?

- **Exit issues:** [HOW_TO_EXIT.txt](HOW_TO_EXIT.txt)
- **Stuck in window:** [STUCK_FOCUS_FIXES.txt](STUCK_FOCUS_FIXES.txt)
- **Build problems:** [BUILD_FIXES.md](BUILD_FIXES.md)
- **Detailed setup:** [SETUP_PROCEDURE.md](SETUP_PROCEDURE.md)

---

**Enjoy your Fairlight CMI IIx!** 🎹🎵
