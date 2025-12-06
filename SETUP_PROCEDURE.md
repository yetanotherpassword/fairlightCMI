# Fairlight CMI IIx Emulator Setup Procedure

## Overview
This document outlines the complete procedure to setup, compile, configure, and run the Fairlight CMI IIx emulator using MAME on Linux.

## Prerequisites

### System Requirements
- Linux system (tested on Ubuntu/Debian)
- At least 4GB RAM
- 10GB free disk space
- CPU with multiple cores (compilation will be faster)

### Required Software Packages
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

## Setup Procedure

### Step 1: Verify Directory Structure
Your directory should contain:
- `mame-cmi2x-fairlight/` - MAME source code with Fairlight CMI support
- ROM files (cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip)
- `Fairlight CMI IIx Disks Image.zip` - Disk images archive

### Step 2: Prepare ROMs
Copy ROM files to the MAME roms directory:
```bash
cp cmi2x.zip cmi_ankbd.zip cmi_mkbd.zip mame-cmi2x-fairlight/roms/
```

### Step 3: Extract Disk Images
```bash
# Create a working directory for disk images
mkdir -p ~/fairlight_disks

# Extract disk images
unzip "Fairlight CMI IIx Disks Image.zip" -d ~/fairlight_disks/

# Extract the IIx IMD disk images
cd ~/fairlight_disks/disks/IMD/
unzip IIx_disks.zip
```

The disk images will be in IMD format (ImageDisk format). You'll need:
- **System Disk**: SYSV19.IMD or similar (required to boot)
- **Preset Disks**: VOICES.IMD, STRINGS4.IMD, etc. (sound samples)

### Step 4: Compile MAME for Fairlight CMI
```bash
cd /home/acampton/fairlightCMI/mame-cmi2x-fairlight

# Compile only the CMI driver (much faster than full MAME)
# Using all available CPU cores for compilation
make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j$(nproc) NOWERROR=1

# Optional: Add CPU-specific optimizations
# make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j$(nproc) ARCHOPTS="-march=native" NOWERROR=1
```

This will create an executable named `cmi` in the main directory.

Compilation time:
- With 8 cores: ~10-15 minutes
- With 16+ cores: ~5-10 minutes

### Step 5: Verify Compilation
```bash
# Check if executable was created
ls -lh cmi

# Test the executable
./cmi --help
```

### Step 6: Setup MIDI (Optional)
If you have a MIDI keyboard:
```bash
# List available MIDI devices
./cmi --listmidi

# Note the name of your MIDI device for use in launch command
```

### Step 7: Launch the Emulator

Basic launch command:
```bash
./cmi cmi2x -mouse \
    -flop1 "~/fairlight_disks/disks/IMD/SYSV19.IMD" \
    -flop2 "~/fairlight_disks/disks/IMD/VOICES.IMD"
```

With MIDI keyboard:
```bash
./cmi cmi2x -mouse \
    -flop1 "~/fairlight_disks/disks/IMD/SYSV19.IMD" \
    -flop2 "~/fairlight_disks/disks/IMD/VOICES.IMD" \
    -midiin1 "Your MIDI Device Name"
```

## Usage Notes

### Keyboard Controls
The emulator uses specific key mappings for the Fairlight's alphanumeric keyboard:
- **F1**: Home
- **F2**: Set
- **F3**: Add
- **F4**: Sub
- **F5**: Clear
- **ESC**: ESC
- **Arrow keys**: Navigation
- **Enter**: Return

You can reconfigure these in the MAME input settings menu (Tab key during emulation).

### MAME Controls
- **Tab**: Open MAME menu
- **F3**: Reset
- **F12**: Screenshot
- **ESC (held)**: Exit emulator
- **~**: Toggle throttle

### Changing Disks
You can swap the preset disk (flop2) at any time:
1. Press Tab to open MAME menu
2. Select "Tape Control"
3. Eject and load new disk image

### Performance Tips
1. The emulator may be CPU-intensive. Close unnecessary applications.
2. If audio stutters, try adjusting audio latency in MAME settings.
3. For better performance, use the `-video opengl` flag.

## Troubleshooting

### "Can't find ROM files"
- Ensure ROM files are in `mame-cmi2x-fairlight/roms/`
- ROM filenames must be exact: cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip

### "Disk not found"
- Use absolute paths or relative paths from the MAME directory
- Ensure disk image files are extracted (not inside .zip)

### Compilation Errors
- Install missing development packages
- Try adding `NOWERROR=1` flag to ignore warnings
- Ensure you have at least 4GB RAM for compilation

### Black Screen on Start
- Wait 30-60 seconds for system to boot
- Ensure system disk (SYSV19.IMD) is in -flop1
- Try a different system disk version

### No Sound
- Check audio device: `./cmi -verbose`
- Try `-sound portaudio` or `-sound sdl` flags
- Verify SDL2 audio is working on your system

## Known Limitations

According to the README, these features are missing from the emulation:
1. Curtis SSM2045 filter emulation - samples may sound rough
2. Second MIDI keyboard not implemented
3. Analog sampling card not implemented

## Additional Resources

- [MAME Documentation](https://docs.mamedev.org/)
- [Fairlight CMI IIx Repository](https://github.com/davide-ciraolo/mame-cmi2x-fairlight)
- Original Fairlight CMI manuals (if available in archive.org)

## File Locations Summary

```
/home/acampton/fairlightCMI/
├── mame-cmi2x-fairlight/          # MAME source code
│   ├── cmi                         # Compiled executable (after build)
│   └── roms/                       # ROM files location
│       ├── cmi2x.zip
│       ├── cmi_ankbd.zip
│       └── cmi_mkbd.zip
└── fairlight_disks/                # Disk images (after extraction)
    └── disks/
        └── IMD/
            ├── SYSV19.IMD          # System disk
            ├── VOICES.IMD          # Preset disk
            └── [other .IMD files]
```
