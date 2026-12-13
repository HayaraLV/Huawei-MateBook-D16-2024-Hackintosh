Huawei MateBook D 16 2024 — Hackintosh

macOS Tahoe on hardware it was never meant to run on.

A custom-built Hackintosh configuration for the Huawei MateBook D 16 2024 (MCLG-XX).

Built, tested and optimized to bring macOS Tahoe to a laptop that was never designed to run it.

Download EFI · Report an issue · View changelog

⸻

✨ Project Highlights

Achievement	Result
Cold boot time	~33 seconds
Battery life	~5–6 hours
Graphics acceleration	Metal 3
Internal display	1920 × 1200
Graphics	Intel UHD · 48 EU
OpenCore	1.0.8 RELEASE

This is not just an EFI that boots macOS. It is a configuration developed and tested for everyday use.

💻 Hardware

Component	Specification
Laptop	Huawei MateBook D 16 2024
Platform	MCLG-XX
CPU	Intel Core i5-13420H
CPU architecture	4 P-cores + 4 E-cores
iGPU	Intel UHD Graphics
Execution Units	48 EU
RAM	16 GB LPDDR4X
SSD	WD PC SN740 512 GB
Display	1920 × 1200
Wireless	Intel CNVi
Audio	Conexant
Touchpad	I2C HID

🧩 Compatibility

Working

Component	Status
Intel UHD Graphics acceleration	🟢 Working
Metal 3 / QE/CI	🟢 Working
Internal display	🟢 Working
Brightness control	🟢 Working
CPU power management	🟢 Working
Battery monitoring	🟢 Working
Keyboard and Fn keys	🟢 Working
Multitouch trackpad	🟢 Working
Wi-Fi	🟢 Working
Bluetooth	🟢 Working
Audio output	🟢 Working
Webcam	🟢 Working
USB ports	🟢 Working

Not working / Limited

Component	Status
HDMI output	🔴 Not working
Built-in microphone	🔴 Not working
Fingerprint reader	🔴 Not working
AirDrop / Handoff	🟡 Unsupported
S0ix deep sleep	🟡 Limited

🎮 Graphics Acceleration

One of the biggest challenges of this project was getting the integrated Intel UHD Graphics working properly.

This configuration uses WhateverXe to provide hardware graphics acceleration.

Features

* Metal 3 support.
* Hardware-accelerated rendering.
* Smooth macOS animations.
* Transparency and visual effects.
* Native 1920 × 1200 resolution.

Required graphics component:

* WhateverXe Graphics — Releases
* WhateverXe — Developer

Important: This EFI is configured specifically for WhateverXe. Do not blindly replace it with WhateverGreen or unrelated graphics patches.

⚡ Performance & Power Management

Boot optimization

The boot process has gone through multiple optimization stages.

A significant part of the work involved addressing delays related to:

* HWEC mutex handling.
* IOSMBusController initialization.
* Unnecessary initialization delays.
* OpenCore configuration cleanup.

Measured cold boot time: approximately 30–33 seconds.

Battery optimization

The configuration includes power-management adjustments designed to improve everyday battery life.

Metric	Result
Estimated battery life	5–6 hours
Battery capacity	56 Wh
Low Power Mode	Enabled on battery
Power management	Optimized

The following commands represent the power settings used by this configuration:

sudo pmset -a standby 0
sudo pmset -a autopoweroff 0
sudo pmset -a powernap 0
sudo pmset -a tcpkeepalive 0
sudo pmset -a proximitywake 0
sudo pmset -b lowpowermode 1

Note: These settings prioritize predictable behavior and battery life. They may affect sleep, network wake and other power-management features.

📦 Installation

[!CAUTION]
This EFI is hardware-specific. Always keep your original EFI and a working recovery option. Never reuse another person’s SMBIOS identifiers.

1. Download EFI

Get the latest release:

Download the latest EFI

2. Extract the archive

Extract the downloaded archive.

Some kexts are distributed as .kext.zip files. Extract each archive so that OpenCore can access the actual .kext bundle.

Example:

EFI/
└── OC/
    └── Kexts/
        ├── Lilu.kext/
        ├── WhateverXe.kext/
        ├── AppleALC.kext/
        └── ...

Do not leave .kext.zip archives inside the Kexts directory.

3. Generate your own SMBIOS

Use GenSMBIOS to generate unique identifiers.

Update these fields in config.plist:

* SystemProductName
* SystemSerialNumber
* MLB
* ROM
* SystemUUID

The configuration uses MacBookPro16,2 as its SMBIOS model.

4. Install EFI

1. Mount the EFI partition of your USB drive.
2. Copy the project EFI folder.
3. Verify the OpenCore directory structure.
4. Boot through OpenCore.
5. Perform Reset NVRAM if required.

5. Install graphics support

Install the required WhateverXe Graphics package according to its official instructions.

6. First boot

After installation, verify:

* Graphics acceleration.
* Internal display and brightness.
* Keyboard and trackpad.
* Wi-Fi and Bluetooth.
* Audio output.
* Battery reporting.

⚠️ Known Limitations

Not everything is perfect yet.

Feature	Limitation
HDMI	External display output is unsupported
Microphone	Intel SST microphone unsupported
Sleep	S0ix deep sleep is not fully supported
Continuity	Intel AWDL limitations prevent AirDrop, Handoff and Universal Clipboard
Fingerprint	Reader unsupported

These limitations are documented openly. The project is still a work in progress.

📁 Project Structure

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

🚀 Release History

Version	Changes
v2.1.0	EFI size reduction, firmware cleanup, configuration cleanup and RTC improvements
v2.0.0	Graphics acceleration, boot optimization and power-management improvements
v1.0.0	Initial working configuration

See CHANGELOG.md for additional details.

❤️ Credits

This project would not be possible without the work of the Hackintosh community and open-source developers.

Project	Contribution
Acidanthera	OpenCore, Lilu and essential tools
b00t0x	WhateverXe
VoodooI2C	I2C input support
OpenIntelWireless	Intel wireless drivers
CorpNewt	GenSMBIOS

Special thanks to everyone contributing to the Hackintosh ecosystem.

⸻

⭐ Support the Project

If this project helped you, consider giving it a star!

One laptop. One custom EFI. A lot of experimentation.

⸻

<p align="center">

Built by Hayara

Huawei MateBook D 16 2024 · macOS Tahoe · OpenCore

Open-source project · Use at your own risk

</p>
