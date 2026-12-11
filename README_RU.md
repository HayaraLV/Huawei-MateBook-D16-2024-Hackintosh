# Huawei MateBook D 16 2024 (MCLG-XX) — OpenCore EFI (v2.0.0)

[🇺🇸 English](README.md) | **🇷🇺 Русский**

Готовая конфигурация загрузчика **OpenCore 1.0.8 (RELEASE)** для ноутбука **Huawei MateBook D 16 2024** (платформа MCLG, Intel Core 13-го поколения) с поддержкой **macOS Tahoe 26.7.1**.

---

![macOS Tahoe 26.7.1 on Huawei MateBook D 16 2024](screenshot.png)

---

> [!IMPORTANT]
> Перед использованием обязательно сгенерируйте собственные серийные номера (`MLB`, `ROM`, `SystemSerialNumber`, `SystemUUID`) для модели **`MacBookPro16,2`** через [GenSMBIOS](https://github.com) и впишите их в `EFI/OC/config.plist` (`PlatformInfo -> Generic`).

---

## ✨ Что нового в v2.0.0

* **Быстрый холодный запуск (~33 секунды):** Устранена задержка загрузки на 90+ секунд, вызванная таймаутами мьютекса Embedded Controller (`HWEC`) и опросом шины `IOSMBusController` при старте ядра.
* **Полноценная работа батареи и зарядки (`SSDT-BATT.aml` + `ECEnabler.kext`):** Точное отображение процентов, счётчика циклов, ёмкости, мгновенное определение зарядного устройства и автоматическое включение **режима энергосбережения** при работе от аккумулятора.
* **Чистая конфигурация:** Удалены лишние комментарии и выключенные патчи от донорских сборок (Dell / ThinkPad X1 Carbon), включён `DisableRtcChecksum` и добавлена настройка `pmset` против зависания экрана при простое.

---

## 💻 Характеристики и версии ПО

| Компонент | Модель / Версия |
| :--- | :--- |
| **Ноутбук** | Huawei MateBook D 16 2024 (MCLG-XX) |
| **Версия macOS** | macOS Tahoe 26.7.1 |
| **Загрузчик** | OpenCore 1.0.8 (RELEASE) |
| **Холодный запуск** | **~33 секунды** (от нажатия кнопки до рабочего стола) |
| **Процессор (CPU)** | Intel Core i5-13420H (Raptor Lake-H) |
| **Графика (iGPU)** | Intel UHD Graphics (48EU) — **Metal 3 / QE/CI** |
| **ОЗУ (RAM)** | 16 GB LPDDR4X |
| **Накопитель** | 512 GB NVMe SSD |
| **Wi-Fi и Bluetooth** | Intel Wi-Fi 6E AX211 (`0x51F18086`) |
| **Аудио** | Conexant Audio + Intel SST |
| **Тачпад** | I2C HID (`BLTP7840`) |
| **SMBIOS** | `MacBookPro16,2` |

---

## ✅ Что работает

* **Быстрый холодный запуск (~33 сек):** Чистая инициализация ядра без зависаний на шинах EC и SMBus.
* **Графика и Metal:** Полноценное аппаратное ускорение графики (**Metal / QE/CI**) на встроенной Intel UHD Graphics 48EU через `WhateverXe.kext`, прозрачность интерфейса, плавные анимации и регулировка яркости экрана (`SSDT-PNLF.aml`, `BrightnessKeys.kext`).
* **Процессор и питание:** Нативная работа всех ядер, Turbo Boost и энергосбережения (`SSDT-PLUG-ALT.aml`, `ProvideCurrentCpuInfo`).
* **Батарея и зарядка:** Точный процент заряда, циклы, определение питания от сети и автоматическое включение **режима энергосбережения** от батареи (`SSDT-BATT.aml`, `ECEnabler.kext`, `SMCBatteryManager.kext`).
* **Звук:** Встроенные динамики работают (`AppleALC.kext` с `alcid=15` + `SimpleHDA.kext`).
* **Веб-камера:** Встроенная камера работает в FaceTime, Photo Booth и браузерах (`USBMap.kext`, внутренний порт `HS05`).
* **Клавиатура, Fn-клавиши и тачпад:** Клавиатура, мультитач-жесты тачпада (`VoodooI2C` + `VoodooI2CHID`, `SSDT-TPDX.aml`) и мультимедийные функциональные клавиши Huawei (`SSDT-HWFN.aml`).
* **Сеть (Wi-Fi и Bluetooth):** Стабильная работа Intel AX211 (`AirportItlwm.kext`, `IntelBluetoothFirmware.kext`, `IntelBTPatcher.kext`, `BlueToolFixup.kext`).
* **USB-порты:** Работают все внешние порты USB-A и USB-C (`USBMap.kext`, `SSDT-USBX.aml`).

---

## ❌ Известные ограничения и решения

* **Сон и пробуждение (`S0ix` Modern Standby):** Глубокий сон (`S0ix`) не поддерживается в macOS на мобильной графике Intel 13-го поколения — при уходе в сон экран может не включиться обратно. *(Решение: выполните команды `pmset` из раздела настройки ниже, чтобы при простое гас только экран без зависания системы).*
* **Встроенный микрофон:** Используется шина Intel Smart Sound Technology (Intel SST), которая не поддерживается в macOS. *(Решение: использование Bluetooth-гарнитуры или внешнего USB-микрофона).*
* **AirDrop, Handoff и Universal Clipboard:** Ограничение драйверов Intel Wi-Fi (`AirportItlwm`) из-за отсутствия поддержки проприетарного протокола Apple AWDL.
* **Внешний монитор по HDMI:** Не поддерживается в текущей конфигурации драйвера графики. *(Решение: виртуальный дисплей или Sidecar через iPad).*
* **Сканер отпечатков пальцев:** Датчик в кнопке питания не поддерживается в macOS.

---

## 🚀 Установка и настройка после запуска

### Шаг 1: Подготовка папки EFI
1. Скачайте релизный архив **v2.0.0** и распакуйте папку `EFI`.
2. Откройте `EFI/OC/config.plist` через [ProperTree](https://github.com) или OpenCore Configurator.
3. Сгенерируйте уникальные серийные номера для **`MacBookPro16,2`** через [GenSMBIOS](https://github.com) и заполните поля в `PlatformInfo -> Generic`:
   * `MLB`
   * `ROM`
   * `SystemSerialNumber`
   * `SystemUUID`
4. Скопируйте папку `EFI` на раздел EFI вашего накопителя или загрузочной флешки.
5. При первом запуске выберите **Reset NVRAM** в меню OpenCore (нажмите `Esc` при старте, если меню скрыто).

### Шаг 2: Включение аппаратного ускорения графики (Metal)
После установки macOS и загрузки с этим EFI необходимо установить пользовательский пакет драйверов графики:
1. Скачайте актуальный `.pkg` установщик из репозитория [WhateverXe-Graphics Releases](https://github.com).
2. Запустите установщик в macOS и следуйте инструкциям на экране (параметр `csr-active-config` в `config.plist` уже настроен для установки).
3. Перезагрузите ноутбук — после перезагрузки заработает полное аппаратное ускорение **Metal** и прозрачность интерфейса.

### Шаг 3: Рекомендуемая настройка питания (`pmset`)
Выполните в **Терминале** эти две команды, чтобы экран не зависал при простое и автоматически включался режим энергосбережения при отключении от сети:
```bash
sudo pmset -a standby 0 autopoweroff 0 powernap 0 tcpkeepalive 0 proximitywake 0
sudo pmset -b lowpowermode 1
```

---

## 🙏 Благодарности

* [Acidanthera](https://github.com) за OpenCore, Lilu, VirtualSMC, AppleALC, VoodooPS2 и NVMeFix.
* [b00t0x](https://github.com) за `WhateverXe` для поддержки графики Intel Xe и аппаратного ускорения Metal.
* [1Revenger1](https://github.com) за `ECEnabler`.
* [VoodooI2C](https://github.com) за поддержку I2C-тачпада.
* [OpenIntelWireless](https://github.com) за драйверы Wi-Fi и Bluetooth Intel.
