@echo off
REM Quick Launch Script for Fairlight CMI IIx Emulator (Windows)
REM

cd /d "%~dp0"

REM Default disks - MODIFY THESE PATHS FOR YOUR SYSTEM
set SYSTEM_DISK=C:\Users\Public\fairlight_disks\IIx System Rev 19\SYSV19.IMD
set PRESET_DISK=C:\Users\Public\fairlight_disks\IIx Library\STRINGS4.IMD

echo ===============================================================
echo   Fairlight CMI IIx Emulator - Windows Launch Script
echo ===============================================================
echo.
echo System Disk: %SYSTEM_DISK%
echo Preset Disk: %PRESET_DISK%
echo.
echo Controls:
echo   Click in window    - Mouse captures for light pen
echo   F1-F5              - Fairlight function keys
echo   Arrow keys         - Navigate menus
echo.
echo WARNING: TO EXIT - Open Task Manager and kill cmi.exe
echo   Ctrl+Shift+Esc    - Task Manager
echo   OR run: taskkill /F /IM cmi.exe
echo.
echo TIP: Keep Task Manager open to easily stop the emulator
echo.
pause

cmi.exe cmi2x ^
    -flop1 "%SYSTEM_DISK%" ^
    -flop2 "%PRESET_DISK%" ^
    -video opengl ^
    -sound dsound ^
    -window ^
    -nomaximize ^
    -ui_active ^
    -mouse ^
    -resolution 2400x1800
