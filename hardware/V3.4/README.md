# THERMO V3.4 mechanical nightly / корпус V3.4

[Каталог всех STL с изображениями и назначением](PARTS_RU.md) — реальные 3D-модели в двух ракурсах.

**Digital mechanical prototype only. / Только цифровой механический прототип.**

- [STL package](THERMO_V3_4_STL.zip): new rear and fit coupon in STL/, compatible H94 front, retainer, ring and optional wall mount in source/. No obsolete rear part included.
- [Fit coupon](fit_coupon_ESP_DC.stl) first: measure actual Super Mini clone, USB plug, DC jack, converter, tolerances. The 5.5×2.5 mm connector is not 5.5×2.1 mm.
- [Illustrated assembly guide (RU)](THERMO_V3_4_Assembly_RU.pdf) includes V3.2 display fit and V3.3 wall mount appendices. The power module envelope is illustrative only; its physical dimensions are unconfirmed. Current plan is a verified 12→3.3 V regulator feeding logic and separate 12 V active sounder branch via low-side MOSFET. The older 12→5 V depiction is NOT the current wiring instruction. Never connect 12 V to logic or simultaneously power by USB and an external supply without verified isolation.
- Nominal CAD checks: 14 CSG pairs (12 empty, 2 zero-volume contacts), 41 wire/tie paths clear in the digital model. Physical fit, load, RF, thermal and electrical tests pending.
- No boiler control or certified safety function. No mains inside the housing. Keep away from hot surfaces.

Сначала пробник, измерить реальные детали. Не использовать как защиту котла. Не печатать устаревшие H88/V3 задние части вместе с этой ревизией. Монтаж только при отключённом питании. Условные элементы в PDF не являются готовой принципиальной схемой.

![CAD exploded view](exploded.jpg)
