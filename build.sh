#!/usr/bin/env bash
# Build swap.dll with the MSYS2 UCRT64 toolchain.
set -euo pipefail
cd "$(dirname "$0")"

command -v g++ >/dev/null 2>&1 || {
    echo "[!] g++ not found. Open the MSYS2 UCRT64 terminal, not PowerShell."
    exit 1
}

g++ -std=c++17 -O2 -Wall -shared \
    -static-libgcc -static-libstdc++ \
    -D_WIN32_WINNT=0x0601 \
    -o swap.dll dllmain.cpp \
    -lwinhttp -luser32 \
    -Wl,--kill-at

echo "[OK] swap.dll built"
objdump -p swap.dll | grep -i "startw" || true
objdump -p swap.dll | grep -i "stopw"  || true