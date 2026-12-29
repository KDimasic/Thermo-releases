# Thermo 2.3.2-night · ручная ночная сборка / manual nightly

**Не stable. Не средство защиты, не контроллер котла. Только стендовая проверка.** На реальном оборудовании новая сборка не испытывалась. Температурный эффект оптимизации не измерялся.

- Реальный режим по умолчанию: два внешних DS18B20 на GPIO0, назначение ROM-адресов подачи и обратки в настройках; до назначения датчиков ошибка и отсутствие измерений — нормальное безопасное поведение. DEMO включается вручную; синтетические значения не подменяют реальный датчик.
- GPIO1 — выход на внешний MOSFET активной сирены, GPIO20 — кнопка. Подключение только по проверенной низковольтной схеме, не напрямую к котлу. Никаких команд управления котлом.
- Отдельная страница настроек, расписание дисплея; тревога, ошибки, обновление и ручное пробуждение имеют приоритет.
- Неизменные пиксели и подписи погодной сцены не перерисовываются; диагностические счётчики в локальном API. Движущиеся осадки сохраняются. Wi-Fi и CPU не перенастраивались. Фактическое снижение потребления/температуры не подтверждено.
- Теле­метрия MQTT только исходящая, TLS, без управляющих подписок.
- Программные проверки, целевая компиляция, проверка OTA и точное воспроизведение приложения прошли. Физическая проверка датчиков, сирены, нагрева и корпуса впереди.

## Установка
Только ручное обновление администратором на известном ESP32-C3 4 МБ с app0/app1 по 0x140000 байт. Скачайте BIN приложения, сверьте SHA-256, откройте локальную веб-панель → настройки → обновления → выбрать локальный файл → подтвердить. Не стирайте Flash и не отключайте питание до перезапуска. Для пустой платы требуется отдельный загрузочный комплект. Публичный beta-канал 2.2 и stable не изменены; в текущем updater нет канала night, автоматического обновления нет. Версия не предназначена для установки потребителям вне контролируемой проверки.

- [BIN приложения](Thermo_2_3_2-night_application.bin), 1 258 976 байт
- SHA-256: `6b066ab27eae4e91a7478234020c00ec871d4fa3ee2b09049a24ff3bd5c1bd0e`
- [Манифест ручной сборки](manifest.json), не адрес OTA-канала
- [Комплект точной перелинковки](Thermo_2_3_2-night_Exact_Relink.zip) · [соответствующие сторонние исходники и лицензии](Thermo_2_3_2-night_Third_Party_Source.zip). Лицензии сторонних компонентов сохраняются; разрешены необходимые изменения LGPL-компонентов и реверс-инжиниринг для отладки этих изменений. Исходники оригинального приложения не публикуются.

## English

**Manual nightly test build only; not stable, not a safety device or a boiler controller.** Real dual DS18B20 monitoring is the default (GPIO0 shared OneWire), requiring explicit ROM assignment; missing sensors report fault/null, never simulated data. DEMO is manually selected. Optional external MOSFET-driven siren GPIO1 and button GPIO20; no boiler control. Separate settings page and display schedule with alarm override. Unchanged weather pixels and overlays skip repeated LCD transfers; local API diagnostics expose draw/skip timing. No measured thermal or current improvement; Wi-Fi/CPU settings unchanged. Read-only MQTT telemetry over TLS, no commands. Software and target build/OTA tests and exact relink passed; physical checks are pending.

Manual installation from authenticated local web panel on verified ESP32-C3 4 MB with two 0x140000 app partitions: download application BIN, verify hash, select local application file in the update settings, confirm, wait for restart. Do not erase flash or disconnect power. Not a full-flash image. Existing stable/beta feeds unchanged; updater has no night channel. The separate exact relink and third-party source archives include the required objects, corresponding source and notices; modification and reverse engineering for debugging LGPL library modifications are permitted. Temperature monitoring is not independent protection.

## Контрольные суммы комплектов / kit SHA-256

- Exact relink: `1063d4b96f34c6989dca5c4eec8bc28c84328c4a881cadad63a4ec71cee33eb6`
- Third-party source: `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`
