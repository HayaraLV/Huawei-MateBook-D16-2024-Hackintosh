# Huawei MateBook D 16 2024 (MCLG-XX) — OpenCore EFI (v2.0.0)

Ready-to-use **OpenCore 1.0.8 (RELEASE)** configuration for **Huawei MateBook D 16 2024** (MCLG platform, Intel Core 13th Gen) running **macOS Tahoe 26.7.1**.

---

![macOS Tahoe 26.7.1 on Huawei MateBook D 16 2024](screenshot.png)

---

> [!IMPORTANT]
> Before booting, you **must** generate your own unique SMBIOS values (`MLB`, `ROM`, `SystemSerialNumber`, `SystemUUID`) for **`MacBookPro16,2`** using [GenSMBIOS](https://github.com/corpnewt/gensmbios) and enter them into `EFI/OC/config.plist` (`PlatformInfo -> Generic`).

---

## ✨ What's New in v2.0.0

* **Fast Cold Boot (~33 seconds):** Resolved a 90+ second boot delay caused by Embedded Controller (`HWEC`) mutex timeouts and `IOSMBusController` polling during early kernel initialization.
* **Native Battery & Charging (`SSDT-BATT.aml` + `ECEnabler.kext`):** Accurate battery percentage, cycle count, capacity reporting, AC adapter detection, and automatic **Low Power Mode** switching on battery power (~5–6 hours of real-world mixed workload).
* **Cleaned Configuration:** Removed leftover patches and comments from donor configs (Dell / ThinkPad X1 Carbon), enabled `DisableRtcChecksum`, and documented `pmset` power management tweaks to prevent black-screen freezes on idle.

---

## 💻 Hardware & Software Specifications

| Component | Model / Version |
| :--- | :--- |
| **Laptop** | Huawei MateBook D 16 2024 (MCLG-XX) |
| **macOS Version** | macOS Tahoe 26.7.1 |
| **Bootloader** | OpenCore 1.0.8 (RELEASE) |
| **Cold Boot Time** | **~33 seconds** (from power button to desktop) |
| **Battery Life** | **~5–6 hours** (real-world mixed workload: IDE/coding, browser, VPN, Telegram, music) |
| **Processor (CPU)** | Intel Core i5-13420H (Raptor Lake-H) |
| **Graphics (iGPU)** | Intel UHD Graphics (48EU) — **Metal 3 / QE/CI** |
| **Memory (RAM)** | 16 GB LPDDR4X |
| **Storage** | 512 GB NVMe SSD |
| **Wi-Fi & Bluetooth** | Intel Wi-Fi 6E AX211 (`0x51F18086`) |
| **Audio** | Conexant Audio + Intel SST |
| **Touchpad** | I2C HID (`BLTP7840`) |
| **SMBIOS** | `MacBookPro16,2` |

---

## ✅ What Works

* **Fast Cold Boot (~33s):** Clean kernel initialization without EC or SMBus timeout hangs.
* **Graphics & Full Metal Acceleration:** Full hardware acceleration (**Metal / QE/CI**) on Intel UHD Graphics 48EU via `WhateverXe.kext`, UI transparency, smooth animations, and native brightness control (`SSDT-PNLF.aml`, `BrightnessKeys.kext`).
* **CPU & Power Management:** Native multi-core scaling, Turbo Boost, and power management (`SSDT-PLUG-ALT.aml`, `ProvideCurrentCpuInfo`).
* **Battery & AC Charging (~5–6h Real-World Use):** Accurate battery percentage, cycle count, real-time AC power detection, and automatic **Low Power Mode** on battery (`SSDT-BATT.aml`, `ECEnabler.kext`, `SMCBatteryManager.kext`).
* **Audio Output:** Built-in stereo speakers work out of the box (`AppleALC.kext` with `alcid=15` + `SimpleHDA.kext`).
* **Webcam:** Built-in camera works in FaceTime, Photo Booth, and browsers (`USBMap.kext`, internal port `HS05`).
* **Keyboard, Hotkeys & Touchpad:** Internal PS/2 keyboard, full multi-touch gestures (`VoodooI2C` + `VoodooI2CHID`, `SSDT-TPDX.aml`), and Huawei multimedia Fn hotkeys (`SSDT-HWFN.aml`).
* **Wi-Fi & Bluetooth:** Stable Intel AX211 connectivity (`AirportItlwm.kext`, `IntelBluetoothFirmware.kext`, `IntelBTPatcher.kext`, `BlueToolFixup.kext`).
* **USB Ports:** All external USB-A and USB-C ports mapped and functional (`USBMap.kext`, `SSDT-USBX.aml`).

---

## ❌ Known Issues & Workarounds

* **Sleep & Wake (`S0ix` Modern Standby):** Deep sleep (`S0ix`) is unsupported on Intel 13th Gen mobile iGPUs in macOS; leaving the laptop idle into sleep may result in a black screen requiring a hard reboot. *(Workaround: Apply the `pmset` commands in the post-install section below so only the display turns off on idle).*
* **Built-in Microphone:** Connected via Intel Smart Sound Technology (Intel SST), which is not supported in macOS. *(Workaround: Use a Bluetooth headset or external USB microphone).*
* **AirDrop, Handoff & Universal Clipboard:** Limitation of Intel Wi-Fi drivers (`AirportItlwm`) due to the lack of Apple's proprietary AWDL protocol.
* **External HDMI Output:** Not supported in the current iGPU framebuffer configuration. *(Workaround: Virtual display / Sidecar via iPad).*
* **Fingerprint Sensor:** Integrated power-button fingerprint reader is not supported in macOS.

---

## 🚀 Installation & Post-Install Setup

### Step 1: Prepare the EFI Folder
1. Download the **v2.0.0** release archive and extract the `EFI` folder.
2. Open `EFI/OC/config.plist`.
3. Generate serial numbers for **`MacBookPro16,2`** via [GenSMBIOS](https://github.com/corpnewt/gensmbios) and fill in `PlatformInfo -> Generic`:
   * `MLB`
   * `ROM`
   * `SystemSerialNumber`
   * `SystemUUID`
4. Copy the `EFI` folder to the EFI partition of your drive or USB installer.
5. On first boot, select **Reset NVRAM** in the OpenCore picker (press `Esc` during startup if the picker is hidden).

### Step 2: Enable Metal Hardware Acceleration
After booting into macOS with this EFI, install the userspace graphics driver package:
1. Download the latest `.pkg` installer from [WhateverXe-Graphics Releases](https://github.com/b00t0x/WhateverXe-Graphics/releases).
2. Run the installer in macOS and follow the on-screen instructions (SIP is already configured appropriately via `csr-active-config` in `config.plist`).
3. Reboot your laptop — full **Metal** acceleration and UI translucency will be active.

### Step 3: Recommended Power Management (`pmset`) Tweaks
Run these two commands in **Terminal** to prevent black-screen hangs during idle sleep and enable automatic Low Power Mode when unplugged:
```bash
sudo pmset -a standby 0 autopoweroff 0 powernap 0 tcpkeepalive 0 proximitywake 0
sudo pmset -b lowpowermode 1
```

### Step 4: Seamless Boot — Hide OpenCore Picker (Optional)
For a cleaner boot straight from the Huawei logo to the Apple logo:
1. Open `EFI/OC/config.plist` and navigate to `Misc -> Boot`.
2. Set **`ShowPicker`** to `false` (keep **`PollAppleHotKeys`** set to `true`).
3. To access macOS Recovery or Reset NVRAM later, simply press **`Esc`** (or `Spacebar`) as soon as the Huawei logo appears on startup.

---

## 🙏 Credits

* [Acidanthera](https://github.com/Acidanthera) for OpenCore, Lilu, VirtualSMC, AppleALC, VoodooPS2, and NVMeFix.
* [b00t0x](https://github.com/b00t0x) for `WhateverXe` enabling Intel Xe graphics and Metal acceleration.
* [1Revenger1](https://github.com/1Revenger1) for `ECEnabler`.
* [VoodooI2C](https://github.com/VoodooI2C) for I2C touchpad support.
* [OpenIntelWireless](https://github.com/OpenIntelWireless) for Intel Wi-Fi and Bluetooth kexts.

## ❓ FAQ & Troubleshooting

* **Why is the built-in microphone not working?**
  Huawei uses Intel Smart Sound Technology (Intel SST) for the internal mic array, which has no driver support in macOS. Use any USB-C/USB-A microphone, external DAC/headset, or Bluetooth headset (AirPods / FreeBuds work great).
* **Animations in Safari feel slightly choppy on heavy pages.**
  This is a known WebKit quirk with `WhateverXe`. Open **Safari -> Settings -> Advanced -> Show features for web developers**, go to **Feature Flags**, and disable **`GPU Process: DOM Rendering`** and **`GPU Process: Canvas Rendering`**, then restart Safari.
* **Can I hide the OpenCore boot menu (Picker)?**
  Yes. Set `Misc -> Boot -> ShowPicker` to `false` in `config.plist` while keeping `PollAppleHotKeys` set to `true`. You can still access Recovery or Reset NVRAM anytime by pressing **`Esc`** right when the Huawei logo appears.

