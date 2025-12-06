# Fairlight CMI IIx Emulator - Quick Start Guide

## What You Have

This directory contains a complete Fairlight CMI IIx emulator setup using MAME (Multiple Arcade Machine Emulator). The Fairlight CMI (Computer Musical Instrument) was a revolutionary digital synthesizer and sampler from the early 1980s.

## Files in This Directory

- **[fairlight-setup.sh](fairlight-setup.sh)** - Automated setup and launch script
- **[SETUP_PROCEDURE.md](SETUP_PROCEDURE.md)** - Detailed manual setup procedure
- **mame-cmi2x-fairlight/** - MAME source code with Fairlight support
- **Fairlight CMI IIx Disks Image.zip** - System and preset disk images
- ROM files (cmi2x.zip, cmi_ankbd.zip, cmi_mkbd.zip) - Required firmware

## Quick Start (Recommended)

### Option 1: Fully Automated Setup
Run the automated setup script which will:
- Check all prerequisites
- Setup ROM files
- Extract disk images
- Compile MAME
- Launch the emulator

```bash
cd /home/acampton/fairlightCMI
./fairlight-setup.sh --auto
```

### Option 2: Interactive Menu
Run the interactive menu to choose what to do:

```bash
./fairlight-setup.sh
```

This will show you a menu with options:
1. Full Setup - Do everything needed
2. Compile MAME only
3. Launch Emulator (interactive disk selection)
4. List available disk images
5. Check MIDI devices
6. Quick launch (with default disks)
7. Exit

### Option 3: Quick Launch
If already setup, quickly launch with default disks:

```bash
./fairlight-setup.sh --quick
```

## Manual Setup

If you prefer to do things manually, follow the detailed procedure in [SETUP_PROCEDURE.md](SETUP_PROCEDURE.md).

## First Time Setup Steps

1. **Install dependencies** (if not already installed):
   ```bash
   sudo apt-get update
   sudo apt-get install -y build-essential git libsdl2-dev libsdl2-ttf-dev \
       libfontconfig-dev libpulse-dev libasound2-dev libxinerama-dev \
       libxi-dev qtbase5-dev libxrandr-dev python3 unzip wget
   ```

2. **Run the automated setup**:
   ```bash
   ./fairlight-setup.sh --auto
   ```

3. **Wait for compilation** (5-15 minutes depending on your CPU)

4. **Select disks** when prompted:
   - System disk: Usually SYSV19.IMD or similar
   - Preset disk: VOICES.IMD, STRINGS4.IMD, or any other preset

5. **Enjoy!** The emulator will launch graphically

## Using the Emulator

### Keyboard Controls

The emulator maps your PC keyboard to the Fairlight's alphanumeric keyboard:

| Function | Key |
|----------|-----|
| Home | F1 |
| Set | F2 |
| Add | F3 |
| Sub | F4 |
| Clear | F5 |
| ESC | ESC |
| Navigation | Arrow keys |
| Return | Enter |
| Normal typing | A-Z, 0-9, etc. |

### MAME Controls

| Function | Key |
|----------|-----|
| Open MAME menu | Tab |
| Reset | F3 |
| Screenshot | F12 |
| Exit emulator | ESC (hold) |
| Toggle throttle | ~ |

### In the MAME Menu (Tab)

You can:
- Change input settings
- Adjust video options
- Configure audio
- Swap disk images (Tape Control)
- Save/load states

### Changing Preset Disks

To load different sound presets:
1. Press **Tab** to open MAME menu
2. Select **Tape Control**
3. Select **flop2** (the preset disk)
4. Choose **Eject** then **Load**
5. Browse to select a different .IMD file
6. Close menu with **Tab**

## MIDI Keyboard Support

If you have a MIDI keyboard:

1. Connect your MIDI keyboard to your computer
2. Run the setup script with menu option 5 to check MIDI devices
3. When launching (option 3), enter your MIDI device name when prompted
4. Play the Fairlight with your MIDI keyboard!

## Common Issues

### "Can't find ROM files"
- Run option 1 (Full Setup) which will copy ROMs to the right location
- Or manually copy the three ROM .zip files to `mame-cmi2x-fairlight/roms/`

### "Compilation failed"
- Ensure you have all dependencies installed
- Check you have at least 4GB RAM
- Try running: `sudo apt-get install -y build-essential libsdl2-dev`

### "Black screen on start"
- Wait 30-60 seconds for the system to boot
- Make sure you selected a system disk (SYSV19.IMD or similar) as floppy 1

### "No sound"
- Check audio is working: `speaker-test -t wav -c 2`
- Try the `-sound portaudio` flag in the launch options

### Emulator runs slowly
- Close other applications
- The emulator is CPU-intensive
- Try compiling with optimizations (the script does this automatically)

## Disk Images Information

After setup, disk images are located in:
```
~/fairlight_disks/disks/IMD/
```

Types of disks:
- **System disks** (SYS*.IMD) - Required to boot the Fairlight
- **Preset/Voice disks** - Contain instrument samples and presets
- **Utility disks** - Various tools and functions

You can use different combinations. Always use a system disk in floppy 1.

## Performance Notes

- Compilation uses all CPU cores (faster on multi-core systems)
- Emulator is CPU-intensive during operation
- Audio may stutter on slower systems
- The Curtis SSM2045 filter is not emulated (samples may sound different from real hardware)

## Getting Help

- Check [SETUP_PROCEDURE.md](SETUP_PROCEDURE.md) for detailed manual instructions
- MAME documentation: https://docs.mamedev.org/
- Original repository: https://github.com/davide-ciraolo/mame-cmi2x-fairlight

## What's Missing

According to the developers, these features are not yet emulated:
1. Curtis SSM2045 filter (affects sound quality)
2. Second MIDI keyboard
3. Analog sampling card

## Examples

### Launch with specific disks
```bash
cd mame-cmi2x-fairlight
./cmi cmi2x -mouse \
    -flop1 "$HOME/fairlight_disks/disks/IMD/SYSV19.IMD" \
    -flop2 "$HOME/fairlight_disks/disks/IMD/VOICES.IMD"
```

### Launch with MIDI keyboard
```bash
./cmi cmi2x -mouse \
    -flop1 "$HOME/fairlight_disks/disks/IMD/SYSV19.IMD" \
    -flop2 "$HOME/fairlight_disks/disks/IMD/STRINGS4.IMD" \
    -midiin1 "Your MIDI Device Name"
```

### Launch with video options
```bash
./cmi cmi2x -mouse \
    -flop1 "$HOME/fairlight_disks/disks/IMD/SYSV19.IMD" \
    -flop2 "$HOME/fairlight_disks/disks/IMD/VOICES.IMD" \
    -video opengl -sound sdl
```

## Directory Structure

```
/home/acampton/fairlightCMI/
├── fairlight-setup.sh          # Main setup script (USE THIS!)
├── SETUP_PROCEDURE.md          # Detailed manual instructions
├── README_USAGE.md             # This file
├── mame-cmi2x-fairlight/       # MAME source code
│   ├── cmi                     # Compiled executable (after setup)
│   ├── roms/                   # ROM files location
│   │   ├── cmi2x.zip
│   │   ├── cmi_ankbd.zip
│   │   └── cmi_mkbd.zip
│   └── [MAME source files]
└── ~/fairlight_disks/          # Extracted disk images
    └── disks/
        └── IMD/
            ├── SYSV19.IMD
            ├── VOICES.IMD
            └── [other .IMD files]
```

## Next Steps

1. Run `./fairlight-setup.sh --auto` to setup everything
2. Wait for compilation to complete
3. Select your disks when prompted
4. Explore the Fairlight CMI!
5. Have fun with this piece of music history!

---

**Note**: This emulator preserves a historically significant musical instrument. The original Fairlight CMI cost over $20,000 in the 1980s and was used by artists like Peter Gabriel, Kate Bush, and many others.
