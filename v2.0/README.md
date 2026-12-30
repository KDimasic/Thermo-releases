# Thermo DEMO v2.0 beta

**Тестовая версия — не для эксплуатации как система безопасности.**

- Настройка физического поворота дисплея 0°, 90°, 180° или 270° в меню администратора. Сохраняется после перезагрузки; веб-экран остаётся читаемым.
- Облако отделено от кроны дерева. Весной без снега появляются цветы, летом — палисадник и цветы в траве.
- Позднеосенние грабли у стены. Синтетический демо-режим сохраняется; события, требующие достоверной истории осадков, пока не реализованы.
- Сохранены предупреждения, приоритет тревоги, погодные настройки, авторизация, ручное и удалённое OTA.
- Данные температуры трубы — **DEMO**, не измерение. Погода Open-Meteo включается пользователем, [условия сервиса](https://open-meteo.com/en/terms), [лицензия и атрибуция данных](https://open-meteo.com/en/license).
- На ESP32-C3 собрана и проверена программно; физическая проверка ещё не проведена. Стабильного выпуска пока нет.

Для перехода из 1.9 beta: администратор → Обновления → тестовый канал → проверить → подтвердить BETA. Не отключайте питание в ходе записи. Не запускайте обновление на другой плате.

## English

**Beta test release, not a safety device.** Persistent physical LCD rotation (0°, 90°, 180°, 270°); upright web mirror; separated cloud and tree; snow-free spring flowers, summer flower bed and grass flowers; late-autumn rake. Synthetic weather carousel remains available. Weather-history-dependent events are deferred. Existing alerts, authorization and manual/remote OTA are preserved. Pipe temperatures are simulated; weather is opt-in and subject to [Open-Meteo terms](https://open-meteo.com/en/terms) and [data attribution](https://open-meteo.com/en/license). ESP32-C3 target build and software tests passed; physical hardware testing remains outstanding. No stable release yet.

From 1.9 beta: administrator → Updates → test channel → check → confirm BETA. Keep the device powered while the update is written.

## Application image

- ESP32-C3, 1,157,392 bytes
- SHA-256: `b346992586bb51f24b320817ab6fe69fb43cb8fcdd009bace3168513260942e5`
- Program storage: 84%; static RAM: 15%.
- [BIN](Thermo_DEMO_v2_0_application.bin) · [Test channel manifest](../manifest.json)

Third-party components retain their own licensing terms; original project materials do not replace those terms.

## Сторонние лицензии и перелинковка / Third-party licensing and relinking

[Сторонние исходники, лицензии и инструкция / source, notices and instructions](../licenses/README.md) · [Комплект объектов v2.0 / relink materials](../licenses/Thermo_v2.0_Historical_Relink.zip). Проверены загружаемые сегменты: различается только встроенный ELF SHA-256, полный BIN не идентичен. Оригинальный исторический BIN сохранён без изменений.
