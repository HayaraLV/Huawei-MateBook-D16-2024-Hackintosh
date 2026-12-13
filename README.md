<div align="center">

# 🍏 Huawei MateBook D 16 2024 — OpenCore EFI

**Clean, lightweight, daily-driver macOS Tahoe configuration for Huawei MateBook D 16 2024 (`MCLG-XX`)**

<p>
  <img src="https://shields.io" alt="OpenCore 1.0.8">
  <img src="https://shields.io" alt="macOS Tahoe 26.7.1">
  <img src="https://shields.io" alt="Metal 3">
  <img src="https://shields.io" alt="Release v2.1.0">
</p>

<p>
  <a href="#-whats-new-in-v210">What's New</a> •
  <a href="#-hardware--performance">Specs</a> •
  <a href="#-status-overview">What Works</a> •
  <a href="#-installation--post-install">Installation</a> •
  <a href="#-faq--troubleshooting">FAQ</a>
</p>

<img src="screenshot.png" alt="macOS Tahoe 26.7.1 on Huawei MateBook D 16 2024" width="88%">

</div>

---

> [!IMPORTANT]
> Before booting, you **must** generate your own unique SMBIOS values (`MLB`, `ROM`, `SystemSerialNumber`, `SystemUUID`) for **`MacBookPro16,2`** using [GenSMBIOS](https://github.com/corpnewt/gensmbios) and enter them into `EFI/OC/config.plist` (`PlatformInfo -> Generic`).

---

## 🚀 What's New in v2.1.0

* **~1.5x Smaller EFI Footprint (`1.1 MB` Custom Bluetooth Kext):** Built `IntelBluetoothFirmware.kext` directly from source containing **only `ibt-19-*` firmware** for the Intel AX211 CNVi module (`0x8087:0x0026`), cutting **~10 MB** of unused firmware blobs.
* **Faster Hardware Matching (`Info.plist` Cleanup):** Stripped hundreds of unused device and codec profiles from `AirportItlwm.kext` (locked strictly to `0x51F18086`), `AppleALC.kext` (Conexant / `Layout 15` only), and `IntelBluetoothFirmware.kext`.
* **Cleaner `config.plist` & Bundles:** Removed the unused `VoodooPS2Trackpad.kext` plugin, enabled `DisableRtcChecksum`, and wiped all leftover comments from donor builds.
* **Fast Cold Boot (~30–33s) & Native Battery:** Zero `HWEC` / `IOSMBusController` boot stalls, full battery telemetry (`56 Wh`), and automatic **Low Power Mode** on battery (~5–6 hours real-world mixed use).

---

## 💻 Hardware & Performance

<table>
  <thead>
    <tr>
      <th align="left">Component</th>
      <th align="left">Model / Specification</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><b>Laptop Model</b></td>
      <td>Huawei MateBook D 16 2024 (<code>MCLG-XX</code>)</td>
    </tr>
    <tr>
      <td><b>Operating System</b></td>
      <td>macOS Tahoe 26.7.1</td>
    </tr>
    <tr>
      <td><b>Bootloader</b></td>
      <td>OpenCore 1.0.8 (<code>RELEASE</code>)</td>
    </tr>
    <tr>
      <td><b>Cold Boot Time</b></td>
      <td><b>~30–33 seconds</b> (power button to desktop)</td>
    </tr>
    <tr>
      <td><b>Battery Life</b></td>
      <td><b>~5–6 hours</b> (real-world mixed workload: IDE, browser, VPN, Telegram, music)</td>
    </tr>
    <tr>
      <td><b>Processor (CPU)</b></td>
      <td>Intel Core i5-13420H (13th Gen Raptor Lake-H)</td>
    </tr>
    <tr>
      <td><b>Graphics (iGPU)</b></td>
      <td>Intel UHD Graphics (48EU) — <b>Full Metal 3 / QE/CI</b></td>
    </tr>
    <tr>
      <td><b>Memory & Storage</b></td>
      <td>16 GB LPDDR4X + 512 GB NVMe SSD</td>
    </tr>
    <tr>
      <td><b>Wireless (Wi-Fi / BT)</b></td>
      <td>Intel Wi-Fi 6E AX211 (<code>0x51F18086</code> / BT <code>0x8087:0x0026</code>)</td>
    </tr>
    <tr>
      <td><b>Audio & Touchpad</b></td>
      <td>Conexant Audio + Intel SST • I2C HID Touchpad (<code>BLTP7840</code>)</td>
    </tr>
    <tr>
      <td><b>SMBIOS</b></td>
      <td><code>MacBookPro16,2</code></td>
    </tr>
  </tbody>
</table>

---

## 📊 Status Overview

### ✅ Working Out of the Box
* **Graphics & Metal 3 Acceleration:** Full hardware acceleration (**Metal / QE/CI**) on Intel UHD Graphics 48EU via `WhateverXe.kext`, native UI transparency, smooth animations, and brightness control (`SSDT-PNLF.aml`, `BrightnessKeys.kext`).
* **CPU Power Management:** Native multi-core scaling, Turbo Boost, and thermal management (`SSDT-PLUG-ALT.aml`, `ProvideCurrentCpuInfo`).
* **Battery & AC Telemetry:** Accurate battery percentage, cycle count, capacity reporting, AC charger detection, and automatic **Low Power Mode** (`SSDT-BATT.aml`, `SMCBatteryManager.kext`).
* **Audio Output:** Built-in stereo speakers work cleanly (`AppleALC.kext` with `alcid=15` + `SimpleHDA.kext`).
* **Input & Huawei Hotkeys:** Internal PS/2 keyboard, full multi-touch gestures (`VoodooI2C` + `VoodooI2CHID`, `SSDT-TPDX.aml`), and Huawei multimedia Fn hotkeys (`SSDT-HWFN.aml`).
* **Wi-Fi, Bluetooth & Webcam:** Fast Intel AX211 wireless connectivity (`AirportItlwm.kext`, custom slim `IntelBluetoothFirmware.kext`, `IntelBTPatcher.kext`, `BlueToolFixup.kext`) and built-in webcam (`USBMap.kext`, port `HS05`).
* **USB Ports:** All external USB-A and USB-C ports mapped and functional (`USBMap.kext`, `SSDT-USBX.aml`).

### ❌ Known Limitations & Workarounds
* **Sleep & Wake (`S0ix` Modern Standby):** Deep sleep (`S0ix`) is unsupported on Intel 13th Gen mobile iGPUs in macOS; leaving the laptop idle into sleep may result in a black screen requiring a hard reboot. *(Workaround: Apply the `pmset` commands below so only the display turns off on idle).*
* **Built-in Microphone:** Connected via Intel Smart Sound Technology (`Intel SST`), which lacks macOS driver support. *(Workaround: Use a Bluetooth headset or external USB microphone).*
* **AirDrop, Handoff & Universal Clipboard:** Limitation of Intel Wi-Fi drivers (`AirportItlwm`) due to the lack of Apple's proprietary AWDL protocol.
* **External HDMI Output:** Not supported in the current iGPU framebuffer configuration. *(Workaround: Virtual display / Sidecar via iPad).*
* **Fingerprint Sensor:** Integrated power-button fingerprint reader is unsupported in macOS.

---

## 🛠️ Installation & Post-Install

### 1. Prepare the EFI Folder
1. Download the [**v2.1.0** release archive](https://github.com) and extract the `EFI` folder.
2. Open `EFI/OC/config.plist` and generate unique serials for **`MacBookPro16,2`** using [GenSMBIOS](https://github.com/corpnewt/gensmbios):
   * `MLB`
   * `ROM`
   * `SystemSerialNumber`
   * `SystemUUID`
3. Copy the `EFI` folder to the EFI partition of your drive or USB installer.
4. On first boot, select **Reset NVRAM** in the OpenCore picker (press `Esc` during startup if the picker is hidden).

### 2. Enable Metal Hardware Acceleration
After booting into macOS with this EFI, install the userspace graphics driver package:
1. Download the latest `.pkg` installer from [WhateverXe-Graphics Releases](https://github.com/b00t0x/WhateverXe-Graphics/releases).
2. Run the installer in macOS (SIP is already configured appropriately via `csr-active-config` in `config.plist`).
3. Reboot your laptop — full **Metal** acceleration and UI translucency will be active.

### 3. Recommended Power Management (`pmset`) Tweaks
Run these commands in **Terminal** (or run `Scripts/post_install.command`) to prevent black-screen hangs during idle sleep and enable automatic Low Power Mode on battery:
```bash
sudo pmset -a standby 0 autopoweroff 0 powernap 0 tcpkeepalive 0 proximitywake 0
sudo pmset -b lowpowermode 1
```

---

## ❓ FAQ & Troubleshooting

<details>
<summary><b>How do I hide the OpenCore boot menu (Picker) for a seamless boot?</b></summary>
<br>
Open <code>EFI/OC/config.plist</code>, go to <code>Misc -> Boot</code>, and set <b>ShowPicker</b> to <code>false</code> (keep <b>PollAppleHotKeys</b> set to <code>true</code>). You can still access macOS Recovery or Reset NVRAM anytime by pressing <b>Esc</b> right when the Huawei logo appears.
</details>

<details>
<summary><b>Animations in Safari feel slightly choppy on heavy pages. How to fix?</b></summary>
<br>
This is a known WebKit quirk with <code>WhateverXe</code>. Open <b>Safari -> Settings -> Advanced -> Show features for web developers</b>, go to <b>Feature Flags</b>, disable <b>GPU Process: DOM Rendering</b> and <b>GPU Process: Canvas Rendering</b>, then restart Safari.
</details>

<details>
<summary><b>Why is the built-in microphone not detected?</b></summary>
<br>
Huawei routes the internal microphone array through Intel Smart Sound Technology (<code>Intel SST</code>), which has no driver in macOS. Use any USB-C/USB-A microphone, external DAC/headset, or Bluetooth headset (AirPods / FreeBuds work seamlessly).
</details>

---

## 🙏 Credits & Acknowledgements

* [Acidanthera](https://github.com/Acidanthera) — OpenCore, Lilu, VirtualSMC, AppleALC, VoodooPS2, and NVMeFix
* [b00t0x](https://github.com/b00t0x) — `WhateverXe` & `WhateverXe-Graphics` enabling Intel Xe Metal acceleration
* [VoodooI2C](https://github.com/VoodooI2C) — I2C HID touchpad support
* [OpenIntelWireless](https://github.com/OpenIntelWireless) — `AirportItlwm`, `IntelBluetoothFirmware`, and `IntelBTPatcher`

<div align="center">
  <sub>If this repository helped you get macOS running on your MateBook D 16 2024, consider leaving a ⭐!</sub>
</div>
