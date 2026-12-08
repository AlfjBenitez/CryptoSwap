$ErrorActionPreference = "Continue"

$dir = Join-Path $env:LOCALAPPDATA "CryptoSwap"
$dll = Join-Path $dir "swap.dll"
$ns  = "root\subscription"

if (Test-Path $dll) {
    Write-Host "[*] asking payload to stop"
    Start-Process rundll32.exe -ArgumentList "`"$dll`",StopW" -Wait -WindowStyle Hidden
    Start-Sleep -Milliseconds 900
}

Write-Host "[*] killing leftover hosts"
Get-Process rundll32 -ErrorAction SilentlyContinue | ForEach-Object {
    try { if ($_.Modules.ModuleName -contains 'swap.dll') { Stop-Process -Id $_.Id -Force } }
    catch {}
}

Write-Host "[*] removing HKCU Run entry"
Remove-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" `
                    -Name "CryptoSwap" -ErrorAction SilentlyContinue

Write-Host "[*] removing WMI objects"
Get-WmiObject -Namespace $ns -Class __FilterToConsumerBinding -EA 0 |
    Where-Object { "$($_.Filter)" -like "*CryptoSwapFilter*" } | Remove-WmiObject
Get-WmiObject -Namespace $ns -Class CommandLineEventConsumer -EA 0 |
    Where-Object { $_.Name -eq "CryptoSwapConsumer" } | Remove-WmiObject
Get-WmiObject -Namespace $ns -Class __EventFilter -EA 0 |
    Where-Object { $_.Name -eq "CryptoSwapFilter" } | Remove-WmiObject

if ($args -notcontains "-KeepFiles") {
    Write-Host "[*] removing $dir"
    Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "[OK] uninstalled"