# Huawei MateBook D 16 2024 (MCLG-XX) — OpenCore EFI

Готовая конфигурация загрузчика **OpenCore 1.0.8 (RELEASE)** для ноутбука **Huawei MateBook D 16 2024** (платформа MCLG) на базе процессора Intel Core 13-го поколения с поддержкой **macOS Tahoe 26.7.1**.

![macOS Tahoe 26.7.1 on Huawei MateBook D 16 2024]([https://github.com/HayaraLV/](https://github.com/HayaraLV/Huawei-MateBook-D16-2024-Hackintosh/blob/main/screenshot.png))

> **Важно / Important:** Перед использованием обязательно сгенерируйте собственные серийные номера (`MLB`, `ROM`, `SystemSerialNumber`, `SystemUUID`) для модели **MacBookPro16,2** через [GenSMBIOS](https://github.com/corpnewt/gensmbios) и впишите их в `EFI/OC/config.plist` (`PlatformInfo -> Generic`).

---

## 💻 Характеристики и версии ПО / Hardware & Software

| Компонент / Component | Модель / Версия (Model / Version) |
| :--- | :--- |
| **Ноутбук / Laptop** | Huawei MateBook D 16 2024 (MCLG) |
| **ОС / macOS Version** | macOS Tahoe 26.7.1 |
| **Загрузчик / Bootloader** | OpenCore 1.0.8 (RELEASE) |
| **Процессор / CPU** | Intel Core i5-13420H (Raptor Lake-H) |
| **Графика / iGPU** | Intel UHD Graphics (48EU) — **Metal 3 / QE/CI** |
| **ОЗУ / RAM** | 16 GB LPDDR4X |
| **Накопитель / Storage** | 512 GB NVMe SSD |
| **Wi-Fi и Bluetooth** | Intel Wi-Fi 6E AX211 (`0x51F18086`) |
| **Аудио / Audio** | Conexant Audio + Intel SST |
| **Тачпад / Touchpad** | I2C HID (`BLTP7840`) |
| **SMBIOS** | `MacBookPro16,2` |

---

## ✅ Что работает / What Works

* **Графика и Metal / Graphics & Full Metal Acceleration:** Полноценное аппаратное ускорение графики (**Metal / QE/CI**) на встроенной Intel UHD Graphics 48EU через `WhateverXe.kext`, прозрачность интерфейса, плавные анимации и регулировка яркости экрана (`SSDT-PNLF.aml`, `BrightnessKeys.kext`).
* **Процессор и питание / CPU & Power Management:** Нативная работа всех ядер, Turbo Boost и энергосбережения (`SSDT-PLUG-ALT.aml`, `ProvideCurrentCpuInfo`).
* **Звук / Audio Output:** Встроенные динамики работают (`AppleALC.kext` с `alcid=15` + `SimpleHDA.kext`).
* **Веб-камера / Webcam:** Встроенная камера работает в FaceTime, Photo Booth и браузерах (`USBMap.kext`, внутренний порт `HS05`).
* **Клавиатура, Fn-клавиши и тачпад / Keyboard, Hotkeys & Touchpad:** Клавиатура, мультитач-жесты тачпада (`VoodooI2C` + `VoodooI2CHID`, `SSDT-TPDX.aml`) и мультимедийные функциональные клавиши Huawei (`SSDT-HWFN.aml`).
* **Сеть / Wi-Fi & Bluetooth:** Стабильная работа Intel AX211 (`AirportItlwm.kext`, `IntelBluetoothFirmware.kext`, `IntelBTPatcher.kext`, `BlueToolFixup.kext`).
* **USB-порты / USB Ports:** Работают все внешние порты USB-A и USB-C (`USBMap.kext`, `SSDT-USBX.aml`).
* **Батарея и зарядка / Battery & Charging:** Отображение процента заряда, циклов и статуса зарядки по USB-C (`SSDT-BATT.aml`, `SMCBatteryManager.kext`).

---

## ❌ Что не работает или работает нестабильно / Known Issues

* **Сон и пробуждение / Sleep & Wake:** Сон работает нестабильно (особенность Modern Standby S0ix на процессорах Intel 13-го поколения и графике Xe). Рекомендуется отключить автоматический переход в сон в настройках энергосбережения.
* **Встроенный микрофон / Built-in Microphone:** Используется шина Intel Smart Sound Technology (Intel SST), которая не поддерживается в macOS. *(Решение: использование Bluetooth-гарнитуры или внешнего USB-микрофона).*
* **AirDrop, Handoff и Universal Clipboard:** Ограничение драйверов Intel Wi-Fi (`AirportItlwm`) из-за отсутствия поддержки проприетарного протокола Apple AWDL.
* **Внешний монитор по HDMI / External HDMI Output:** Не поддерживается в текущей конфигурации драйвера графики. *(Решение: виртуальный дисплей / iPad).*
* **Сканер отпечатков пальцев / Fingerprint Sensor:** Датчик в кнопке питания не поддерживается в macOS.

---

## 🚀 Быстрый старт / Quick Start
### ⚠️ Включение аппаратного ускорения графики (Metal) / Enabling Metal Acceleration

После установки macOS и загрузки с этим EFI необходимо дополнительно установить пользовательский пакет драйверов графики:
1. Скачайте актуальный `.pkg` установщик из репозитория [WhateverXe-Graphics](https://github.com/b00t0x/WhateverXe-Graphics/releases).
2. Запустите установщик в macOS и следуйте инструкциям на экране (для установки потребуется отключённый SIP — в данном `config.plist` параметр `csr-active-config` уже настроен правильно).
3. Перезагрузите ноутбук — после перезагрузки заработает полное аппаратное ускорение **Metal** и прозрачность интерфейса.

---

1. Скачайте релизный архив и распакуйте папку `EFI`.
2. Откройте `EFI/OC/config.plist`.
3. Сгенерируйте серийные номера для **`MacBookPro16,2`** через **GenSMBIOS** и заполните поля в `PlatformInfo -> Generic`:
   * `MLB`
   * `ROM`
   * `SystemSerialNumber`
   * `SystemUUID`
4. Скопируйте папку `EFI` на раздел EFI вашего накопителя или загрузочной флешки.
5. При первом запуске выберите **Reset NVRAM** в меню OpenCore (нажмите `Esc` при старте, если меню скрыто).

---

## 🙏 Благодарности / Credits

* [Acidanthera](https://github.com/Acidanthera) за OpenCore, Lilu, VirtualSMC, AppleALC, VoodooPS2 и NVMeFix.
* [b00t0x](https://github.com/b00t0x) за `WhateverXe` для поддержки графики Intel Xe и аппаратного ускорения Metal.
* [VoodooI2C](https://github.com/VoodooI2C) за поддержку I2C-тачпада.
* [OpenIntelWireless](https://github.com/OpenIntelWireless) за драйверы Wi-Fi и Bluetooth Intel.
