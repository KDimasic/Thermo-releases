# Thermo DEMO v1.7 beta

**Тестовый релиз / Test release. Не рекомендуется к установке вне контролируемой проверки / Not recommended outside controlled testing.**

- Зелёная кнопка установки порога / Green threshold action.
- Единая карточка Wi-Fi с SSID, IP, RSSI и диагностикой / Consolidated Wi-Fi card with SSID, IP, RSSI and diagnostics.
- Стабильный канал по умолчанию (релизов пока нет); beta требует BETA и явного подтверждения / Stable channel by default (no stable release yet); beta requires BETA and explicit confirmation.
- v1.6 может обнаружить эту версию как 1.7 через прежний manifest; это контролируемый тест / v1.6 detects this release as 1.7 using the existing manifest; this is a controlled test.

[Application BIN](Thermo_DEMO_v1_7_application.bin) · [Manifest](../manifest.json)

No automatic installation, no gas control. All temperatures are simulated. Hardware OTA verification is pending; not a safety device. SHA-256 verifies integrity, not an independent developer signature.

## Сторонние лицензии и перелинковка / Third-party licensing and relinking

[Сторонние исходники, лицензии и инструкция / source, notices and instructions](../licenses/README.md) · [Комплект объектов v1.7 / relink materials](../licenses/Thermo_v1.7_Historical_Relink.zip). Проверены загружаемые сегменты: различается только встроенный ELF SHA-256, полный BIN не идентичен. Оригинальный исторический BIN сохранён без изменений.
