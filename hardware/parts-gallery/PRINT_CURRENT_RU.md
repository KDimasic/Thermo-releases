# ТЕРМО V3.5 — единый актуальный список деталей для печати

**[Скачать ОДИН комплект ZIP: BASE + пробники + опции + LAB трека и трещотки](THERMO_V3_5_COMPLETE_PRINT_LAB.zip)** · [Инструкция LAB](LAB_README_RU.md) · [CAD-проверки](LAB_CHECKS.txt)

Базовая актуальная сборка H94: **6 деталей ×1**. Если испытываете оптический диск и щелчки, оставьте пять общих BASE, замените обычную trim на LAB-окантовку и добавьте LAB-диск и лепесток: **8 деталей**, не включая пробники и опции. Уже напечатанное кольцо менять не надо. Корпус V3.5, его прошивка и прежние архивы сохранены.

**LAB НЕ рабочий энкодер.** Цифровые проверки геометрии прошли, но оптопары, проводка, усилие, физическое вращение и ресурс не испытаны. Текущая прошивка этот энкодер не поддерживает. Сначала проверять без питания; в случае любого заедания снять LAB, вернуться к базовой сборке. Не смешивать H88 и H94.

| Изображение (2 ракурса, реальные STL) | Что и сколько | Точный путь внутри единого ZIP |
|---|---|---|
| [![fit_coupon_ESP_DC_V3_5_29mm.stl](images/v3_5_fit_coupon_esp_dc_v3_5_29mm_887c4fc8.jpg)](images/v3_5_fit_coupon_esp_dc_v3_5_29mm_887c4fc8.jpg) | **ПРОБА / 1**<br>Посадка ESP 29 мм, USB и шайба DC. | `FIT_COUPONS/fit_coupon_ESP_DC_V3_5_29mm.stl` |
| [![fit_coupon_DCDC_V3_5_18x12mm.stl](images/v3_5_fit_coupon_dcdc_v3_5_18x12mm_8144faa7.jpg)](images/v3_5_fit_coupon_dcdc_v3_5_18x12mm_8144faa7.jpg) | **ПРОБА / 1**<br>Проверка места DC/DC 18×12 мм. | `FIT_COUPONS/fit_coupon_DCDC_V3_5_18x12mm.stl` |
| [![thermo_rear_V3_5_29mm_18x12.stl](images/v3_5_thermo_rear_v3_5_29mm_18x12_abab73e5.jpg)](images/v3_5_thermo_rear_v3_5_29mm_18x12_abab73e5.jpg) | **БАЗА / 1**<br>Актуальный задник V3.5, после пробников. | `BASE/thermo_rear_V3_5_29mm_18x12.stl` |
| [![panel_service_V3_2_P44_H94.stl](images/v3_5_panel_service_v3_2_p44_h94_5637aacc.jpg)](images/v3_5_panel_service_v3_2_p44_h94_5637aacc.jpg) | **БАЗА / 1**<br>Лицевая панель H94. | `BASE/panel_service_V3_2_P44_H94.stl` |
| [![ring_service.stl](images/v3_5_ring_service_d9d29db2.jpg)](images/v3_5_ring_service_d9d29db2.jpg) | **БАЗА / 1**<br>Поворотное кольцо. Уже напечатанное не менять; совместимо с LAB. | `BASE/ring_service.stl` |
| [![retainer_V3_1_R44p5.stl](images/v3_5_retainer_v3_1_r44p5_222b42e5.jpg)](images/v3_5_retainer_v3_1_r44p5_222b42e5.jpg) | **БАЗА / 1**<br>Внутренний стопор кольца, 3 винта M2. | `BASE/retainer_V3_1_R44p5.stl` |
| [![carrier_gc9a01_demo.stl](images/v3_5_carrier_gc9a01_demo_d6ae65f9.jpg)](images/v3_5_carrier_gc9a01_demo_d6ae65f9.jpg) | **БАЗА / 1**<br>Держатель GC9A01; штатный. | `BASE/carrier_gc9a01_demo.stl` |
| [![trim_V3_2_H23p2.stl](images/v3_5_trim_v3_2_h23p2_713f5d6c.jpg)](images/v3_5_trim_v3_2_h23p2_713f5d6c.jpg) | **БАЗА / АЛЬТЕРНАТИВА / 1**<br>Обычная неподвижная окантовка. Если собираете LAB, вместо неё печатайте LAB-окантовку ниже. | `BASE/trim_V3_2_H23p2.stl` |
| [![track_V3_5_LAB.stl](images/track_V3_5_LAB.jpg)](images/track_V3_5_LAB.jpg) | **LAB / 1**<br>Оптическая дорожка + 24 выемки под щелчки. Три потайных винта M2, головки заподлицо. | `LAB_ENCODER/track_V3_5_LAB.stl` |
| [![trim_V3_5_detent_LAB.stl](images/trim_V3_5_detent_LAB.jpg)](images/trim_V3_5_detent_LAB.jpg) | **LAB / ВМЕСТО trim / 1**<br>Сменная окантовка с двумя стойками для лепестка. Не печатать одновременно с обычной trim для одного корпуса. | `LAB_ENCODER/trim_V3_5_detent_LAB.stl` |
| [![detent_V3_5_LAB.stl](images/detent_V3_5_LAB.jpg)](images/detent_V3_5_LAB.jpg) | **LAB / 1**<br>Трещотка: упругий лепесток со ступенькой, подходит только к LAB-окантовке. PETG, испытание без питания. | `LAB_ENCODER/detent_V3_5_LAB.stl` |
| [![marks.stl](images/v3_5_marks_31a5680b.jpg)](images/v3_5_marks_31a5680b.jpg) | **ДЕКОР / 1 файл (48 тел)**<br>Декоративная шкала, цвета вместе с ring_service как части одного объекта. | `OPTIONAL/marks.stl` |
| [![button.stl](images/v3_5_button_08396b8d.jpg)](images/v3_5_button_08396b8d.jpg) | **ОПЦИЯ / 1**<br>Толкатель боковой кнопки. | `OPTIONAL/button.stl` |
| [![button_bracket.stl](images/v3_5_button_bracket_7b6de0a7.jpg)](images/v3_5_button_bracket_7b6de0a7.jpg) | **ОПЦИЯ / 1**<br>Кронштейн под фактическую кнопку. | `OPTIONAL/button_bracket.stl` |
| [![thermo_adapter.stl](images/v3_5_thermo_adapter_e75f6dfb.jpg)](images/v3_5_thermo_adapter_e75f6dfb.jpg) | **СТОП / НЕ ПЕЧАТАТЬ / 0**<br>Ответная часть крепления; старая нулевая грань, нужна отдельная проверка. | `HOLD_WALL_NOT_VALIDATED/thermo_adapter.stl` |
| [![thermo_wall_plate.stl](images/v3_5_thermo_wall_plate_69cbaf0a.jpg)](images/v3_5_thermo_wall_plate_69cbaf0a.jpg) | **СТОП / НЕ ПЕЧАТАТЬ / 0**<br>Настенная пластина; старая нулевая грань, нужна отдельная проверка прочности. | `HOLD_WALL_NOT_VALIDATED/thermo_wall_plate.stl` |
| [![thermo_spacer.stl](images/v3_5_thermo_spacer_aeeeae4a.jpg)](images/v3_5_thermo_spacer_aeeeae4a.jpg) | **СТОП / НЕ ПЕЧАТАТЬ / 0**<br>Проставка; только после проверки полного стенового узла. | `HOLD_WALL_NOT_VALIDATED/thermo_spacer.stl` |
| [![track.stl](images/v3_track_f5aef346.jpg)](images/v3_track_f5aef346.jpg) | **НЕ ПЕЧАТАТЬ / 0**<br>Старый оптический диск V3, 8 нулевых граней. Заменён новым LAB-диском с потаями. | Не входит в единый ZIP; [исторический каталог V3](../V3/PARTS_RU.md) / [V3.4](../V3.4/PARTS_RU.md) |
| [![detent.stl](images/v3_detent_d86b4b4b.jpg)](images/v3_detent_d86b4b4b.jpg) | **НЕ ПЕЧАТАТЬ / 0**<br>Старый лепесток V3: монтажных стоек нет в обычном носителе V3.5. Только новая LAB-пара. | Не входит в единый ZIP; [исторический каталог V3](../V3/PARTS_RU.md) / [V3.4](../V3.4/PARTS_RU.md) |
| [![thermo_rear_V3_4_Wired.stl](images/v3_5_thermo_rear_v3_4_wired_3e7c0e89.jpg)](images/v3_5_thermo_rear_v3_4_wired_3e7c0e89.jpg) | **НЕ ПЕЧАТАТЬ / 0**<br>Старый CAD-референс V3.4. Для текущей сборки не печатать. | Не входит в единый ZIP; [исторический каталог V3](../V3/PARTS_RU.md) / [V3.4](../V3.4/PARTS_RU.md) |

