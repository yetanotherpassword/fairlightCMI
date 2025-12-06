# Documentation Index

Complete list of all documentation files and what they're for.

## 🚀 Start Here (For Beginners)

| File | Purpose | Who It's For |
|------|---------|--------------|
| [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md) | **Start here!** Complete walkthrough from zero to running | Complete beginners |
| [README.md](README.md) | Quick overview and quick start | People who already have everything set up |

## 📥 Setup & Installation

### Linux

| File | Purpose |
|------|---------|
| [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md) | Step-by-step guide with download links |
| [SETUP_PROCEDURE.md](SETUP_PROCEDURE.md) | Detailed manual setup procedure |
| [BUILD_FIXES.md](BUILD_FIXES.md) | GCC 13.3 compilation fixes applied |
| [download-everything.sh](download-everything.sh) | Automatic download script (MAME, ROMs, disks) |
| [fairlight-setup.sh](fairlight-setup.sh) | Automated setup script |

### Windows

| File | Purpose |
|------|---------|
| [windows/README_WINDOWS.md](windows/README_WINDOWS.md) | Windows setup overview |
| [windows/SETUP_WINDOWS.txt](windows/SETUP_WINDOWS.txt) | Complete Windows setup guide |
| [windows/BUILD_WINDOWS_ON_LINUX.md](windows/BUILD_WINDOWS_ON_LINUX.md) | Cross-compile Windows .exe on Linux |
| [windows/build-windows-version.sh](windows/build-windows-version.sh) | MinGW cross-compilation script |

## 🎮 Usage Guides

| File | Purpose |
|------|---------|
| [START_HERE.txt](START_HERE.txt) | Quick start guide |
| [WORKING_SETUP.txt](WORKING_SETUP.txt) | Complete workflow |
| [CONTROLS.txt](CONTROLS.txt) | Complete keyboard reference |
| [MOUSE_CONTROL.txt](MOUSE_CONTROL.txt) | Mouse usage guide |
| [RUN_WINDOWED.txt](RUN_WINDOWED.txt) | Windowed mode instructions |
| [README_USAGE.md](README_USAGE.md) | Usage documentation |

## 🚪 Exit Instructions

| File | Purpose |
|------|---------|
| [HOW_TO_EXIT.txt](HOW_TO_EXIT.txt) | All exit methods (Linux) |
| [SIMPLE_EXIT.txt](SIMPLE_EXIT.txt) | Simple exit guide |
| [CREATE_EXIT_SHORTCUT.txt](CREATE_EXIT_SHORTCUT.txt) | Keyboard shortcut setup |
| [STUCK_FOCUS_FIXES.txt](STUCK_FOCUS_FIXES.txt) | Emergency exit procedures |
| [EMERGENCY_EXIT.txt](EMERGENCY_EXIT.txt) | Emergency procedures |
| [windows/EXIT_WINDOWS.txt](windows/EXIT_WINDOWS.txt) | Windows exit guide |

## 🔧 Scripts

### Linux Scripts

| File | Purpose |
|------|---------|
| [launch-fairlight.sh](launch-fairlight.sh) | **Main launch script** - Run this to start |
| [stop-fairlight.sh](stop-fairlight.sh) | **Exit script** - Run this to stop |
| [download-everything.sh](download-everything.sh) | Download MAME, ROMs, and disk images |
| [fairlight-setup.sh](fairlight-setup.sh) | Automated setup with dependency checking |

### Windows Scripts

| File | Purpose |
|------|---------|
| [windows/launch-fairlight.bat](windows/launch-fairlight.bat) | Windows launch script |
| [windows/stop-fairlight.bat](windows/stop-fairlight.bat) | Windows stop script |
| [windows/build-windows-version.sh](windows/build-windows-version.sh) | Cross-compile for Windows on Linux |
| [windows/test-wine-execution.sh](windows/test-wine-execution.sh) | Test Windows version with Wine |
| [windows/test-batch-syntax.sh](windows/test-batch-syntax.sh) | Validate batch file syntax |

