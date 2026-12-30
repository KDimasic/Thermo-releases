# Thermo DEMO v1.9 beta

**Тестовый релиз / Test release. Не рекомендуется к установке вне контролируемой проверки / Not recommended outside controlled testing.**

- Перегрев: немедленный красный экран, затем чередование красный/янтарный каждые 1000 мс. ACK не скрывает визуальную тревогу; обрыв статичен. / Overheating: immediate red screen followed by red/amber change every second. ACK does not hide the visual alert; sensor fault is static.
- Короткий обратимый переход Труба/Погода (~320 мс); тревога немедленно отменяет анимацию. / Short reversible meter/weather transition (~320 ms); an alert immediately cancels the animation.
- 16 синтетических сцен по 4 секунды в режиме «ДЕМО ПОГОДА», start/next/stop, отдельно от реальной погоды. / Sixteen synthetic weather scenes at four seconds each, explicit DEMO label and start/next/stop, separate from real weather data.
- Три осенние стадии, листопад, календарный пиксельный персонаж; корректное южное полушарие и очистка устаревших погодных данных при смене места. / Three autumn stages, falling leaves, calendar pixel character, southern hemisphere seasons and stale location-data invalidation.
- Weather source: [Open-Meteo](https://open-meteo.com/) (noncommercial prototype), optional consent-based approximate IP location via [IPWhois](https://ipwhois.io/).
- v1.8: выбрать Beta, проверить обновления, ввести BETA и подтвердить. / v1.8: select Beta, check for updates, enter BETA and explicitly confirm.

## Демонстрация диорам / Weather demo carousel

![Шесть из шестнадцати синтетических сцен v1.9 beta: весна, лето, три стадии осени и зима / Six of sixteen v1.9 beta synthetic scenes](weather-examples.png)

Программный рендер штатной графики v1.9, примеры её демонстрационного режима. Все значения условные; на экране есть явные метки DEMO. / Software rendering of actual v1.9 graphics, sampled from the 16-scene demo carousel. All values are synthetic and explicitly marked as DEMO.

[Application BIN](Thermo_DEMO_v1_9_application.bin) · [Manifest](../manifest.json)

No automatic installation, no gas control. Pipe temperatures and demo carousel values are simulated. Physical display timing and alarm/animation behavior require controlled testing; not a safety device. SHA-256 verifies integrity, not an independent developer signature.

## Сторонние лицензии и перелинковка / Third-party licensing and relinking

[Сторонние исходники, лицензии и инструкция / source, notices and instructions](../licenses/README.md) · [Комплект объектов v1.9 / relink materials](../licenses/Thermo_v1.9_Historical_Relink.zip). Проверены загружаемые сегменты: различается только встроенный ELF SHA-256, полный BIN не идентичен. Оригинальный исторический BIN сохранён без изменений.