### Важно для сборки LAB
- Печатать новый диск непрозрачным пластиком. Три потайных M2×4, отверстия на R24 с шагом 120°; головка Ø≤3,8 мм и выступ ≤0,1 мм, обычная выступающая не подходит. Длину проверить по фактической печати.
- Два низкопрофильных M2×4 для лепестка: Ø головы ≤3,8, высота ≤1,5 мм. PETG, не жёсткий хрупкий пластик. Не зажимать и не принуждать вращение.
- Проверить 360° сначала без лепестка, потом с ним; 24 оптические прорези и 24 внутренние выемки. Держать фактические хвост/винты/проводку LCD вне swept объёма. Реальный датчик и прошивка не проверены.

### Прочее (не STL)
Четыре наружных M3, четыре M3 носителя, три M2 стопора, два M2 дисплея с шайбами/гайками, два M2.5 окантовки с гайками, нейлоновые стяжки. Длины подбирать по реальной сборке. Внешний изолированный 12 В, 12→3,3 В регулятор для логики и отдельная 12 В ветвь зуммера; старая схема 12→5 В в PDF V3.4 устарела. Прибор не управляет котлом и не заменяет штатную защиту.

[Все исторические каталоги](README.md) · [V3.5 исходный архив и инструкция](../V3.5/README_RU.md)