## 🪟 Windows-Specific

| File | Purpose |
|------|---------|
| [windows/README_WINDOWS.md](windows/README_WINDOWS.md) | Complete Windows guide |
| [windows/SETUP_WINDOWS.txt](windows/SETUP_WINDOWS.txt) | Windows setup steps |
| [windows/EXIT_WINDOWS.txt](windows/EXIT_WINDOWS.txt) | How to exit on Windows |
| [windows/QUICK_START_WINDOWS.txt](windows/QUICK_START_WINDOWS.txt) | Windows quick start |
| [windows/BUILD_WINDOWS_ON_LINUX.md](windows/BUILD_WINDOWS_ON_LINUX.md) | Cross-compilation guide |
| [windows/WINE_vs_NATIVE.md](windows/WINE_vs_NATIVE.md) | Wine vs native Linux comparison |
| [windows/TEST_RESULTS.md](windows/TEST_RESULTS.md) | Batch file validation results |

## 📦 Additional Files

| File | Purpose |
|------|---------|
| [ANALYSIS_SUMMARY.md](ANALYSIS_SUMMARY.md) | Initial project analysis |
| [FINAL_INSTRUCTIONS.txt](FINAL_INSTRUCTIONS.txt) | Final setup instructions |
| [QUICK_START.txt](QUICK_START.txt) | Quick reference |
| [GITHUB_SETUP.txt](GITHUB_SETUP.txt) | GitHub repository setup |

## 📍 Quick Navigation

### "I'm a complete beginner"
→ [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md)

### "I'm on Windows"
→ [windows/README_WINDOWS.md](windows/README_WINDOWS.md)

### "I just want to launch it"
→ Run `./launch-fairlight.sh` (Linux) or `launch-fairlight.bat` (Windows)

### "How do I exit?"
→ [HOW_TO_EXIT.txt](HOW_TO_EXIT.txt) (Linux) or [windows/EXIT_WINDOWS.txt](windows/EXIT_WINDOWS.txt) (Windows)

### "Compilation failed"
→ [BUILD_FIXES.md](BUILD_FIXES.md)

### "I'm stuck in the window"
→ [STUCK_FOCUS_FIXES.txt](STUCK_FOCUS_FIXES.txt)

### "I want to build Windows .exe on Linux"
→ [windows/BUILD_WINDOWS_ON_LINUX.md](windows/BUILD_WINDOWS_ON_LINUX.md)

## 📊 Documentation Stats

- **Total files**: 38 documentation files
- **Linux scripts**: 4 executable scripts
- **Windows scripts**: 5 batch/shell scripts
- **Guides**: 15+ comprehensive guides
- **Platforms**: Linux (native) + Windows (cross-compile or pre-built)

## 🎯 Common Questions

**Q: Where do I start?**
A: [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md)

**Q: Where do I get MAME/ROMs/disks?**
A: Run `./download-everything.sh` or see [COMPLETE_BEGINNER_GUIDE.md](COMPLETE_BEGINNER_GUIDE.md)

**Q: How do I exit the emulator?**
A: Run `./stop-fairlight.sh` or see [HOW_TO_EXIT.txt](HOW_TO_EXIT.txt)

**Q: Can I use this on Windows?**
A: Yes! See [windows/README_WINDOWS.md](windows/README_WINDOWS.md)

**Q: Can I build the Windows version on Linux?**
A: Yes! See [windows/BUILD_WINDOWS_ON_LINUX.md](windows/BUILD_WINDOWS_ON_LINUX.md)

**Q: Compilation errors?**
A: See [BUILD_FIXES.md](BUILD_FIXES.md)

**Q: I'm stuck in the window and can't get out!**
A: See [STUCK_FOCUS_FIXES.txt](STUCK_FOCUS_FIXES.txt) for emergency procedures

---

**Last Updated**: 2024-12-06
