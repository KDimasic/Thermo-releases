# Thermo 2.3.8-night · один основной датчик и поиск LCD

**Тестовая сборка Night, не Stable и не средство защиты или управления котлом.**

- Один DS18B20 на подаче достаточен для мониторинга. Обратка необязательна; если не назначена, обратка и ΔT показываются `--`/null. Если ранее назначенная обратка неисправна, подача остаётся доступной, ошибка отдельно обозначается; превышение порога подачи вызывает alarm. При отказе подачи — fault. Локальная тревога не зависит от интернета.
- Зелёно-коричневая дневная палитра 2.3.7-night сохранена. В 2.3.8 уменьшено лишнее форматирование IP; добавлена локальная диагностика времени выполнения для администратора. Снижение температуры ESP не измерено.

## Поиск дисплея (добавление LCD-search)

Только стенд: отключите датчики, зуммер, 12 В и другие цепи. USB-питание, логика LCD 3,3 В, GND общий; GPIO2–6 должны быть пятью входами LCD. Администратор → настройки → Дисплей → Поиск дисплея. Подтвердите безопасное подключение. Допускается нормальный DEMO или REAL без назначенного датчика; активная тревога DEMO, реальные назначенные датчики, обновление или смена сети блокируют поиск. 120 вариантов, 1 с после кадра, RGB и номер на LCD, соответствие пинов в браузере. Пауза/Стоп/проверка номера. Сохранение только после ручного подтверждения видимого правильного варианта. Поиск завершается через 8 минут или ранее и восстанавливает прежнюю распиновку, если не сохранена новая. Никакой автоматической проверки без MISO. Физические проверки впереди.

**Ревизия LCD-search внутри 2.3.8-night** заменяет прежнюю по просьбе владельца; [предыдущая ревизия сохранена](previous-before-lcd-search/README.md). Если прежняя 2.3.8 уже установлена, одинаковый номер не предложит обновление через Night: нужен ручной переход с проверенной платой. Версия 2.3.7 распознает 2.3.8.

## Установка
На безопасном стенде: 2.3.7-night или более ранняя Night с поддержкой канала → настройки → обновления → Night → проверить GitHub → 2.3.8-night → введите NIGHT → отдельное подтверждение. **Если прибор в состоянии fault/alarm, сетевое обновление запрещено**: потребуется ручная USB-прошивка после проверки соответствия платы и расположения разделов. Версии ≤2.3.4-night не знают Night; диагностическая сборка с непарсируемой версией также требует ручного перехода. Не отключать питание, не стирать весь Flash. Этот BIN — только приложение, не полный комплект пустой платы. Сохраните настройки. Реальные датчики, сеть и OTA на железе не испытаны.

После перехода: настройки администратора → датчики → REAL → найти DS18B20 → назначить его подачей → обратку оставить пустой. При снятии ранее назначенной обратки подтвердить явный переход. Старый релиз 2.3.7-night сохранён, Beta/Stable без изменений. Никакого автоматического обновления.

- [BIN](Thermo_2_3_8-night_application.bin), 1296256 байт; OTA 1 310 720, запас 14 464 байт.
- SHA-256 `11c1f8259f1da5b2ffe084ffaea1b05c330cbc8880de723a0e46f82d40727f6a`.
- [Night endpoint](../night/manifest.json) · [Информационный manifest](manifest.json).
- [Exact relink](Thermo_2_3_8-night_Exact_Relink.zip), SHA-256 `1063e5e5df436d6bd99dd9c7e17fcaf60127d29aeb7876f610f1bd040a12bd3a`.
- [Сторонние источники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip), SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`; все 1150 файлов соответствующего набора совпали побайтно. LGPL-компоненты можно изменять и выполнять обратную разработку для отладки таких изменений согласно соответствующим лицензиям. Оригинальные исходники приложения не публикуются.

## Проверки
C++ host, Chromium, ESP32-C3, OTA header/partition/size и точная перелинковка PASS. Два независимых CI BIN совпали по SHA. Проверены 120 уникальных распиновок, NVS и защитные ограничения, одиночный датчик, двойной режим, отказ обратки, ошибка/перегрев подачи, старыми Night версиями распознаётся 2.3.8. Физические испытания впереди.

## English
Updated LCD-search revision: admin bench-only search of 120 permutations of GPIO2–6, manual save and timeout; previous 2.3.8 revision archived. Same version requires manual reinstallation if already present. Experimental manual Night release, not stable or a safety system. A single supply DS18B20 is sufficient; the optional return and delta are null when absent. A configured return fault remains visible without disabling primary monitoring; primary overheat alarms remain. Retains daylight palette and runtime diagnostics. Select Night and explicitly confirm NIGHT from an older compatible version; alarm/fault blocks network installation. Application BIN only, no automatic update. Software, Chromium, target build, OTA bounds and exact relink passed; physical checks pending. Stable/Beta and 2.3.7-night unchanged. Matching third-party sources and LGPL relink kit linked above.
