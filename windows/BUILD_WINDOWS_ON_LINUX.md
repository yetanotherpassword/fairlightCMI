# Building Windows Executable on Linux

## Overview

You can build the Windows version (`cmi.exe`) on Linux using **MinGW** (Minimalist GNU for Windows), a cross-compiler that produces Windows executables from Linux.

## Quick Start

```bash
cd windows/
./build-windows-version.sh
```

This script will:
1. Install MinGW if needed
2. Cross-compile MAME CMI for Windows
3. Copy `cmi.exe` to `windows/` directory

## What is MinGW?

**MinGW-w64** is a cross-compiler toolchain that allows you to:
- Build Windows executables (`.exe`) on Linux
- Target Windows from Linux without needing Windows
- Produce fully native Windows binaries

## Manual Build Process

If you want to build manually:

### 1. Install MinGW

```bash
sudo apt-get update
sudo apt-get install -y mingw-w64 mingw-w64-tools mingw-w64-x86-64-dev
```

### 2. Verify Installation

```bash
x86_64-w64-mingw32-g++ --version
```

Should show MinGW compiler version.

### 3. Build Windows Executable

```bash
cd mame-cmi2x-fairlight/

make SUBTARGET=cmi \
    SOURCES=src/mame/fairlight/cmi.cpp \
    -j$(nproc) \
    CROSS_BUILD=1 \
    TARGETOS=windows \
    NOWERROR=1 \
    OVERRIDE_CC=x86_64-w64-mingw32-gcc \
    OVERRIDE_CXX=x86_64-w64-mingw32-g++ \
    OVERRIDE_AR=x86_64-w64-mingw32-ar
```

### 4. Copy to Windows Directory

```bash
cp cmi.exe ../windows/
```

## Build Parameters Explained

| Parameter | Purpose |
|-----------|---------|
| `SUBTARGET=cmi` | Build only CMI emulator |
| `SOURCES=src/mame/fairlight/cmi.cpp` | Build only Fairlight CMI driver |
| `-j$(nproc)` | Use all CPU cores |
| `CROSS_BUILD=1` | Enable cross-compilation mode |
| `TARGETOS=windows` | Target Windows OS |
| `NOWERROR=1` | Don't treat warnings as errors |
| `OVERRIDE_CC=x86_64-w64-mingw32-gcc` | Use MinGW C compiler |
| `OVERRIDE_CXX=x86_64-w64-mingw32-g++` | Use MinGW C++ compiler |
| `OVERRIDE_AR=x86_64-w64-mingw32-ar` | Use MinGW archiver |

## Expected Results

After successful build:

```bash
$ file cmi.exe
cmi.exe: PE32+ executable (console) x86-64, for MS Windows
```

This is a native Windows 64-bit executable.

## Testing the Windows Build

### Option 1: Test with Wine (Linux)

```bash
cd windows/
wine cmi.exe --help
```

Should show MAME help output.

### Option 2: Test on Windows

Copy the entire `windows/` directory to a Windows machine and run:
```cmd
launch-fairlight.bat
```

## Build Time

- **First build**: 10-20 minutes (depends on CPU cores)
- **Subsequent builds**: 2-5 minutes (if only minor changes)

## Advantages of Cross-Compiling

✅ **Build Windows version without Windows**
✅ **Use Linux build tools you're familiar with**
✅ **Faster than building in Windows**
✅ **Can test immediately with Wine**
✅ **Produces identical executable to Windows build**

## Known Issues

### Missing Dependencies

If you get SDL-related errors during build:

```bash
sudo apt-get install -y \
    libz-mingw-w64-dev \
    mingw-w64-tools
```

### Build Fails with "cannot find -lSDL2"

MinGW needs Windows libraries. You may need to:

1. Download SDL2 development libraries for MinGW
2. Extract to MinGW include/lib directories
3. Or use MAME's built-in SDL2

The MAME build system usually handles this automatically.

## Comparing Builds

| Aspect | Linux Native | Windows (MinGW) |
|--------|-------------|-----------------|
| **Executable** | `cmi` (ELF) | `cmi.exe` (PE32+) |
| **Size** | ~30-40 MB | ~35-45 MB |
| **Platform** | Linux only | Windows only |
| **Audio** | SDL | DirectSound/SDL |
| **Testing** | Direct run | Wine or Windows |

## After Building

Once you have `cmi.exe`:

1. **Keep in windows/ directory** for distribution
2. **Test with Wine**: `cd windows && wine cmd /c launch-fairlight.bat`
3. **Copy to Windows** for real testing
4. **Commit to git** if working properly

## Distribution

Your repository now contains:
- **Linux version**: Pre-compiled or build script
- **Windows version**: Cross-compiled `cmi.exe`

Windows users can:
1. Clone repository
2. Use pre-built `windows/cmi.exe`
3. Add ROM files and disk images
4. Run `launch-fairlight.bat`

No need for them to compile anything!

## Troubleshooting

### "x86_64-w64-mingw32-g++ not found"

Install MinGW:
```bash
sudo apt-get install mingw-w64
```

### "PE32+ executable cannot execute binary file"

You're trying to run Windows `.exe` on Linux directly.
Use Wine:
```bash
wine cmi.exe
```

### Build very slow

Use more cores:
```bash
make -j$(nproc)  # Uses all available cores
```

## Conclusion

Cross-compiling with MinGW lets you build Windows executables on Linux, making it easy to support Windows users without needing a Windows build environment.

After building, you'll have a native Windows executable that runs identically to a build produced on Windows.
