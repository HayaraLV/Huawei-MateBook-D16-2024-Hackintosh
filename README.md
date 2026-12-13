 <div align="center">
<img src="https://img.shields.io/badge/HAYARA-OPEN_SOURCE-8B5CF6?style=for-the-badge&labelColor=09090B" />

Huawei MateBook D 16

Hackintosh

macOS Tahoe. On hardware it was never meant to run on.

<p>
  <img src="https://img.shields.io/badge/macOS-Tahoe_26.7.1-111111?style=for-the-badge&logo=apple&logoColor=white" />
  <img src="https://img.shields.io/badge/OpenCore-1.0.8-4F46E5?style=for-the-badge" />
  <img src="https://img.shields.io/badge/EFI-v2.1.0-7C3AED?style=for-the-badge" />
</p>
<p>
  <img src="https://img.shields.io/github/stars/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&color=8B5CF6&label=STARS" />
  <img src="https://img.shields.io/github/forks/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&color=6366F1&label=FORKS" />
  <img src="https://img.shields.io/github/last-commit/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh?style=flat-square&color=8B5CF6&label=UPDATED" />
</p>
<br>

A complete Hackintosh project for the Huawei MateBook D 16 2024 (MCLG-XX).

Built, tested and optimized to turn an ordinary Huawei laptop into a surprisingly capable macOS machine.

<br>
<a href="https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh/releases/latest">
  <img src="https://img.shields.io/badge/⬇_GET_THE_EFI-7C3AED?style=for-the-badge&labelColor=09090B" />
</a>
&nbsp;
<a href="https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh/issues">
  <img src="https://img.shields.io/badge/REPORT_AN_ISSUE-27272A?style=for-the-badge&labelColor=09090B" />
</a>
</div>

⸻

<div align="center">

THE RESULT

Not just booting. Actually usable.

</div>
<table>
<tr>
<td align="center" width="33%">
<h1>33s</h1>
<b>Cold Boot</b>
<br>
<sub>Optimized startup</sub>
</td>
<td align="center" width="33%">
<h1>5–6h</h1>
<b>Battery Life</b>
<br>
<sub>Mixed daily usage</sub>
</td>
<td align="center" width="33%">
<h1>Metal 3</h1>
<b>Graphics</b>
<br>
<sub>Hardware acceleration</sub>
</td>
</tr>
</table>
<table>
<tr>
<td align="center" width="50%">
<b>1920 × 1200</b>
<br>
<sub>Native internal display</sub>
</td>
<td align="center" width="50%">
<b>48 EU</b>
<br>
<sub>Intel UHD Graphics</sub>
</td>
</tr>
</table>

Every number above comes from testing on the actual Huawei MateBook D 16 2024.

⸻

01 / THE PROJECT

Most Hackintosh configurations aim to reach the macOS desktop.

This project goes further.

The objective was to make macOS Tahoe practical for everyday use on the Huawei MateBook D 16 2024 — with graphics acceleration, functional input devices, wireless connectivity, battery reporting and a carefully optimized boot process.

The result is a custom OpenCore EFI configuration developed specifically for the MCLG-XX platform.

No generic laptop EFI. No random collection of kexts. A configuration built around one machine.

02 / HARDWARE

THE MACHINE BEHIND THE PROJECT

Component	Hardware
Device	Huawei MateBook D 16 2024
Platform	MCLG-XX
Processor	Intel Core i5-13420H
CPU layout	4 P-cores + 4 E-cores
Graphics	Intel UHD Graphics
GPU	48 Execution Units
Memory	16 GB LPDDR4X
Storage	WD PC SN740 · 512 GB
Display	1920 × 1200
Wireless	Intel CNVi
Audio	Conexant
Touchpad	I2C HID

03 / COMPATIBILITY

WHAT ACTUALLY WORKS

<table>
<thead>
<tr>
<th align="left">Component</th>
<th align="center">Status</th>
</tr>
</thead>
<tbody>
<tr><td>Intel UHD Graphics acceleration</td><td align="center">🟢 Working</td></tr>
<tr><td>Metal 3 / QE/CI</td><td align="center">🟢 Working</td></tr>
<tr><td>Internal display</td><td align="center">🟢 Working</td></tr>
<tr><td>Brightness control</td><td align="center">🟢 Working</td></tr>
<tr><td>CPU power management</td><td align="center">🟢 Working</td></tr>
<tr><td>Battery monitoring</td><td align="center">🟢 Working</td></tr>
<tr><td>Keyboard and Fn keys</td><td align="center">🟢 Working</td></tr>
<tr><td>Multitouch trackpad</td><td align="center">🟢 Working</td></tr>
<tr><td>Wi-Fi</td><td align="center">🟢 Working</td></tr>
<tr><td>Bluetooth</td><td align="center">🟢 Working</td></tr>
<tr><td>Audio output</td><td align="center">🟢 Working</td></tr>
<tr><td>Webcam</td><td align="center">🟢 Working</td></tr>
<tr><td>USB ports</td><td align="center">🟢 Working</td></tr>
<tr><td>HDMI output</td><td align="center">🔴 Not working</td></tr>
<tr><td>Built-in microphone</td><td align="center">🔴 Not working</td></tr>
<tr><td>Fingerprint reader</td><td align="center">🔴 Not working</td></tr>
<tr><td>AirDrop / Handoff</td><td align="center">🟡 Unsupported</td></tr>
<tr><td>S0ix deep sleep</td><td align="center">🟡 Limited</td></tr>
</tbody>
</table>

