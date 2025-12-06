@echo off
REM Stop Fairlight CMI Emulator Script (Windows)
REM

echo ===============================================================
echo   Stopping Fairlight CMI Emulator...
echo ===============================================================
echo.

taskkill /F /IM cmi.exe

if %ERRORLEVEL% EQU 0 (
    echo.
    echo SUCCESS: Emulator stopped successfully
) else (
    echo.
    echo INFO: No emulator process found (already stopped^)
)

echo.
pause
