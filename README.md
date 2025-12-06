# Fairlight CMI IIx Emulator Setup

Complete setup and launch scripts for the Fairlight CMI IIx emulator using MAME.

## 🚀 First Time Here?

**→ Read [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md) for step-by-step instructions!**

That guide tells you:
- Where to download MAME source code
- Where to get ROM files
- Where to get disk images
- How to compile and run everything

## Quick Start

**Already have everything set up?**

### Linux

```bash
# 1. Launch emulator (window opens at 2400x1800)
./launch-fairlight.sh

# 2. To exit (from another terminal)
./stop-fairlight.sh
```

**Important:** Keep a second terminal window open to stop the emulator, as ESC and window close don't work.

### Windows

See the [windows/](windows/) directory for Windows-specific scripts and documentation:
- [windows/README_WINDOWS.md](windows/README_WINDOWS.md) - Complete Windows setup guide
- [windows/launch-fairlight.bat](windows/launch-fairlight.bat) - Windows launch script
- [windows/stop-fairlight.bat](windows/stop-fairlight.bat) - Windows stop script

## What's Included

- **Fairlight CMI IIx emulator** - Modified MAME with Fairlight CMI support
- **Launch script** - Easy startup with proper settings
- **Stop script** - Safe exit method
- **Complete documentation** - All guides and troubleshooting
- **ROM files** - Required firmware (cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip)
- **Disk images** - System and preset disks (not in repo, see setup)

## Features

✅ Windowed mode at 2400x1800 (3x native size)
✅ Mouse support for Fairlight light pen
✅ Full keyboard control (F1-F5, arrows, A-Z, 0-9)
✅ OpenGL rendering
✅ SDL audio
✅ Easy exit via terminal command

## System Requirements

- Ubuntu/Debian Linux (tested on Ubuntu 24.04)
- GCC 13.3+
- SDL2 libraries
- OpenGL support
- 4GB+ RAM
- 10GB+ disk space

## Setup Instructions

### 1. Install Dependencies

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

### 2. Get Disk Images

Download Fairlight CMI IIx disk images:
- System disk: SYSV19.IMD or similar
- Preset disks: VOICES.IMD, STRINGS4.IMD, etc.

Place in: `~/fairlight_disks/disks/IMD/IIx_disks/`

### 3. Compile MAME (if needed)

The repository includes pre-applied fixes for GCC 13.3 compatibility.

```bash
cd mame-cmi2x-fairlight
make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j$(nproc) NOWERROR=1 ARCHOPTS="-march=native"
```

Compilation takes 5-15 minutes depending on CPU cores.

### 4. Launch

```bash
./launch-fairlight.sh
```

## Usage

### Controls

| Key | Function |
|-----|----------|
| Click in window | Capture mouse for light pen |
| F1-F5 | Fairlight function keys (Home, Set, Add, Sub, Clear) |
| Arrow keys | Navigate menus |
| Enter | Select/Return |
| A-Z, 0-9 | Alphanumeric input |

### Exit

ESC and window close **don't work**. You must exit via terminal:

```bash
./stop-fairlight.sh
```

Or directly:
```bash
pkill -9 cmi
```

**Recommended:** Create a keyboard shortcut:
- Settings → Keyboard → Custom Shortcuts
- Command: `pkill -9 cmi`
- Shortcut: Ctrl+Alt+K

## Documentation

- **[START_HERE.txt](START_HERE.txt)** - Quick start guide
- **[WORKING_SETUP.txt](WORKING_SETUP.txt)** - Complete workflow
- **[HOW_TO_EXIT.txt](HOW_TO_EXIT.txt)** - All exit methods
- **[CREATE_EXIT_SHORTCUT.txt](CREATE_EXIT_SHORTCUT.txt)** - Keyboard shortcut setup
- **[STUCK_FOCUS_FIXES.txt](STUCK_FOCUS_FIXES.txt)** - Emergency exit procedures
- **[BUILD_FIXES.md](BUILD_FIXES.md)** - Compilation fixes applied
- **[SETUP_PROCEDURE.md](SETUP_PROCEDURE.md)** - Detailed manual setup
- **[CONTROLS.txt](CONTROLS.txt)** - Complete keyboard reference

## Build Fixes Applied

This version includes fixes for GCC 13.3 compatibility:

1. **Missing SDL2_ttf** - Added libsdl2-ttf-dev dependency
2. **Missing `<cstdint>`** - Added to:
   - `src/osd/modules/monitor/monitor_module.h`
   - `src/frontend/mame/ui/slider.h`

See [BUILD_FIXES.md](BUILD_FIXES.md) for details.

## Troubleshooting

### Can't Exit
- Use terminal: `./stop-fairlight.sh` or `pkill -9 cmi`
- If Alt+Tab doesn't work: Press Super key → click terminal
- Emergency: Ctrl+Alt+F3 → login → `pkill -9 cmi` → Ctrl+Alt+F2

### Mouse Not Working
- Click in the window to capture mouse
- Mouse should work for light pen interface
- If stuck, exit and relaunch

### Compilation Fails
- Ensure all dependencies installed
- Check GCC version: `gcc --version` (needs 13.3+)
- See [BUILD_FIXES.md](BUILD_FIXES.md)

### Black Screen
- Wait 30-60 seconds for Fairlight to boot
- Check system disk is loaded correctly
- Verify disk path in launch script

## About the Fairlight CMI

The Fairlight CMI (Computer Musical Instrument) was a revolutionary digital synthesizer and sampler from the early 1980s. Originally costing over $25,000, it was used by artists like:

- Peter Gabriel
- Kate Bush
- Herbie Hancock
- Jan Hammer
- Many 1980s pop and electronic artists

This MAME emulation allows you to experience this historic instrument on modern hardware.

## Known Limitations

Per the original developers:
1. Curtis SSM2045 filter not emulated (affects sound quality)
2. Second MIDI keyboard not implemented
3. Analog sampling card not implemented

## Credits

- **MAME Team** - Original MAME emulator
- **Fairlight CMI IIx MAME fork** - https://github.com/davide-ciraolo/mame-cmi2x-fairlight
- **Setup scripts and documentation** - This repository

## License

- MAME: GPL-2.0+ (see mame-cmi2x-fairlight/COPYING)
- Setup scripts: MIT (see LICENSE)

## Support

For MAME-related issues, see: https://docs.mamedev.org/

For setup script issues, open an issue in this repository.