04 / GRAPHICS

THE BIGGEST TECHNICAL CHALLENGE

Intel UHD Graphics is one of the most important parts of this build.

Instead of running macOS with basic display output, this configuration uses WhateverXe to provide graphics acceleration.

<div align="center">
<img src="https://img.shields.io/badge/GRAPHICS-ACCELERATED-16A34A?style=for-the-badge" />
<img src="https://img.shields.io/badge/API-Metal_3-6366F1?style=for-the-badge" />
<img src="https://img.shields.io/badge/DISPLAY-1920×1200-8B5CF6?style=for-the-badge" />
</div>

What this enables:

* Hardware-accelerated rendering.
* Metal 3 support.
* Smooth interface animations.
* Transparency and visual effects.
* Native internal display resolution.

Required component: WhateverXe Graphics

[!IMPORTANT]
This configuration relies on WhateverXe. Do not blindly replace it with WhateverGreen or unrelated graphics patches.

05 / PERFORMANCE & POWER

LESS WAITING. MORE USING.

Boot optimization

The boot process was optimized through multiple iterations.

A major part of this work involved addressing delays related to HWEC mutex handling and IOSMBusController initialization.

<div align="center">
<h1>~33 seconds</h1>

Measured cold boot time

From the OpenCore selection process to macOS startup.

</div>

Battery optimization

The configuration includes power-management adjustments designed to improve everyday battery life.

Metric	Result
Estimated battery life	5–6 hours
Battery capacity	56 Wh
Low Power Mode	Enabled on battery
Power management	Optimized

The project prioritizes practical battery life rather than chasing benchmark numbers.

06 / INSTALLATION

GETTING STARTED

[!CAUTION]
This EFI is hardware-specific. Keep your original EFI and a working recovery option. Never use another person’s SMBIOS identifiers.

Step 1 — Download

Get the latest release from the Releases page.

Download EFI

Step 2 — Extract

Extract the archive and unpack every nested .kext.zip file into its corresponding .kext bundle.

Step 3 — Generate SMBIOS

Use GenSMBIOS to generate your own identifiers.

Update:

* SystemProductName
* SystemSerialNumber
* MLB
* ROM
* SystemUUID

The configuration uses MacBookPro16,2 as its SMBIOS model.

Step 4 — Install EFI

Copy the EFI folder to your USB drive’s EFI partition and verify the folder structure.

Step 5 — Install graphics support

Install the required WhateverXe Graphics package according to its documentation.

Step 6 — Boot

Boot through OpenCore, reset NVRAM if required, and verify your hardware.

07 / KNOWN LIMITATIONS

Not everything is perfect yet.

Feature	Current limitation
HDMI	External display output is unsupported
Microphone	Intel SST microphone unsupported
Sleep	S0ix deep sleep is not fully supported
Continuity	Intel AWDL limitations prevent AirDrop, Handoff and Universal Clipboard
Fingerprint	Reader unsupported

These limitations are documented rather than hidden.

08 / PROJECT STRUCTURE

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

09 / RELEASE HISTORY

<div align="center">
<img src="https://img.shields.io/badge/CURRENT-v2.1.0-8B5CF6?style=for-the-badge" />
</div>

Version	Highlights
v2.1.0	EFI size reduction, firmware cleanup, configuration cleanup and RTC improvements
v2.0.0	Graphics acceleration, boot optimization and power-management improvements
v1.0.0	Initial working configuration

See CHANGELOG.md for additional details.

10 / CREDITS

This project stands on the work of many talented open-source developers.

Project	Contribution
Acidanthera	OpenCore, Lilu and essential tools
b00t0x	WhateverXe
VoodooI2C	I2C input support
OpenIntelWireless	Intel wireless drivers
CorpNewt	GenSMBIOS

And everyone in the Hackintosh community who shares knowledge, experiments and solutions.

⸻

<div align="center">

BUILT BY HAYARA

One laptop. One custom EFI. A lot of experimentation.

If you find this project useful, leave a ⭐ and share it with others.

<a href="https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh">
<img src="https://img.shields.io/badge/⭐_STAR_THIS_PROJECT-8B5CF6?style=for-the-badge&labelColor=09090B" />
</a>
<img src="https://img.shields.io/badge/MADE_WITH-☕_AND_DETERMINATION-27272A?style=flat-square" />

Huawei MateBook D 16 2024 · macOS Tahoe · OpenCore

</div>

⸻

<div align="center">
<sub>© HayaraLV · Open-source project · Use at your own risk</sub>
</div>
