# Fairlight CMI IIx Emulator - Analysis & Setup Summary

## Analysis Completed: December 4, 2025

### What Was Found

Your directory contains a complete Fairlight CMI IIx emulator implementation based on MAME (Multiple Arcade Machine Emulator). This is a custom fork specifically designed to emulate the legendary Fairlight CMI IIx synthesizer/sampler from the early 1980s.

#### Directory Contents:
1. **mame-cmi2x-fairlight/** - Modified MAME source code with Fairlight CMI support
2. **ROM Files** - Required firmware (cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip) ✓ Present
3. **Disk Images** - Fairlight CMI IIx Disks Image.zip (126MB archive) ✓ Present
4. **Build System** - Complete MAME build system with makefiles ✓ Ready

### System Analysis

**Current Status:**
- MAME source code: ✓ Present (not compiled yet)
- ROM files: ✓ Available in multiple locations
- Disk images: ✓ Archive present (needs extraction)
- Build tools: ✓ All required tools installed
- SDL2 libraries: ✓ Installed
- CPU cores: 32 (excellent for fast compilation)

**What Needs to Be Done:**
1. Copy ROM files to correct location
2. Extract disk images
3. Compile MAME with Fairlight CMI driver
4. Launch emulator with system and preset disks

### Created Files & Scripts

#### 1. **fairlight-setup.sh** (Automated Setup Script)
   - **Purpose**: One-click setup, compilation, and launching
   - **Features**:
     - Checks all prerequisites
     - Sets up ROM files automatically
     - Extracts disk images
     - Compiles MAME with optimizations
     - Interactive disk selection
     - MIDI device detection
     - Multiple launch modes

   - **Usage Modes**:
     ```bash
     ./fairlight-setup.sh --auto   # Fully automated setup
     ./fairlight-setup.sh          # Interactive menu
     ./fairlight-setup.sh --quick  # Quick launch (if setup)
     ./fairlight-setup.sh --launch # Launch with disk selection
     ```

#### 2. **SETUP_PROCEDURE.md** (Detailed Manual)
   - Complete step-by-step manual procedure
   - Prerequisites and dependencies
   - Compilation instructions
   - Configuration details
   - Troubleshooting guide
   - Keyboard mappings
   - MIDI setup instructions

#### 3. **README_USAGE.md** (User Guide)
   - Quick start instructions
   - Usage examples
   - Keyboard controls reference
   - MIDI keyboard support
   - Common issues and solutions
   - Disk management
   - Performance notes

#### 4. **QUICK_START.txt** (Quick Reference)
   - One-page quick reference card
   - Fastest way to get started
   - Control shortcuts
   - Troubleshooting quick tips
   - ASCII art formatted for terminal viewing

### Technical Details

#### Compilation Process:
- **Method**: Make-based build system
- **Target**: `SUBTARGET=cmi` (builds only CMI driver, not full MAME)
- **Sources**: `src/mame/fairlight/cmi.cpp`
- **Optimization**: `-march=native` (CPU-specific optimizations)
- **Parallelization**: Uses all 32 CPU cores (`-j32`)
- **Time Estimate**: 5-10 minutes on your 32-core system
- **Output**: `cmi` executable (~100-200MB)

#### ROM Requirements:
- **cmi2x.zip** - Main Fairlight CMI IIx firmware
- **cmi_ankbd.zip** - Alphanumeric keyboard firmware
- **cmi_mkbd.zip** - Music keyboard firmware

All ROMs are present in your directory and will be automatically copied to `mame-cmi2x-fairlight/roms/`.

#### Disk Images:
The archive contains:
- **System disks** (SYSV19.IMD, etc.) - Required to boot
- **Preset/Voice disks** - Instrument samples and presets
- **Format**: IMD (ImageDisk format)
- **Location after extraction**: `~/fairlight_disks/disks/IMD/`

### Launch Configuration

The emulator will be launched with:
```bash
./cmi cmi2x -mouse \
    -flop1 "<system-disk.IMD>" \     # System/boot disk
    -flop2 "<preset-disk.IMD>" \      # Voices/samples disk
    -video opengl \                    # OpenGL video
    -sound sdl \                       # SDL audio
    -midiin1 "<device>" (optional)     # MIDI input
```

### Features & Limitations

#### Emulated Features:
- Full Fairlight CMI IIx hardware
- Dual floppy disk drives
- Alphanumeric keyboard
- Music keyboard (via MIDI or computer keyboard)
- Graphics display
- Sound synthesis and playback
- Disk I/O operations

#### Known Limitations (per original developers):
1. **Curtis SSM2045 filter** - Not emulated (affects sound quality)
2. **Second MIDI keyboard** - Not implemented
3. **Analog sampling card** - Not implemented

### Keyboard Mapping

The script documents the complete keyboard mapping:
- **F1-F5**: Fairlight function keys (Home, Set, Add, Sub, Clear)
- **Tab**: MAME menu
- **ESC (hold)**: Exit emulator
- **F12**: Screenshot
- Standard alphanumeric keys map to Fairlight keyboard

### MIDI Support

The setup script includes:
- Automatic MIDI device detection
- Interactive MIDI device selection
- Support for MIDI input (music keyboard)
- Instructions for listing MIDI devices

### Dependencies

All required dependencies are documented and checked:
```
build-essential     - GCC, G++, Make
libsdl2-dev        - SDL2 development libraries
libsdl2-ttf-dev    - SDL2 TTF support
libfontconfig-dev  - Font configuration
libpulse-dev       - PulseAudio support
libasound2-dev     - ALSA audio support
libxinerama-dev    - X11 Xinerama extension
libxi-dev          - X11 input extension
qtbase5-dev        - Qt5 base development
libxrandr-dev      - X11 RandR extension
python3            - Python 3
unzip              - Archive extraction
wget               - File downloads
```

All are already installed on your system.

### Procedure Overview

The automated script follows this procedure:

1. **Check Prerequisites** (✓)
   - Verify all build tools present
   - Check SDL2 libraries
   - Confirm system compatibility

2. **Setup ROMs** (automatic)
   - Copy ROM files to `mame-cmi2x-fairlight/roms/`
   - Verify all three required ROMs present

3. **Extract Disk Images** (automatic)
   - Extract `Fairlight CMI IIx Disks Image.zip`
   - Extract nested `IIx_disks.zip`
   - Place IMD files in `~/fairlight_disks/disks/IMD/`

4. **Compile MAME** (5-10 minutes)
   - Build only CMI driver (faster than full MAME)
   - Use all 32 CPU cores
   - Apply CPU-specific optimizations
   - Create `cmi` executable

5. **Launch Emulator** (interactive)
   - Detect MIDI devices
   - Select system disk (floppy 1)
   - Select preset disk (floppy 2)
   - Launch with optimal settings

### Usage Recommendations

**For First-Time Setup:**
```bash
./fairlight-setup.sh --auto
```
This will do everything automatically with minimal interaction.

**For Regular Use:**
```bash
./fairlight-setup.sh --quick
```
Quick launch with sensible defaults.

**For Advanced Users:**
```bash
./fairlight-setup.sh
```
Interactive menu with full control over options.

### File Structure After Setup

```
/home/acampton/fairlightCMI/
├── fairlight-setup.sh              # Main setup script
├── SETUP_PROCEDURE.md              # Detailed manual
├── README_USAGE.md                 # User guide
├── QUICK_START.txt                 # Quick reference
├── ANALYSIS_SUMMARY.md             # This file
├── mame-cmi2x-fairlight/
│   ├── cmi                         # Compiled executable (after build)
│   ├── roms/
│   │   ├── cmi2x.zip              # ✓ Will be copied here
│   │   ├── cmi_ankbd.zip          # ✓ Will be copied here
│   │   └── cmi_mkbd.zip           # ✓ Will be copied here
│   └── [MAME source files...]
└── ~/fairlight_disks/              # Disk images (after extraction)
    └── disks/
        └── IMD/
            ├── SYSV19.IMD          # System disk
            ├── VOICES.IMD          # Preset disk
            ├── STRINGS4.IMD        # Preset disk
            └── [more .IMD files]
```

### Performance Considerations

**Compilation:**
- Uses all 32 cores: Very fast compilation (~5-10 min)
- Memory usage: ~2-4GB during compilation
- Disk space: ~500MB for compiled output

**Runtime:**
- CPU: Single-threaded, may use 100% of one core
- Memory: ~200-500MB
- Graphics: OpenGL accelerated
- Audio: Low latency SDL audio

### Next Steps

1. **Run the setup script:**
   ```bash
   cd /home/acampton/fairlightCMI
   ./fairlight-setup.sh --auto
   ```

2. **Wait for compilation** (monitor progress, ~5-10 minutes)

3. **Select disks** when prompted:
   - System disk: Choose SYSV19.IMD (or similar)
   - Preset disk: Choose VOICES.IMD (or any preset you like)

4. **Optional**: Connect MIDI keyboard and enter device name

5. **Launch and explore!**

### Historical Context

The Fairlight CMI IIx was released in 1982 and was one of the first digital sampling synthesizers. It cost approximately $25,000-$30,000 USD at launch and was used by numerous famous artists:

- **Peter Gabriel** - Pioneered its use in popular music
- **Kate Bush** - Used extensively on "The Dreaming" and "Hounds of Love"
- **Herbie Hancock** - "Rockit" featured CMI sounds
- **Trevor Horn** - Production work with Art of Noise and others
- **Jan Hammer** - "Miami Vice" theme
- **Many others** in 1980s pop, rock, and electronic music

This emulator allows you to experience this historic instrument without the $30,000 price tag!

### Support & Resources

- **Local Documentation**: All MD files in this directory
- **Original Repository**: https://github.com/davide-ciraolo/mame-cmi2x-fairlight
- **MAME Documentation**: https://docs.mamedev.org/
- **Fairlight Resources**: archive.org has manuals and additional disk images

### Summary

Everything is ready for setup. Simply run:
```bash
./fairlight-setup.sh --auto
```

All documentation and scripts have been created to make the process as smooth as possible. The automated script handles all the complexity, while the detailed manuals are available if you need to understand or customize anything.

**Estimated time from now to running emulator: 10-15 minutes**
(including compilation time)

---
*Analysis completed by Claude Code - December 4, 2025*
