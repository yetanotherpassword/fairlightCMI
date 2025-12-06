# Wine vs Native Linux - Comparison

## Should You Run Windows Version Under Wine?

**Short Answer: No - Use the native Linux version**

## Why Use Native Linux Version?

| Aspect | Native Linux | Wine (Windows .exe) |
|--------|--------------|---------------------|
| **Performance** | ✅ Full native speed | ⚠️ Overhead from Wine layer |
| **Audio** | ✅ SDL audio (native) | ❌ DirectSound (Wine compatibility layer) |
| **Stability** | ✅ Direct Linux calls | ⚠️ Windows→Linux translation |
| **Setup** | ✅ Already compiled and working | ⚠️ Requires Windows MAME build |
| **Exit** | ✅ `./stop-fairlight.sh` | ⚠️ May need `wineserver -k` |
| **Debugging** | ✅ Native Linux tools | ⚠️ Windows error messages |

## When Wine Might Be Useful

Wine is only useful if:
1. **You only have a Windows .exe** - No Linux build available
2. **Testing Windows version** - Verify batch files work
3. **Windows-specific features** - Something only in Windows build

## Current Situation

✅ **You already have a working native Linux build!**
- Compiled from source
- Optimized for your CPU (`-march=native`)
- Uses native SDL audio
- Runs at full performance

## If You Still Want to Try Wine

### Requirements:
1. Windows MAME CMI executable (`cmi.exe`)
2. Wine installed (`wine64`)
3. ROM files in `roms/` subdirectory

### Known Issues with Wine:
- **DirectSound**: May not work properly, causing audio issues
- **Window focus**: Wine's window management can be quirky
- **Performance**: Additional overhead from translation layer
- **Exit**: May need `wineserver -k` to fully kill processes

### How to Test:
```bash
cd windows/
./test-wine-execution.sh
```

This will:
1. Check for Wine and cmi.exe
2. Warn you about issues
3. Ask for confirmation
4. Attempt to run the Windows batch file

## Recommendation

**Use the native Linux version:**
```bash
cd /home/acampton/fairlightCMI
./launch-fairlight.sh
```

**Exit with:**
```bash
./stop-fairlight.sh
```

The native Linux version is:
- ✅ Faster
- ✅ More stable
- ✅ Better audio
- ✅ Already working
- ✅ Fully tested

## Wine Command Reference

If you absolutely must use Wine:

**Run batch file:**
```bash
wine cmd /c launch-fairlight.bat
```

**Stop emulator:**
```bash
wine taskkill /F /IM cmi.exe
# Or kill all Wine processes:
wineserver -k
```

**Check what's running:**
```bash
wine tasklist
```

## Conclusion

The Windows version is meant for **actual Windows users**. Since you're on Linux (Ubuntu 24.04) with a working native build, stick with the native Linux version for the best experience.

Wine is excellent for running Windows applications when no Linux alternative exists, but in this case, you have a superior native option.
