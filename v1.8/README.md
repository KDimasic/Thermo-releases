# Thermo DEMO v1.8 beta

**Тестовый релиз / Test release. Не рекомендуется к установке вне контролируемой проверки / Not recommended outside controlled testing.**

- Оригинальная пиксельная диорама, четыре сезонных пейзажа, день/сумерки/ночь, дуга солнца, облачность, дождь, снег, туман и гроза; покров снега зависит от модельной глубины. / Original pixel diorama with four seasonal landscapes, daylight/twilight/night, sun trajectory, clouds, rain, snow, fog and thunderstorms; snow cover depends on modeled snow depth.
- Погодная информация: [Open-Meteo](https://open-meteo.com/) (модельные данные, некоммерческий прототип). Приблизительное IP-местоположение — [IPWhois](https://ipwhois.io/) только при явном согласии, либо ручные координаты. / Weather source: Open-Meteo (modeled data; noncommercial prototype); optional approximate IP location only with consent, or manual coordinates. Weather off by default.
- Температура трубы DEMO остаётся на экране; тревога или fault немедленно возвращает основной экран. / Pipe temperature is simulated; alarms and sensor fault force the main screen.
- v1.7: выбрать канал Beta, проверить релиз, ввести BETA и подтвердить. / v1.7: select Beta, check for updates, enter BETA and explicitly confirm.

## Погодные диорамы / Weather dioramas

![Три примера экрана v1.8 beta — лето, осенний дождь, зимний снег ночью / Three examples from the v1.8 beta display](weather-examples.png)

Программный рендер штатной графики v1.8 на 240×240 пикселях, увеличен без сглаживания; значения условные. / Software rendering of actual v1.8 graphics at 240×240, enlarged with nearest-neighbor scaling; all values are synthetic.

[Application BIN](Thermo_DEMO_v1_8_application.bin) · [Manifest](../manifest.json)

No automatic installation, no gas control. All pipe temperatures are simulated. Physical weather/TLS/LCD operation is pending controlled testing; not a safety device. SHA-256 verifies integrity, not an independent developer signature.
