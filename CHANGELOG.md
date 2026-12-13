# Changelog

All notable changes to the **Huawei MateBook D 16 2024 (MCLG-XX) OpenCore EFI** project will be documented in this file.

## [v2.0.0] — 2026-12-13

### Added
* **Native Battery & AC Telemetry (`SSDT-BATT.aml`):** Added deferred EC polling guard (`ECGD`) with factory battery parameters (`56 Wh / 7600 mV`, `HB4692Z9ECW-22T`) for `ECEnabler.kext` + `SMCBatteryManager.kext`.
* **Automatic Low Power Mode:** Full support for automatic power-profile switching when unplugging the USB-C charger (`pmset -b lowpowermode 1`).
* **Post-Install Optimization:** Added `pmset` power management guidelines to prevent idle black-screen freezes on Intel 13th Gen `S0ix` platforms.

### Fixed
* **Cold Boot Time (~33 seconds):** Eliminated a ~95-second boot stall caused by `IOSMBusController` (`_SB.PC00.SBUS`) polling and early `HWEC` mutex timeouts during kernel startup.
* **Configuration Cleanup:** Removed leftover disabled patches and comments from donor builds (Dell / ThinkPad X1 Carbon) and enabled `DisableRtcChecksum`.

## [v1.0.0] — Initial Release
* Initial OpenCore 1.0.8 bootable configuration for Huawei MateBook D 16 2024 (i5-13420H).
* Metal 3 hardware acceleration via `WhateverXe` + `WhateverXe-Graphics`.
* Working I2C touchpad (`BLTP7840`), Huawei Fn hotkeys, Intel AX211 Wi-Fi/Bluetooth, webcam, and stereo speakers.
