# Build Fixes for Fairlight CMI Emulator

## Issues Encountered and Solutions

### Issue 1: Missing SDL2_ttf Development Library

**Error:**
```
fatal error: SDL2/SDL_ttf.h: No such file or directory
```

**Solution:**
```bash
sudo apt-get install -y libsdl2-ttf-dev libfontconfig-dev
```

### Issue 2: Missing `<cstdint>` Include (GCC 13.3 Compatibility)

**Error:**
```
error: 'std::uint64_t' has not been declared
error: 'uint64_t' in namespace 'std' does not name a type
error: 'std::int32_t' has not been declared
```

**Root Cause:**
Newer GCC versions (13.x+) require explicit inclusion of `<cstdint>` for `std::uint64_t`, `std::int32_t`, and related types. Older compilers implicitly included this header.

**Solution:**
Add `#include <cstdint>` to files that use these types:

#### File 1: src/osd/modules/monitor/monitor_module.h
```cpp
#ifndef MAME_OSD_MODULES_MONITOR_MONITORMODULE_H
#define MAME_OSD_MODULES_MONITOR_MONITORMODULE_H

#include <cstdint>  // <-- ADD THIS LINE
#include <vector>

#include "modules/osdmodule.h"
#include "modules/osdhelper.h"
```

#### File 2: src/frontend/mame/ui/slider.h
```cpp
#ifndef MAME_FRONTEND_MAME_UI_SLIDER_H
#define MAME_FRONTEND_MAME_UI_SLIDER_H

#pragma once

#include <cstdint>    // <-- ADD THIS LINE
#include <functional>
#include <string>
```

Both fixes have been applied to your source code.

## Complete Dependency List

For Ubuntu/Debian systems:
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

## Compilation Command

After applying fixes:
```bash
cd /home/acampton/fairlightCMI/mame-cmi2x-fairlight

# Clean previous build (if needed)
make clean SUBTARGET=cmi

# Compile with optimizations
make SUBTARGET=cmi SOURCES=src/mame/fairlight/cmi.cpp -j$(nproc) NOWERROR=1 ARCHOPTS="-march=native"
```

## Updated Setup Script

The `fairlight-setup.sh` script has been updated to check for SDL2_ttf and fontconfig libraries before compilation.

## Notes

- The `fatal: No annotated tags can describe...` warning from git is harmless and can be ignored
- The NOWERROR=1 flag allows compilation to continue despite warnings
- Using `-j$(nproc)` parallelizes compilation across all CPU cores
- The ARCHOPTS="-march=native" flag optimizes for your specific CPU

## Verification

After successful compilation, verify the executable:
```bash
ls -lh cmi
./cmi --help
./cmi --listmidi
```

The executable should be approximately 100-200MB in size.
