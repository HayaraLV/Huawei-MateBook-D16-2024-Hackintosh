 <div align="center">

Huawei MateBook D 16 2024 — Hackintosh

macOS Tahoe on Huawei MateBook D 16 (MCLG-XX)

<p>
  <img src="https://img.shields.io/badge/macOS-Tahoe_26.7.1-black?style=for-the-badge&logo=apple&logoColor=white" alt="macOS Tahoe">
  <img src="https://img.shields.io/badge/OpenCore-1.0.8-blue?style=for-the-badge" alt="OpenCore">
  <img src="https://img.shields.io/badge/EFI-v2.1.0-purple?style=for-the-badge" alt="EFI version">
</p>
<p>
  <img src="https://img.shields.io/github/stars/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&logo=github&label=Stars" alt="GitHub Stars">
  <img src="https://img.shields.io/github/forks/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&logo=github&label=Forks" alt="GitHub Forks">
  <img src="https://img.shields.io/github/issues/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&logo=github&label=Issues" alt="GitHub Issues">
  <img src="https://img.shields.io/github/last-commit/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&logo=github&label=Last%20commit" alt="Last commit">
</p>
<p>
  <b>A carefully optimized Hackintosh configuration for the Huawei MateBook D 16 2024.</b>
</p>
<p>
  <a href="#overview">Overview</a> •
  <a href="#hardware">Hardware</a> •
  <a href="#features">Features</a> •
  <a href="#installation">Installation</a> •
  <a href="#known-issues">Known Issues</a>
</p>
</div>

⸻

Overview

This project brings macOS Tahoe 26.7.1 to the Huawei MateBook D 16 2024 (MCLG-XX).

The goal was not simply to boot macOS, but to achieve a stable, responsive and practical daily-use system.

The configuration includes custom graphics support through WhateverXe, optimized power management, working input devices, wireless connectivity and carefully tuned OpenCore settings.

Project highlights

<table>
  <tr>
    <td align="center" width="33%">
      <h2>30–33s</h2>
      <sub>Cold boot time</sub>
    </td>
    <td align="center" width="33%">
      <h2>5–6h</h2>
      <sub>Estimated battery life</sub>
    </td>
    <td align="center" width="33%">
      <h2>Metal 3</h2>
      <sub>Graphics acceleration</sub>
    </td>
  </tr>
</table>

* Full graphics acceleration with Intel UHD Graphics.
* Native internal display resolution: 1920 × 1200.
* Working keyboard, Fn keys and multitouch trackpad.
* Working Wi-Fi and Bluetooth.
* Working audio output.
* Optimized boot process and power consumption.
* Cleaned and reduced EFI package.

[!IMPORTANT]
This EFI is designed for the Huawei MateBook D 16 2024 configuration described below. It is not a universal EFI. Always generate your own SMBIOS information before booting.

Hardware

Component	Specification
Laptop	Huawei MateBook D 16 2024
Platform	MCLG-XX
CPU	Intel Core i5-13420H
CPU architecture	4 P-cores + 4 E-cores
Integrated GPU	Intel UHD Graphics
GPU execution units	48 EU
RAM	16 GB LPDDR4X
Storage	WD PC SN740 512 GB NVMe
Display	1920 × 1200
Wi-Fi / Bluetooth	Intel CNVi
Audio	Conexant
Touchpad	I2C HID

Software

Component	Version
macOS	Tahoe 26.7.1
OpenCore	1.0.8 RELEASE
EFI configuration	v2.1.0
Lilu	1.7.3
Graphics solution	WhateverXe
Audio	AppleALC
Touchpad	VoodooI2C

Features

Feature	Status
Intel UHD Graphics acceleration	Working
Metal acceleration	Working
Internal display	Working
Brightness control	Working
CPU power management	Working
Battery percentage	Working
Keyboard	Working
Fn hotkeys	Working
Multitouch trackpad	Working
Wi-Fi	Working
Bluetooth	Working
Audio output	Working
Webcam	Working
USB ports	Working
HDMI output	Not working
Built-in microphone	Not working
Fingerprint reader	Not working
AirDrop / Handoff	Not supported
Deep sleep / S0ix	Known limitation

Graphics acceleration

The integrated Intel UHD Graphics is accelerated using WhateverXe.

The configuration provides:

* Metal 3 support.
* Hardware-accelerated rendering.
* Smooth macOS animations and transparency.
* Native 1920 × 1200 internal display resolution.

Required graphics package

The graphics solution requires the corresponding WhateverXe Graphics package.

* WhateverXe Graphics — Releases
* WhateverXe project

[!WARNING]
Do not replace WhateverXe with WhateverGreen or unrelated graphics patches. This EFI is configured specifically for the graphics solution used in this project.

Boot and power optimization

One of the main goals was reducing boot time and improving battery life.

Boot performance

The project went through several optimization stages, including work on the HWEC mutex and IOSMBusController delays.

<details>
<summary><b>Boot optimization details</b></summary>

* Reduced unnecessary initialization delays.
* Addressed HWEC mutex-related delays.
* Addressed IOSMBusController initialization behavior.
* Cleaned OpenCore configuration.
* Removed unnecessary EFI components.

Measured cold boot time: approximately 30–33 seconds.

</details>

Battery optimization

Estimated battery life: approximately 5–6 hours under mixed usage.

Power management includes:

* Automatic Low Power Mode on battery.
* Reduced unnecessary background wakeups.
* Adjusted macOS power-management settings.

