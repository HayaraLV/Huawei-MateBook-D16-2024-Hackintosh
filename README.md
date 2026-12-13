# Huawei MateBook D 16 2024 — Hackintosh

> **macOS Tahoe on hardware it was never meant to run on.**

A carefully crafted, everyday-usable OpenCore configuration for the **Huawei MateBook D 16 2024 (MCLG-XX)** with full **Metal 3** acceleration on Intel UHD Graphics (48 EU).

[![OpenCore](https://img.shields.io/badge/OpenCore-1.0.8-blue?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/acidanthera/OpenCorePkg)
[![macOS](https://img.shields.io/badge/macOS-Tahoe-black?style=for-the-badge&logo=apple&logoColor=white)](https://www.apple.com/macos)
[![Platform](https://img.shields.io/badge/Platform-MCLG--XX-orange?style=for-the-badge)](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Stable-success?style=for-the-badge)](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh)

---

## ✨ Project Highlights

| Achievement              | Result                  |
|--------------------------|-------------------------|
| Cold boot time           | ~30–33 seconds          |
| Battery life             | ~5–6 hours              |
| Graphics acceleration    | Metal 3                 |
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

---

## 🧩 Compatibility

### Working

| Component                        | Status     |
|----------------------------------|------------|
| Intel UHD Graphics acceleration  | 🟢 Working |
| Metal 3 / QE/CI                  | 🟢 Working |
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

This configuration relies on **WhateverXe** to deliver full Metal 3 support.

**Features**
- Metal 3 support
- Hardware-accelerated rendering
- Smooth macOS animations and visual effects
- Native 1920 × 1200 resolution

> **Important**  
> This EFI is built specifically around WhateverXe. Do **not** replace it with WhateverGreen or unrelated graphics patches.

---

## ⚡ Performance & Power Management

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
