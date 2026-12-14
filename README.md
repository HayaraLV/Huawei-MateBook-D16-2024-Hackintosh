<div align="center">

# Huawei MateBook D 16 2024 — Hackintosh

**macOS Tahoe on hardware it was never meant to run on.**

A carefully crafted, everyday-usable OpenCore configuration for the **Huawei MateBook D 16 2024 (MCLG-XX)** with full **Metal 2** acceleration on Intel UHD Graphics (48 EU).

<br>

[![OpenCore](https://img.shields.io/badge/OpenCore-1.0.8-blue?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/acidanthera/OpenCorePkg)
[![macOS](https://img.shields.io/badge/macOS-Tahoe-black?style=for-the-badge&logo=apple&logoColor=white)](https://www.apple.com/macos)
[![Platform](https://img.shields.io/badge/Platform-MCLG--XX-orange?style=for-the-badge)](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Stable-success?style=for-the-badge)](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh)

<br>

<!-- PLACEHOLDER: Main desktop screenshot -->
<img src="screenshots/desktop.png" alt="macOS Tahoe Desktop" width="720">

*macOS Tahoe running on Huawei MateBook D 16 2024*

</div>

---

## ✨ Project Highlights

| Achievement              | Result                  |
|--------------------------|-------------------------|
| Cold boot time           | ~30–33 seconds          |
| Battery life             | ~5–6 hours              |
| Graphics acceleration    | Metal 2                 |
| Internal display         | 1920 × 1200             |
| Graphics                 | Intel UHD · 48 EU       |
| OpenCore                 | 1.0.8 RELEASE           |

This is not just another EFI that boots. It is a fully optimized configuration developed and tested for daily use.

---

## 💻 Hardware

| Component            | Specification                  |
|----------------------|--------------------------------|
| Laptop               | Huawei MateBook D 16 2024      |
| Platform             | MCLG-XX                        |
| CPU                  | Intel Core i5-13420H           |
| CPU architecture     | 4 P-cores + 4 E-cores          |
| iGPU                 | Intel UHD Graphics             |
| Execution Units      | 48 EU                          |
| RAM                  | 16 GB LPDDR4X                  |
| SSD                  | WD PC SN740 512 GB             |
| Display              | 1920 × 1200                    |
| Wireless             | Intel CNVi (AX211)             |
| Audio                | Conexant                       |
| Touchpad             | I2C HID                        |

<div align="center">
<!-- PLACEHOLDER: Hardware / About This Mac screenshot -->
<img src="screenshots/about-this-mac.png" alt="About This Mac" width="380">
&nbsp;&nbsp;
<img src="screenshots/system-info.png" alt="System Information" width="380">
</div>

---

## 🧩 Compatibility

### Working

| Component                        | Status     |
|----------------------------------|------------|
| Intel UHD Graphics acceleration  | 🟢 Working |
| Metal 2 / QE/CI                  | 🟢 Working |
| Internal display                 | 🟢 Working |
| Brightness control               | 🟢 Working |
| CPU power management             | 🟢 Working |
| Battery monitoring               | 🟢 Working |
| Keyboard and Fn keys             | 🟢 Working |
| Multitouch trackpad              | 🟢 Working |
| Wi-Fi                            | 🟢 Working |
| Bluetooth                        | 🟢 Working |
| Audio output                     | 🟢 Working |
| Webcam                           | 🟢 Working |
| USB ports                        | 🟢 Working |

### Not working / Limited

| Component              | Status         |
|------------------------|----------------|
| HDMI output            | 🔴 Not working |
| Built-in microphone    | 🔴 Not working |
| Fingerprint reader     | 🔴 Not working |
| AirDrop / Handoff      | 🟡 Unsupported |
| S0ix deep sleep        | 🟡 Limited     |

---

## 🎮 Graphics Acceleration

One of the core challenges of this project was achieving proper hardware acceleration on the integrated Intel UHD Graphics (Raptor Lake).

This configuration relies on **WhateverXe** to deliver full Metal 2 support.

**Features**
- Metal 2 support
- Hardware-accelerated rendering
- Smooth macOS animations and visual effects
- Native 1920 × 1200 resolution

> **Important**  
> This EFI is built specifically around WhateverXe. Do **not** replace it with WhateverGreen or unrelated graphics patches.

<div align="center">
<!-- PLACEHOLDER: Graphics / Metal / Geekbench screenshots -->
<img src="screenshots/metal.png" alt="Metal Support" width="320">
&nbsp;&nbsp;
<img src="screenshots/geekbench-cpu.png" alt="CPU Benchmark" width="320">
</div>

### CPU Topology & Benchmark Results (Geekbench 7.1.0)

Added `CpuTopologyRebuild.kext` with `ProvideCurrentCpuInfo` so macOS properly separates **4 P-cores (8 threads with SMT)** from **4 E-cores (4 threads)**:

* **Single-Core:** `812` → **`1250`** (**+53.9%**)
* **Multi-Core:** `4001` → **`6013`** (**+50.3%**)

---

## ⚡ Performance & Power Management

Recommended power settings required by this configuration (prevents black-screen freezes on lid close / idle):

```bash
sudo pmset -a disablesleep 1
sudo pmset -a standby 0
sudo pmset -a autopoweroff 0
sudo pmset -a powernap 0
sudo pmset -a tcpkeepalive 0
sudo pmset -a proximitywake 0
sudo pmset -b lowpowermode 1
```

### Boot Optimization

Significant work was done to eliminate long startup stalls caused by:
- HWEC mutex handling
- IOSMBusController initialization
- Unnecessary delays during early boot
- OpenCore configuration cleanup

**Measured cold boot time:** approximately **30–33 seconds**.

### Battery Optimization

| Metric                  | Result              |
|-------------------------|---------------------|
| Estimated battery life  | 5–6 hours           |
| Battery capacity        | 56 Wh               |
| Low Power Mode          | Enabled on battery  |
| Power management        | Optimized           |

Recommended power settings used by this configuration:

```bash
sudo pmset -a standby 0
sudo pmset -a autopoweroff 0
sudo pmset -a powernap 0
sudo pmset -a tcpkeepalive 0
sudo pmset -a proximitywake 0
sudo pmset -b lowpowermode 1
```

> These settings prioritize battery life and stability. They may affect sleep behavior and network wake features.

<div align="center">
<!-- PLACEHOLDER: Battery / Activity Monitor screenshots -->
<img src="screenshots/battery.png" alt="Battery Status" width="280">
&nbsp;&nbsp;
<img src="screenshots/activity-monitor.png" alt="Activity Monitor" width="380">
</div>

---

## 📦 Installation

> [!CAUTION]
> This EFI is **hardware-specific**. Always keep a backup of your original EFI and a working recovery method.  
> **Never** reuse another person’s SMBIOS identifiers.

1. **Download the latest EFI**  
   Get the release from the [Releases](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh/releases) page.

2. **Extract the archive**  
   Some kexts may be distributed as `.kext.zip`. Extract them completely so OpenCore can load the actual `.kext` bundles.

   Example structure:
   ```
   EFI/
   └── OC/
       └── Kexts/
           ├── Lilu.kext/
           ├── WhateverXe.kext/
           ├── AppleALC.kext/
           └── ...
   ```

3. **Generate your own SMBIOS**  
   Use [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) and update the following fields in `config.plist`:
   - `SystemProductName`
   - `SystemSerialNumber`
   - `MLB`
   - `ROM`
   - `SystemUUID`

   This configuration uses **MacBookPro16,2**.

4. **Install the EFI**
   - Mount the EFI partition of your USB installer / target drive
   - Copy the project `EFI` folder
   - Verify the OpenCore directory structure
   - Boot through OpenCore
   - Perform **Reset NVRAM** if needed

5. **Install graphics support**  
   Install the required **WhateverXe Graphics** package following its official instructions.

6. **First boot checklist**
   - Graphics acceleration
   - Internal display & brightness
   - Keyboard and trackpad
   - Wi-Fi and Bluetooth
   - Audio output
   - Battery reporting

---

## ⚠️ Known Issues

| Feature | Limitation |
| :--- | :--- |
| **HDMI** | External display output is unsupported (`WhateverXe` limitation on 13th Gen iGPU) |
| **Microphone** | Built-in Intel SST digital microphone is unsupported in macOS (3.5mm combo jack / USB / Bluetooth mics work) |
| **Sleep** | Hardware limitation: `S0ix` / `S3` system sleep cannot wake the 13th Gen iGPU (`WhateverXe` with `-disablegfxfirmware`), causing a black screen freeze on wake. System sleep must be disabled via `pmset` |
| **Continuity** | AirDrop, Handoff and Universal Clipboard unavailable (Intel AX211 limitation) |
| **Fingerprint** | Power button fingerprint reader is unsupported |

These limitations are documented openly. The project remains under active improvement.

---

## 📁 Project Structure

```
Huawei-MateBook-D16-2024-Hackintosh/
├── EFI/
│   └── OC/
│       ├── ACPI/
│       ├── Drivers/
│       ├── Kexts/
│       ├── Resources/
│       ├── Tools/
│       └── config.plist
├── ACPI-Sources/
├── screenshots/
├── README.md
├── CHANGELOG.md
└── LICENSE
```

---

## 🚀 Changelog

| Version    | Highlights                                                                 |
|------------|----------------------------------------------------------------------------|
| **v2.1.0** | EFI size reduction (~10 MB), slimmed firmware, cleaned kexts, RTC improvements |
| **v2.0.0** | Graphics acceleration, boot optimization (~30–33 s), battery & power management |
| **v1.0.0** | Initial working OpenCore 1.0.8 configuration with Metal 2                  |

See [CHANGELOG.md](CHANGELOG.md) for full details.

---

## ❤️ Credits

This project would not exist without the outstanding work of the Hackintosh community:

| Project / Author       | Contribution                          |
|------------------------|---------------------------------------|
| Acidanthera            | OpenCore, Lilu and core tools         |
| b00t0x                 | WhateverXe & CpuTopologyRebuild       |
| VoodooI2C              | I2C input support                     |
| OpenIntelWireless      | Intel wireless drivers                |
| CorpNewt               | GenSMBIOS                             |

Special thanks to everyone contributing to the open-source Hackintosh ecosystem.

---

## ⭐ Support the Project

If this configuration helped you, consider giving the repository a **star**.

**One laptop. One custom EFI. A lot of experimentation.**

---

<div align="center">

**Built by Hayara**

Huawei MateBook D 16 2024 · macOS Tahoe · OpenCore

*Open-source project · Use at your own risk*

<br>

<!-- PLACEHOLDER: Optional footer screenshot or logo -->
<!-- <img src="screenshots/logo.png" alt="Logo" width="120"> -->

</div>
