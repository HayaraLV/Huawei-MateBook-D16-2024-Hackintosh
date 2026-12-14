# Changelog

All notable changes to the **Huawei MateBook D 16 2024 (MCLG-XX) OpenCore EFI** project will be documented in this file.

---
## [v2.1.2] - 2026-12-14

## What's Fixed in This Release

### Bluetooth Firmware & System Stability (Intel AX211 CNVi)

* **Restored full `IntelBluetoothFirmware.kext` (v2.5.0):** Fixed a regression introduced in v2.1.0 where stripping firmware blobs down to `ibt-19-*` prevented the Intel AX211 (`0x8087:0x0026`) controller from loading its firmware (`Address: NULL`, `Firmware Version: v0 c0`).
* **Eliminated `bluetoothd` crash loop & high idle CPU usage:** With the proper firmware loaded, `bluetoothd` no longer crashes repeatedly (`EXC_GUARD`) in macOS Tahoe, stopping `ReportCrash` from consuming ~40% CPU in the background, fixing shutdown stalls, and improving idle battery efficiency.
* **Added NVRAM Bluetooth fallback keys:** Configured `bluetoothExternalDongleFailed` (`00`) and `bluetoothInternalControllerInfo` in `config.plist` (`NVRAM -> Add / Delete`) for clean controller initialization with `BlueToolFixup`.


---
## [v2.1.0] — 2026-12-13

### Optimized
* **Custom Slim `IntelBluetoothFirmware.kext` (`1.1 MB` vs `11.1 MB`):** Built from source containing only `ibt-19-*` firmware binaries for the Intel AX211 CNVi Bluetooth controller (`0x8087:0x0026`), reducing total EFI size by **~10 MB**.
* **Trimmed Kext `Info.plist` Matching:** Stripped hundreds of unused device and codec profiles from:
  * `AirportItlwm.kext` — locked strictly to Intel AX211 (`0x51F18086`)
  * `AppleALC.kext` — Conexant codecs / `Layout 15` only
  * `IntelBluetoothFirmware.kext` — `0x0026` controller only
* **Cleaner `config.plist` & Bundles:**
  * Removed the unused `VoodooPS2Trackpad.kext` plugin from `VoodooPS2Controller.kext`
  * Enabled `DisableRtcChecksum` under `Kernel -> Quirks`
  * Wiped all leftover comments from donor configurations

---

## [v2.0.0] — 2026-12-13

### Added
* **Native Battery & AC Telemetry (`SSDT-BATT.aml`):** Added deferred EC polling guard (`ECGD`) with factory battery parameters (`56 Wh / 7600 mV`, `HB4692Z9ECW-22T`) for `SMCBatteryManager.kext`.
* **Automatic Low Power Mode:** Full support for automatic power-profile switching when unplugging the USB-C charger (`pmset -b lowpowermode 1`).
* **Post-Install Optimization:** Documented `pmset` power management tweaks to prevent idle black-screen freezes on Intel 13th Gen `S0ix` platforms.

### Fixed
* **Fast Cold Boot (~30–33 seconds):** Eliminated a 90+ second startup stall caused by `IOSMBusController` (`_SB.PC00.SBUS`) polling and early `HWEC` mutex timeouts during kernel initialization.
* **Configuration Cleanup:** Removed disabled patches and leftovers from donor builds (Dell / ThinkPad X1 Carbon).

---

## [v1.0.0] — Initial Release

### Added
* Initial **OpenCore 1.0.8** bootable configuration for **Huawei MateBook D 16 2024** (`i5-13420H`).
* **Metal 2 / QE/CI** hardware acceleration via `WhateverXe` + `WhateverXe-Graphics`.
* Working I2C touchpad (`BLTP7840`), Huawei Fn hotkeys, Intel AX211 Wi-Fi/Bluetooth, webcam, and stereo speakers.