The following commands are the power settings used by this configuration:

sudo pmset -a standby 0
sudo pmset -a autopoweroff 0
sudo pmset -a powernap 0
sudo pmset -a tcpkeepalive 0
sudo pmset -a proximitywake 0
sudo pmset -b lowpowermode 1

[!NOTE]
These settings prioritize predictable behavior and battery life. They may affect sleep, network wake and other power-management features.

Installation

[!CAUTION]
Hackintosh installation requires technical knowledge. Incorrect configuration can prevent your system from booting. Keep a backup of your original EFI and a working Windows recovery option.

1. Download the EFI

Get the latest project release:

Download the latest release

2. Extract the archive

Extract the downloaded archive.

Some kexts are distributed as .kext.zip files. Extract each one so that OpenCore can access the actual .kext bundle.

For example:

EFI/
└── OC/
    └── Kexts/
        ├── Lilu.kext/
        ├── WhateverXe.kext/
        ├── AppleALC.kext/
        └── ...

Do not leave a .kext.zip archive inside the Kexts folder.

3. Generate your own SMBIOS

Use GenSMBIOS to generate unique SMBIOS values.

GenSMBIOS — GitHub

Update the following fields in config.plist:

* SystemProductName
* SystemSerialNumber
* MLB
* ROM
* SystemUUID

The configuration uses MacBookPro16,2 as its SMBIOS model. Do not reuse another person’s serial numbers or identifiers.

4. Install the EFI

1. Mount the EFI partition of your installation USB.
2. Copy the project EFI folder to the EFI partition.
3. Verify that the OpenCore directory structure is correct.
4. Boot through OpenCore.
5. Perform a Reset NVRAM from the OpenCore menu if required.

5. Install graphics support

Install the required WhateverXe Graphics package following its official instructions.

WhateverXe Graphics Releases

6. First boot

After installation, verify:

* Graphics acceleration.
* Internal display and brightness.
* Keyboard and trackpad.
* Wi-Fi and Bluetooth.
* Audio output.
* Battery reporting.

Known issues

This project is functional, but some hardware limitations remain.

<details>
<summary><b>HDMI output</b></summary>

External display output through HDMI is currently unsupported with the existing framebuffer configuration.

</details>
<details>
<summary><b>Built-in microphone</b></summary>

The internal microphone connected through Intel SST is currently unsupported.

</details>
<details>
<summary><b>Sleep and wake</b></summary>

S0ix deep sleep is not fully supported. Sleep and wake behavior may be inconsistent.

</details>
<details>
<summary><b>AirDrop, Handoff and Universal Clipboard</b></summary>

These Apple Continuity features are unavailable due to limitations with Intel wireless AWDL support.

</details>
<details>
<summary><b>Fingerprint reader</b></summary>

The built-in fingerprint reader is not supported.

</details>

Troubleshooting

<details>
<summary><b>macOS does not boot</b></summary>

* Verify your SMBIOS values.
* Check that all kext archives have been extracted.
* Verify the EFI folder structure.
* Reset NVRAM.
* Check the OpenCore configuration.

</details>
<details>
<summary><b>No graphics acceleration</b></summary>

* Verify that WhateverXe is enabled.
* Verify the WhateverXe executable path.
* Install the required WhateverXe Graphics package.
* Check the official graphics project documentation.

</details>
<details>
<summary><b>Wi-Fi or Bluetooth does not work</b></summary>

* Verify that the required wireless kexts are installed.
* Check that they are enabled in config.plist.
* Make sure the kext versions are compatible with your macOS version.

</details>

Repository structure

Huawei-MateBook-D16-2024-Hackintosh/
│
├── EFI/
│   └── OC/
│       ├── ACPI/
│       ├── Drivers/
│       ├── Kexts/
│       ├── Resources/
│       ├── Tools/
│       └── config.plist
│
├── README.md
└── CHANGELOG.md

Changelog

v2.1.0

* Reduced EFI package size.
* Optimized Intel Bluetooth firmware package.
* Cleaned unnecessary kext metadata.
* Removed unused VoodooPS2Trackpad plugin.
* Improved EFI configuration cleanliness.
* Updated RTC configuration.

v2.0.0

* Major EFI improvements.
* Graphics acceleration through WhateverXe.
* Improved boot performance.
* Power-management optimizations.
* Improved device compatibility.

v1.0.0

* Initial working project configuration.

For detailed changes, see CHANGELOG.md.

Credits

This project would not be possible without the work of the Hackintosh community and open-source developers.

* Acidanthera — OpenCore, Lilu and essential Hackintosh tools.
* b00t0x — WhateverXe graphics solution.
* VoodooI2C — I2C input support.
* OpenIntelWireless — Intel wireless drivers.
* CorpNewt — GenSMBIOS and Hackintosh utilities.

Special thanks to everyone contributing to the Hackintosh ecosystem.

Disclaimer

This project is provided for educational and experimental purposes.

* This is an unofficial macOS installation on non-Apple hardware.
* No compatibility or stability guarantees are provided.
* Always keep backups of your data and original EFI.
* Apple trademarks and software belong to their respective owners.
* Use this project at your own risk.

⸻

<div align="center">

Made with dedication by Hayara

If this project helped you, consider giving it a star!

<a href="https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh">
  <img src="https://img.shields.io/badge/⭐_Star_this_repository-HayaraLV-blue?style=for-the-badge" alt="Star this repository">
</a>

Huawei MateBook D 16 2024 • macOS Tahoe • OpenCore

</div>
