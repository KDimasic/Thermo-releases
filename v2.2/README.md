# Thermo DEMO v2.2 beta

**Тестовая версия — не система безопасности и не контроллер котла.**

- Добавлена исходящая MQTT-телеметрия (по умолчанию выключена): температура DEMO, порог, статус тревоги, доступность и структурированное состояние. Только публикация, без подписок/команд управления.
- Настройки брокера доступны администратору; требуется STA Wi-Fi, синхронизация времени и TLS с проверкой имени узла и доверенного CA. Поддерживаются стандартные доверенные корни либо заданный администратором CA. Пароли не выводятся в журнал или статус; не открывайте локальный HTTP-интерфейс в интернет.
- При ошибке датчика значение температуры отсутствует; источник всегда явно DEMO, фактического датчика нет. Не использовать данные для автоматики или защиты котла.
- Широкая солнечная дуга от правого горизонта через верх дисплея к левому рассчитывается по времени восхода/заката; сохранено естественное перекрытие деревом, крышей и лесом. Погодная подпись перенесена ниже неба. LCD/Web совпадают программно.
- Сохранены погодный экран, локальная авторизация, визуальная тревога, ориентация LCD и OTA. Погода выключена по умолчанию; [условия Open-Meteo](https://open-meteo.com/en/terms), [атрибуция данных](https://open-meteo.com/en/license).
- Целевая сборка, программные тесты, синтетическая TLS-проверка локального брокера и CI прошли. Физическая проверка MQTT на ESP32-C3, динамическая память в реальном сеансе и физическая проверка дисплея новой версии остаются необходимыми. Стабильного выпуска нет.

Из 2.1 beta: администратор → Обновления → тестовый канал → Проверить обновления → подтвердить BETA. Не отключать питание до перезапуска.

## English

**Beta test release, not a safety device or boiler controller.** Optional outbound MQTT over verified TLS publishes DEMO temperature, threshold, alarm status, availability and structured state; there are no command subscriptions. Administrator-only settings, STA and synchronized time are required. Standard trusted roots or a supplied public CA; no insecure TLS fallback. Keep the local HTTP panel off the Internet. The simulated reading is explicitly identified and unavailable in the fault state. The broad sun arc follows sunrise/sunset while remaining behind scene foreground, and the weather label no longer obscures the sky. Existing local functions and OTA are preserved. Weather is opt-in and subject to [Open-Meteo terms](https://open-meteo.com/en/terms) and [data attribution](https://open-meteo.com/en/license). Target build, software tests, a synthetic local TLS broker fixture and CI passed; physical device and embedded MQTT/heap tests remain outstanding. No stable release yet.

From 2.1 beta: administrator → Updates → test channel → check → confirm BETA. Keep powered through reboot.

## Application image

- ESP32-C3, 1,227,664 bytes
- SHA-256: `4feae66b093643ced61de28c6c0683ea3f19520e132da3f6ec9ab1c40b303087`
- Program storage: 90%; static RAM: 18%.
- [BIN](Thermo_DEMO_v2_2_application.bin) · [Test channel manifest](../manifest.json)

Third-party components retain their respective licensing terms; original project materials do not replace them.

## Сторонние лицензии и перелинковка / Third-party licensing and relinking

[Сторонние исходники, лицензии и инструкция / source, notices and instructions](../licenses/README.md) · [Комплект объектов v2.2 / relink materials](../licenses/Thermo_v2.2_Historical_Relink.zip). Проверены загружаемые сегменты: различается только встроенный ELF SHA-256, полный BIN не идентичен. Оригинальный исторический BIN сохранён без изменений.
