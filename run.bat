@echo off
setlocal
set "DIR=%LOCALAPPDATA%\CryptoSwap"
if not exist "%DIR%\swap.dll" (
    echo [!] not installed. Run install.bat first.
    exit /b 1
)
echo [*] running in foreground - Ctrl+C to stop
rundll32.exe "%DIR%\swap.dll",StartW