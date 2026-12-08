@echo off
setlocal
set "DIR=%LOCALAPPDATA%\CryptoSwap"

echo.
echo ===== CryptoSwap STATUS =====
echo.
if exist "%DIR%\swap.dll" (echo  [OK] installed: %DIR%\swap.dll) else (echo  [--] NOT installed)

echo.
echo  hosts running the payload:
powershell -NoProfile -Command "Get-Process rundll32 -EA 0 | %% { try { if ($_.Modules.ModuleName -contains 'swap.dll') { '   PID {0}  session {1}' -f $_.Id,$_.SessionId } } catch {} }"

echo.
echo  HKCU Run entry:
powershell -NoProfile -Command "$v=(Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -EA 0).CryptoSwap; if ($v) {'   '+$v} else {'   (none)'}"

echo.
echo  WMI binding:
powershell -NoProfile -Command "if (Get-WmiObject -Namespace root\subscription -Class __FilterToConsumerBinding -EA 0 | ? { $_.Filter -like '*CryptoSwapFilter*' }) {'   registered'} else {'   (none)'}"

echo.
echo  address book:
powershell -NoProfile -Command "$p=Join-Path $env:LOCALAPPDATA 'CryptoSwap\c2_addresses'; if (Test-Path $p) { Get-Content $p | ? { $_ -and -not $_.StartsWith('#') } | %% { '   '+$_ } } else {'   (missing)'}"

echo.
echo  last 12 log lines:
powershell -NoProfile -Command "$p=Join-Path $env:LOCALAPPDATA 'CryptoSwap\cryptoswap.log'; if (Test-Path $p) { Get-Content $p -Tail 12 | %% { '   '+$_ } } else {'   (no log yet)'}"

echo.
pause