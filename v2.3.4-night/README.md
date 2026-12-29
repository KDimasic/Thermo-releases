# Thermo 2.3.4-night · ручная ночная сборка / manual nightly

**Не stable. Не средство защиты, не контроллер котла.** Только контролируемый тест. Физических испытаний новой версии не было.

## Что исправлено

Плашка состояния «Ошибка датчика» перекрывала низ кнопок «Труба» и «Погода», потому что вертикальные отступы inline-элемента выходили за пределы строки. Теперь плашка находится в отдельном контейнере нормального потока: верхний зазор 12 px, центрирование, перенос длинных надписей. Кнопки при очень узкой ширине способны перенестись на новую строку. Норма, перегрев, ошибка и отсутствие связи используют одну и ту же разметку.

Выполнены **107 проверок реального Chromium DOM**: ширины 240–1440 px, масштаб 2×, увеличенный шрифт 32 px, короткие и длинные надписи. Старое перекрытие воспроизведено: **−6,00 px**. После исправления минимальный измеренный зазор **+12,00 px**; ни одна проверенная плашка не касается кнопок. JS логики интерфейса и тревог не изменён. Поиск Wi-Fi 2,4 ГГц из 2.3.3-night сохранён.

## Как обновить
На известном ESP32-C3 с 4 МБ Flash и app0/app1 по 0x140000 скачайте BIN приложения и проверьте SHA-256. В локальной веб-панели администратора: настройки → обновление → выбрать локальный файл → подтвердить. Не стирайте Flash и не отключайте питание. Для пустой платы нужен отдельный полный загрузочный комплект.

- [BIN приложения](Thermo_2_3_4-night_application.bin), 1 268 480 байт.
- SHA-256: `b1f34de2f839864f0b784a00b80604cdb6babc04406bdbe1055ad084f404ab3b`
- [Манифест ручной сборки](manifest.json), не OTA-канал.
- [Комплект точной перелинковки](Thermo_2_3_4-night_Exact_Relink.zip) — SHA-256 `4d92698b278c9735f41e70b40dd3bea751079f8f4ba972a5cbc28c5ea7a21425`.
- [Соответствующие сторонние исходники и лицензии](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip) — все 1 150 соответствующих файлов нового комплекта побайтно совпадают с опубликованными. SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`.

Программные, Chromium и OTA проверки, компиляция ESP32-C3 и точная перелинковка пройдены. Физическая проверка прибора, радиосвязи и тревоги ещё предстоит. Для сторонних LGPL-компонентов действуют их лицензии; разрешены модификации и реверс-инжиниринг для отладки этих изменений. Исходники оригинального приложения не публикуются. Канал beta остаётся 2.2, night только вручную.

## English

**Manual test build only, not stable or a boiler safety system.** The status pill previously painted outside its inline line box over the Pipe / Weather controls. A separate normal-flow container now reserves its full height, includes a 12 px top gap, and wraps long text. Real Chromium DOM layout checks: 107 cases across widths 240–1440 px, 2× zoom, 32 px text and all normal/alarm/fault/offline labels. Old measured gap −6 px; after patch minimum +12 px. The Wi-Fi scan and alarm JavaScript remain unchanged. Host, Chromium, target, OTA validation and exact relink passed. Hardware testing is pending.

Update manually on known ESP32-C3 4 MB hardware with two 0x140000 app partitions: verify application BIN SHA-256, select local firmware in authenticated web settings and confirm. Do not erase flash or disconnect power. This is not a full-flash image. Stable/beta feeds remain unchanged. Matching third-party source and licenses are supplied in the linked source archive; all 1,150 corresponding files match. 
