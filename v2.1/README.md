# Thermo DEMO v2.1 beta

**Тестовая версия — не использовать как систему безопасности или управления котлом.**

- Исправлена геометрия погодной диорамы: весь нижний план состоит из настоящих пиксельных строк, без вертикального растяжения последней строки.
- Луна располагается в просвете неба. Восемь приблизительных фаз вычисляются по синхронизированному UTC, эффекты видимости зависят от времени и облачности. Это не астрономические эфемериды. Шесть звёзд приглушены, особенно при полнолунии.
- Уточнена осенняя палитра; сохранены размер объектов, сезонные цвета и погодные эффекты.
- Сохранены 16 обычных синтетических погодных сцен, ориентация дисплея, визуальная тревога, настройки, авторизация, ручное и удалённое OTA. Температура трубы — **DEMO**, не реальное измерение.
- Модельная погода включается пользователем; [условия Open-Meteo](https://open-meteo.com/en/terms), [лицензия и атрибуция данных](https://open-meteo.com/en/license).
- Целевая сборка ESP32-C3, программные тесты и CI прошли успешно. Физическая проверка новой версии ещё не проведена. Стабильного выпуска пока нет.

Обновление из 2.0 beta: администратор → Обновления → тестовый канал → Проверить обновления → подтвердить BETA. Не отключайте питание во время записи.

## English

**Beta test release, not a safety device or boiler controller.** Corrected weather-diorama geometry eliminates the stretched bottom row. Eight approximate lunar phases for clear nights are derived from synchronized UTC, not astronomical ephemerides; the moon appears in the sky gap, with six subdued stars. Refined autumn colors retain the original geometry. Existing 16 synthetic weather scenes, LCD rotation, alarms, authentication and OTA are preserved. Pipe temperature is simulated; model weather is opt-in and subject to [Open-Meteo terms](https://open-meteo.com/en/terms) and [data attribution](https://open-meteo.com/en/license). Target build, software regression tests and CI passed; physical testing of this release remains outstanding. No stable release yet.

From 2.0 beta: administrator → Updates → test channel → check → confirm BETA. Keep the device powered during the update.

## Application image

- ESP32-C3, 1,165,792 bytes
- SHA-256: `5af4520e93fd7c0b5e36ad7ef150462f41e00bb0a56b34f67878f117087eb509`
- Program storage: 85%; static RAM: 15%.
- [BIN](Thermo_DEMO_v2_1_application.bin) · [Test channel manifest](../manifest.json)
- [Seasonal visual examples](../visual-previews/README.md)

Third-party components retain their respective licensing terms; original project materials do not replace them.

## Сторонние лицензии и перелинковка / Third-party licensing and relinking

[Сторонние исходники, лицензии и инструкция / source, notices and instructions](../licenses/README.md) · [Комплект объектов v2.1 / relink materials](../licenses/Thermo_v2.1_Historical_Relink.zip). Проверены загружаемые сегменты: различается только встроенный ELF SHA-256, полный BIN не идентичен. Оригинальный исторический BIN сохранён без изменений.
