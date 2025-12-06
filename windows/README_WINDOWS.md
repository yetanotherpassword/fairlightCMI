# Fairlight CMI IIx Emulator - Windows Setup

Complete setup and launch scripts for the Fairlight CMI IIx emulator on Windows using MAME.

## 🚀 First Time Here?

**→ Read [SETUP_WINDOWS.txt](SETUP_WINDOWS.txt) for complete step-by-step instructions!**

That guide tells you:
- Where to download the Windows executable
- Where to get ROM files
- Where to get disk images
- How to configure and run everything

## Quick Start

**Already have everything set up?**

1. **Download and extract** the pre-compiled MAME CMI build for Windows
2. **Place ROM files** in the `roms` folder
3. **Extract disk images** to `C:\Users\Public\fairlight_disks\`
4. **Edit** `launch-fairlight.bat` to set correct disk paths
5. **Double-click** `launch-fairlight.bat` to launch

**To Exit:** Open Task Manager (Ctrl+Shift+Esc) and end `cmi.exe` process
OR run `stop-fairlight.bat`

## Files Included

- **launch-fairlight.bat** - Launch script (edit disk paths first)
- **stop-fairlight.bat** - Safe exit script
- **README_WINDOWS.md** - This file
- **SETUP_WINDOWS.txt** - Detailed setup guide
- **EXIT_WINDOWS.txt** - Exit procedures

## System Requirements

- Windows 10 or 11 (64-bit recommended)
- 4GB+ RAM
- DirectX 9.0c or newer
- 10GB+ disk space
- Pre-compiled MAME CMI executable

## Setup Instructions

### 1. Get Pre-compiled MAME CMI

**Option A: Download Pre-built** (Easiest)

Download from: https://github.com/davide-ciraolo/mame-cmi2x-fairlight/releases

Extract to get `cmi.exe` and place it in this `windows` directory.

**Option B: Build on Linux** (If you have the Linux source)

If you're on Linux with the MAME source already, you can cross-compile for Windows:

```bash
cd windows/
./build-windows-version.sh
```

This uses MinGW to build `cmi.exe` on Linux. See [BUILD_WINDOWS_ON_LINUX.md](BUILD_WINDOWS_ON_LINUX.md) for details.

**Option C: Compile on Windows** (Advanced)

Requires MinGW-w64 on Windows. See MAME documentation.

### 2. Get ROM Files

You need these ROM files in a `roms` subdirectory:
- `cmi2x.zip`
- `cmi_ankbd.zip`
- `cmi_mkbd.zip`

Sources:
- https://gist.github.com/vmartins/c8c3aebce8936402bdf99a30ce1a43e9
- https://archive.org/details/mame-merged

Create directory structure:
```
windows\
  cmi.exe
  launch-fairlight.bat
  stop-fairlight.bat
  roms\
    cmi2x.zip
    cmi_ankbd.zip
    cmi_mkbd.zip
```

### 3. Get Disk Images

Download from: https://dbwbp.com/synthbin/Fairlight%20CMI%20IIx%20Disks%20Image.zip

Extract to: `C:\Users\Public\fairlight_disks\`

You should have:
```
C:\Users\Public\fairlight_disks\
  IIx System Rev 19\
    SYSV19.IMD
  IIx Library\
    STRINGS4.IMD
    VOICES.IMD
    BRASS1.IMD
    ... (many more)
