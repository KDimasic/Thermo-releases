# Thermo 2.3.3-night · ручная ночная сборка / manual nightly

**Не stable. Не средство защиты, не контроллер котла.** Физического испытания новой версии нет; только контролируемый тест.

## Что нового
- В настройках Wi-Fi локальный администратор может найти доступные сети 2,4 ГГц. До 16 записей, SSID · RSSI dBm · тип защиты; одинаковые SSID с одинаковой защитой объединяются, сильнейшие первыми.
- Выбор сети заполняет поле SSID. Пароль вводится вручную; подключение выполняется только по отдельной кнопке «Подключить». Скрытые сети — ручной ввод. Старые сохранённые параметры заменяются лишь после успешного получения IP.
- Асинхронный пассивный поиск по запросу, повтор не чаще 30 сек, данные в RAM на 60 сек. Не выключает AP+STA; на общей радиочастоте возможна кратковременная задержка Wi-Fi/MQTT. При неудаче/занятости — сообщение и возможность повтора. Поиск не разрешён наблюдателю или оператору; нет удалённых MQTT-команд, хранения паролей/BSSID или журнала найденных имён.
- Показания, локальная тревога и обработка истории остаются активными. Реальное поведение WLAN/MQTT и тревоги при сканировании ещё требует проверки. Функции предыдущей 2.3.2-night сохранены.

## Как обновить и найти сеть
Для ESP32-C3 с 4 МБ Flash и app0/app1 по 0x140000. Скачайте именно BIN приложения, сверьте SHA-256. В локальной веб-панели под администратором: настройки → обновление → выбрать локальный файл → подтвердить. Не стирайте Flash и не отключайте питание. Для пустой платы нужен отдельный полный загрузочный комплект.

После перезапуска: шестерёнка → «Подключение к Wi-Fi 2,4 ГГц» → «Найти сети Wi-Fi» → выбрать → ввести пароль → «Подключить». Если связь временно ухудшается, дождитесь результата или попробуйте снова спустя 30 сек. Ручной ввод SSID доступен независимо от поиска.

- [BIN приложения](Thermo_2_3_3-night_application.bin), 1 267 968 байт.
- SHA-256: `fca33323ea9140d47d828bd581443445573056523159ba26d30ea11a1693cf21`
- [Манифест ручной сборки](manifest.json), не OTA-канал.
- [Комплект точной перелинковки](Thermo_2_3_3-night_Exact_Relink.zip) — SHA-256 `093ffdaaf514e6cf1c995c7781d43afaa8df86b740f922456d8e066805a42c1e`.
- [Соответствующие сторонние исходники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip) — все 1 150 файлов нового комплекта побайтно совпадают с опубликованными. SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`.

Программные тесты, компиляция ESP32-C3, проверки app-заголовка/размера OTA и точная перелинковка прошли. Приложение при перелинковке совпало с оригиналом побайтно. Для сторонних LGPL-компонентов действуют их лицензии, разрешены модификации и реверс-инжиниринг для отладки этих изменений. Исходники оригинального приложения не публикуются. Канал beta остаётся 2.2; night только вручную, автоматического обновления нет.

## English

**Manual test build only, not stable or a safety/boiler control system.** Explicit local admin discovery of 2.4 GHz networks. Up to 16 SSID/security pairs, sorted by RSSI; select a name to populate the SSID field, then type the password and confirm connection separately. Manual entry remains possible. Passive asynchronous scan, 30-second cooldown, 60-second RAM cache. No BSSID/password logging and no remote commands. Shared radio traffic may pause briefly; AP+STA stays configured. Local measurements, alarm and history continue; physical radio/MQTT/alarm testing remains outstanding.

Update manually on known ESP32-C3 4 MB hardware with two 0x140000 app partitions: verify the application BIN SHA-256; choose the local firmware in authenticated web settings and confirm. Do not erase flash or disconnect power. This is not a full-flash image. Stable/beta feeds remain unchanged. After restart open Settings → Wi-Fi → Find Wi-Fi networks. Software, target and OTA checks and exact relink passed. The matching third-party sources and notices are supplied in the linked previous source archive; all 1,150 corresponding files match. Third-party licenses remain applicable independently. No private application source is included.
