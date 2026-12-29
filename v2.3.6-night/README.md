# Thermo 2.3.6-night · первый WEB-вход / first commissioning

**Экспериментальная сборка, не stable и не средство защиты/управления котлом.** Аппаратной проверки нового сценария не было; только стендовая и программная проверка.

## Что изменилось

Только у совершенно нового, не настроенного устройства (пустая NVS):
1. Подключитесь к индивидуальной сети Thermo-DEMO-XXXX по ключу или QR с физического LCD. На новом приборе уникальный случайный WPA2 ключ 16 символов. **ThermoSetup не пароль Wi-Fi.**
2. Откройте http://192.168.4.1. Первый WEB-вход: имя **thermo**, временный ключ **ThermoSetup**. В форме сразу введите собственный новый пароль администратора 14–64 ASCII символа, минимум три типа символов и восемь различных символов, не совпадающий с AP KEY и не содержащий ThermoSetup. Повторите пароль и сохраните его.
3. После подтверждённой записи войдите с новым паролем. Только теперь доступен полный интерфейс и подключение к домашней сети. Общий заводской WEB-ключ больше не действует.

Временный WEB-ключ общеизвестен: он не доказательство владения, физический доступ к уникальному KEY/QR является обязательным. Не вводите личные учётные данные по чужой Wi-Fi сети и не передавайте KEY/QR посторонним. HTTP сам по себе не шифрован; настройку выполняйте в доверенном помещении через индивидуальную WPA2 AP. Срок окна 10 минут. Если просрочено, физическая кнопка либо локальный перезапуск возобновит только незавершённую настройку с тем же индивидуальным ключом; не произойдёт сброса аккаунтов. Доступ AP-only, Host/IP/origin, автоматический CSRF nonce (не дополнительный ручной PIN), ограничение 5 неудач за 30 сек, NVS marker и проверка чтением. При ошибке NVS новый первый вход блокируется; не стирайте Flash вслепую.

**На уже настроенном приборе при OTA ничего не сбрасывается:** ваш старый индивидуальный AP KEY, логин/пароль и настройки сохранены. ThermoSetup не универсальный пароль входа. Если ранее личный пароль уже задан, продолжайте пользоваться им. Поддержка прежней миграции индивидуальных ключей сохранена.

## Как обновить

С 2.3.5-night: настройки → обновления → Night → «Проверить обновления» → 2.3.6-night → введите **NIGHT** и отдельно подтвердите установку. Прибор сам скачает проверяемый BIN с GitHub по HTTPS только после подтверждения. При тревоге/ошибке датчика установка с GitHub запрещена. Локальный BIN остаётся recovery-инструментом администратора для безопасного стенда. С более старой версии без Night требуется однократное локальное обновление.

Именно отдельный application BIN для известного ESP32-C3 4 МБ Flash с app0/app1 по 0x140000; это не полный образ пустой платы. Не отключайте питание, не стирайте Flash. Старые Stable/Beta не меняются. Автоматической установки нет.

- [BIN приложения](Thermo_2_3_6-night_application.bin), 1 284 032 байт.
- SHA-256: `cb7533c98476561af823d19a74d85d776fa1527d7378dc3f2ff0693df10f2abe`
- [Night endpoint](../night/manifest.json) · [информационный manual-night manifest](manifest.json).
- [Точная перелинковка](Thermo_2_3_6-night_Exact_Relink.zip), SHA-256 `41fb44a97e509840605b1689cacd50bda7a1dae0209609a084e79a0d78da3a18`.
- [Соответствующие сторонние исходники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip); все 1 150 соответствующих файлов побайтно совпадают. SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`.

Host-тесты boot/NVS interruption, миграции/expiry/rate/strong password, route AP-only/CSRF и Chromium реальный интерфейс с синтетическим API (неверный первый ключ, обязательная смена, обычный вход только после сохранения) пройдены. Night OTA UI, Wi-Fi scan, 107 тестов разметки и целевая компиляция/OTA header также прошли. Точная перелинковка совпала по SHA. Физическая Wi-Fi/NVS/кнопка/LCD и реальная OTA не испытывались. Сторонние LGPL-компоненты допускают изменение и обратную разработку для отладки изменений; применяются соответствующие лицензии. Оригинальные исходники приложения не публикуются.

## English

**Experimental manual Night build, not stable or a safety system.** For a completely uncommissioned unit, connect to its unique WPA2 AP using the physical LCD/QR key. The initial WEB login is thermo / ThermoSetup, available only in the separate AP-only commissioning form for 10 minutes. Choose a strong distinct new administrator password immediately; no normal session or STA access until verified NVS credentials are persisted. The known factory WEB key never becomes the Wi-Fi key or permanent admin credential. An expired incomplete window may be reopened using the local physical button or a physical reboot, never resetting existing accounts. Existing AP keys, accounts and settings survive OTA unchanged.

From 2.3.5-night, select Night in settings, Check, type NIGHT and confirm. GitHub OTA is never automatic, and blocked on alarm/fault. The local application BIN remains available for safe bench recovery. Host/Chromium (mock local API), target/OTA validation and exact relink passed. Physical commissioning, NVS interruption, and on-device OTA remain untested. Matching third-party source and notices supplied in linked archive; all 1,150 corresponding files match.