```

### 4. Configure Launch Script

Edit `launch-fairlight.bat` in Notepad and set your disk paths:

```batch
set SYSTEM_DISK=C:\Users\Public\fairlight_disks\IIx System Rev 19\SYSV19.IMD
set PRESET_DISK=C:\Users\Public\fairlight_disks\IIx Library\STRINGS4.IMD
```

Change these paths to match where you extracted the disk images.

### 5. Launch Emulator

Double-click `launch-fairlight.bat`

The emulator will open in a 2400x1800 window.

## Usage

### Controls

| Key | Function |
|-----|----------|
| Click in window | Capture mouse for light pen |
| F1-F5 | Fairlight function keys (Home, Set, Add, Sub, Clear) |
| Arrow keys | Navigate menus |
| Enter | Select/Return |
| A-Z, 0-9 | Alphanumeric input |

### Exit Methods

**ESC and window close DON'T WORK on Windows either!**

**Method 1 - Task Manager (Recommended):**
1. Press **Ctrl+Shift+Esc** to open Task Manager
2. Find **cmi.exe** in Processes tab
3. Right-click → **End Task**

**Method 2 - Stop Script:**
1. Double-click `stop-fairlight.bat`
2. Emulator will be terminated

**Method 3 - Command Line:**
1. Open Command Prompt
2. Type: `taskkill /F /IM cmi.exe`
3. Press Enter

**TIP:** Keep Task Manager open while running the emulator for quick exit!

## Changing Disks

To use different preset disks:

1. Stop the emulator
2. Edit `launch-fairlight.bat`
3. Change the `PRESET_DISK` path
4. Save and relaunch

Available disks in IIx Library:
- ANASYNTH.IMD
- ANIMALS.IMD
- BASSES.IMD
- BELLS.IMD
- BRASS1.IMD, BRASS2.IMD
- CHORAL.IMD
- DRUMS.IMD
- EFFECTS1-4.IMD
- STRINGS2-4.IMD
- VOICES.IMD
- WOODWIND.IMD
- And many more...

## Command Line Options

### Window Size

Change resolution in `launch-fairlight.bat`:
```batch
-resolution 1600x1200    REM Smaller (2x)
-resolution 2400x1800    REM Current (3x)
-resolution 3200x2400    REM Larger (4x)
```

### Audio Options

Default is DirectSound (`-sound dsound`). Alternatives:
```batch
-sound portaudio    REM PortAudio
-sound sdl          REM SDL audio
-sound none         REM No audio
```

### MIDI Support

To use MIDI keyboard:

1. Connect MIDI device
2. Run: `cmi.exe --listmidi`
3. Note your device name
4. Add to launch script:
```batch
-midiin1 "Your MIDI Device Name"
```

## Troubleshooting

### Can't Find cmi.exe

- Ensure `cmi.exe` is in the `windows` directory
- Download from releases page
- Or compile from source

### ROM Files Not Found

Error: `cmi2x: Required files are missing`

Solution:
1. Create `roms` subdirectory
2. Place all 3 ROM .zip files there
3. Don't extract the ROM zips - keep them as .zip files

### Disk Image Not Found

Error: `Unable to open disk image`

Solution:
1. Check paths in `launch-fairlight.bat` are correct
2. Use full absolute paths (C:\Users\Public\...)
3. Ensure .IMD files are extracted (not in .zip)
4. Check for typos in filenames

### Black Screen

- Wait 30-60 seconds for Fairlight to boot
- Check system disk path is correct
- Verify SYSV19.IMD exists

### Can't Exit / Task Manager Not Working

If completely stuck:

1. Press **Ctrl+Alt+Del**
2. Choose **Task Manager**
3. End cmi.exe process

Or:
1. Press **Windows Key + R**
2. Type: `taskkill /F /IM cmi.exe`
3. Press Enter

### No Sound

- Check volume in Windows
- Check volume in MAME (= and - keys)
- Try different audio driver in launch script

### Window Too Large/Small

Edit resolution in `launch-fairlight.bat`:
- Small: `-resolution 1280x960`
- Medium: `-resolution 1920x1440`
- Large: `-resolution 2400x1800`
- Extra Large: `-resolution 3200x2400`

## Advanced Configuration

### Custom Keyboard Shortcuts

Create AutoHotkey script to kill emulator:

```ahk
^!k::  ; Ctrl+Alt+K
Run, taskkill /F /IM cmi.exe
return
```

Save as `kill-fairlight.ahk` and run with AutoHotkey.

### Batch File for Multiple Presets

Create multiple .bat files for different setups:

`launch-brass.bat`:
```batch
set PRESET_DISK=C:\Users\Public\fairlight_disks\IIx Library\BRASS1.IMD
```

`launch-strings.bat`:
```batch
set PRESET_DISK=C:\Users\Public\fairlight_disks\IIx Library\STRINGS4.IMD
```

## Directory Structure

```
windows\
  cmi.exe                    Windows MAME executable
  launch-fairlight.bat       Launch script
  stop-fairlight.bat         Stop script
  README_WINDOWS.md          This file
  SETUP_WINDOWS.txt          Detailed setup
  EXIT_WINDOWS.txt           Exit guide
  roms\
    cmi2x.zip                ROM files
    cmi_ankbd.zip
    cmi_mkbd.zip

C:\Users\Public\fairlight_disks\
  IIx System Rev 19\         System disks
    SYSV19.IMD
  IIx Library\               Preset disks
    VOICES.IMD
    STRINGS4.IMD
    (many more...)
```

## About

The Fairlight CMI (Computer Musical Instrument) was a revolutionary digital synthesizer and sampler from the early 1980s, originally costing over $25,000. This emulator allows you to experience this historic instrument on modern Windows PCs.

## Links

- **MAME CMI GitHub**: https://github.com/davide-ciraolo/mame-cmi2x-fairlight
- **MAME Documentation**: https://docs.mamedev.org/
- **Disk Images**: Search for "Fairlight CMI IIx Disks Image"

## Known Limitations

Per original developers:
1. Curtis SSM2045 filter not emulated (affects sound)
2. Second MIDI keyboard not implemented
3. Analog sampling card not implemented

## License

- MAME: GPL-2.0+
- Setup scripts: MIT

---

**For Linux version, see parent directory**
