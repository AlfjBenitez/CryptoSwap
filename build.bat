@echo off
setlocal
cd /d "%~dp0"

where g++ >nul 2>&1
if errorlevel 1 (
    echo [!] g++ not on PATH. Use the MSYS2 UCRT64 shell, or build.sh.
    pause
    exit /b 1
)

g++ -std=c++17 -O2 -Wall -shared -static-libgcc -static-libstdc++ ^
    -D_WIN32_WINNT=0x0601 ^
    -o swap.dll dllmain.cpp ^
    -lwinhttp -luser32 ^
    -Wl,--kill-at

if errorlevel 1 (
    echo [!] build failed
    pause
    exit /b 1
)

echo [OK] swap.dll built
objdump -p swap.dll | findstr /i "startw stopw"
pause