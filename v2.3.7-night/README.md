# Thermo 2.3.7-night · дневная палитра

**Экспериментальная Night-сборка, не Stable и не средство защиты/управления котлом.**

Поздняя осень и бесснежная зима днём: зелёно-коричневый дальний лес, две небольшие ели, немного теплее зимняя земля. В снежной зиме — приглушённый зелёный оттенок отдельных участков дальнего леса, снег и его маска не менялись. Все ночные сцены, остальные сезоны и нейтральная погода сохранены. Функции датчиков, тревоги, MQTT, Wi-Fi и первого входа не изменены.

## Обновление

На 2.3.5-night или новее: настройки → обновления → Night → проверить GitHub → 2.3.7-night → введите **NIGHT** → подтвердите установку. Автоматической установки нет. При тревоге или ошибке датчика сетевое обновление блокируется. Версии ≤2.3.4-night не знают этот канал: одно локальное обновление application BIN на безопасном стенде. Учитывайте текущую конфигурацию и резервную копию. Не отключайте питание, не стирайте Flash; это application BIN, а не полный комплект первой прошивки пустой платы. Старые Stable и Beta не менялись. [Порядок первого входа](../v2.3.6-night/README.md).

- [BIN приложения](Thermo_2_3_7-night_application.bin), 1 285 104 байт; окно OTA 1 310 720, запас 25 616 байт.
- SHA-256 `d5753b339671dc4ab0479d4c970c80b89fcbee5dca43dacba1730797568c97c7`.
- [Night endpoint](../night/manifest.json) · [Информационный manual-night manifest](manifest.json).
- [Точная перелинковка](Thermo_2_3_7-night_Exact_Relink.zip), SHA-256 `af59a0d11bc42a3620ac466ba56b681109e2bbea000ce65ed5e70cd14f16946c`.
- [Соответствующие сторонние исходники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip), SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`; все 1150 файлов из CI архивов совпали побайтно с публичным пакетом, в нём также содержится upstream LICENSE.md. Разрешено изменение и обратная разработка для отладки собственных изменений LGPL-компонентов, действуют соответствующие отдельные лицензии. Оригинальные исходники приложения не публикуются.

## Проверки

C++/web pixel-for-pixel, 336 целевых бесснежных и 288 снежных дневных кадров, 5136 нецелевых кадров и маска снега совпадают с 2.3.6-night. Host, Chromium (локальные тестовые API), целевая ESP32-C3 сборка, OTA header/size, проверки тревог и точная перелинковка успешно завершены; независимые BIN совпали. Физические LCD/Wi-Fi/NVS/MQTT, реальные измерения и сетевое OTA не испытаны.

## English

Experimental manual Night release, not stable or a safety system. The daylight late-autumn and snowless-winter scene has a warmer green/brown woodland and two tiny firs. Snowy winter daylight gets a subtle muted evergreen accent in existing distant forest pixels, with the snow mask intact. Night scenes and other seasons are unchanged. Existing sensor, alarm and authentication behavior is preserved. From 2.3.5-night select Night, check GitHub, type NIGHT and confirm. No automatic installation; installation blocked on alarm/fault. Software/Chromium/target and exact relink checks passed; physical checks pending. Matching third-party source and LGPL relink kit linked above.
