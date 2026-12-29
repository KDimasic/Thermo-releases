# Thermo 2.3.5-night · отдельный Night канал / manual Night channel

**Экспериментальная сборка, не stable и не средство защиты/управления котлом.** Это ручное обновление, которое прибор сам скачивает с GitHub только после команды пользователя. Фоновых проверок и автоустановки нет.

## Первый переход

Версии 2.3.4-night и раньше знали только Stable/Beta. Новый Night endpoint они увидеть не могут. Поэтому **один раз** скачайте [BIN приложения](Thermo_2_3_5-night_application.bin) и вручную установите через локальную веб-панель: шестерёнка → обновление прошивки → выбрать файл → подтвердить. Убедитесь, что аппарат — ESP32-C3 с Flash 4 МБ и app0/app1 по 0x140000. Это не полный образ для пустой платы; не стирайте Flash. Не отключайте питание до перезапуска. Использовать на безопасном стенде.

## Следующие обновления

1. Администратор → настройки → обновление прошивки по Wi-Fi → **Ночной / Night**.
2. Нажмите «Проверить обновления». При наличии новой версии прибор покажет номер, размер и SHA-256. Если установлена актуальная 2.3.5-night, отобразится «Новой версии нет. На сервере: 2.3.5-night».
3. Когда доступна версия с большим числовым номером, введите **NIGHT** заглавными буквами → «Установить ночную версию» → подтвердите диалог.
4. Прибор самостоятельно скачает BIN с GitHub по HTTPS, проверит длину, размер раздела, заголовок ESP32-C3, SHA-256 и повторно полученный манифест. Не отключайте питание; после перезапуска сверите версию.

Отдельный [Night manifest](../night/manifest.json), прежние Beta 2.2 и Stable без изменений. Никакой подмены каналов, отката или обновления на тот же числовой номер. Старый файл локального обновления доступен для recovery отдельно.

При тревоге или ошибке датчика установка с GitHub отклоняется; при обнаружении тревоги в ходе передачи незавершённое обновление отменяется. Во время сетевых чтений обслуживаются датчики/модель/кнопка и зуммер. TLS-соединение и Flash остаются потенциально блокирующими: не считать устройство независимой системой защиты и не обновлять во время опасного нагрева. При активном alarm/fault и включённом MQTT проверка версии откладывается. Реальная загрузка/отмена/rollback на устройстве ещё не испытана. Wi-Fi scan 2.3.3-night и исправленная плашка 2.3.4-night сохранены.

## Проверка и файлы

- [BIN приложения](Thermo_2_3_5-night_application.bin), 1 272 016 байт.
- SHA-256: `6309a9220737b327a1359986f963cd5fbd29e01952a35b5b47e34401dc7cd121`
- [Информационный манифест ручной сборки](manifest.json). Реальный endpoint — отдельный [Night manifest](../night/manifest.json).
- [Комплект точной перелинковки](Thermo_2_3_5-night_Exact_Relink.zip) — SHA-256 `2d454a05d7cd513123aa916e2265828de6a974a422fbc0521a8fed1537d25c05`.
- [Соответствующие сторонние исходники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip); 1 150 соответствующих файлов побайтно совпадают, SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`.

Host-тесты парсера/безопасности каналов, реальный Chromium UI с синтетическим API (проверка/подтверждение, alarm/fault, смена канала, отказ/разрешение), 107 проверок разметки, компиляция ESP32-C3, OTA заголовок и точная перелинковка пройдены. Физического OTA не было. Для LGPL-компонентов действуют их лицензии, разрешены модификации и реверс-инжиниринг для отладки этих изменений; оригинальные исходники приложения не публикуются.

## English

**Experimental manual Night build, not stable or a safety/boiler control system.** Earlier firmware cannot discover the new separate Night endpoint. Install this application BIN once through the authenticated local web updater (known ESP32-C3 4 MB, two 0x140000 app partitions; no erase). After that select Settings → Firmware updates → Night → Check for updates. A strictly newer version can be downloaded directly from GitHub after typing NIGHT and confirming the installation dialog. No background checks or automatic installation. Current 2.3.5-night correctly shows no newer version until a future verified Night release is published. Stable/Beta channels remain unchanged.

Verified local admin/CSRF, exact channel/HTTPS URL, chip, partition/size, SHA-256 and one-time session-bound offer with revalidation. GitHub installation is rejected for alarm/fault; observed alarms during transfer abort before committing the application. Sensor/model/alert processing is serviced between network reads; TLS/flash operations may still block briefly. Real device/radio/OTA/rollback trials remain outstanding. Local application-file recovery remains. Host, real Chromium UI (mock local API), target/OTA checks and exact relink passed. Matching third-party source and notices supplied in linked previous source archive, all 1,150 files match.
