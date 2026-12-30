# Лицензии и перелинковка — прежние версии Thermo DEMO

🇷🇺 Русский · English below

Восстановленные материалы для семи исторических публичных BIN. Оригинальные исходники приложения Thermo и его личные настройки не публикуются. Условия оригинального проекта здесь не изменяются; права на компоненты третьих лиц сохраняются в соответствии с их лицензиями. В частности, разрешено изменение LGPL-компонента, перелинковка и обратная разработка для отладки собственных изменений в пределах соответствующей лицензии.

## Загрузки

- [Соответствующие сторонние исходники](../v2.3.2-night/Thermo_2_3_2-night_Third_Party_Source.zip) (существующий архив, SHA-256 `bb569bc1a74f5d35e87ccb255ff376b134d60d16b5190f7cf1ec21bc1b6a047d`). 1136 исходных файлов старого комплекта совпали с ним по содержимому.
- [Дополнительные файлы сборки, оригинальные лицензии и карта соответствия](Thermo_Historical_Notices_and_Build_Supplement.zip). 36 дополнительных файлов и тексты уведомлений, включая LGPL 2.1, MIT, BSD, Apache и точную лицензию ESP-MQTT. Два не относящихся к приложению бинарника bootloader/partition не включены; официальный SDK доступен у поставщика.
- [Сторонние компоненты и уведомления](THIRD_PARTY_NOTICES.md) · [Результаты повторной проверки](VERIFICATION.json).

| Версия | Комплект объектов | SHA-256 оригинального BIN | SHA-256 ZIP |
| --- | --- | --- | --- |
| [v1.5](../v1.5/) | [ZIP](Thermo_v1.5_Historical_Relink.zip) | `e98bca6aee673f8dc931224e9f06db6f408b25498f4608d8542474486db6c31b` | `3ae426a31f9769d4aa8cc56c2065fecb3a196125e1d91bf9e29a819f45a33c61` |
| [v1.7](../v1.7/) | [ZIP](Thermo_v1.7_Historical_Relink.zip) | `4a4d8c6ddd86d66615abf515f509469d771b1d513fce9ae6bf80ee1afbf2a65b` | `8f63f5a28fa8d96969fe35df6b366a1a85aea367ffd9b3671af51b52d84847b3` |
| [v1.8](../v1.8/) | [ZIP](Thermo_v1.8_Historical_Relink.zip) | `69e881b06dbf47501c20a6166755b7f46ddcda883b7255d01e9bdde3cda8e3e5` | `034f1e223d096f1d0b90cfc7506911250f87f9b94fffca2c0e31dc5f92168a27` |
| [v1.9](../v1.9/) | [ZIP](Thermo_v1.9_Historical_Relink.zip) | `5e613b33734ae54845360adc1bae732842c9e344c542ebd815802b1253c53a43` | `27244025ac4beb18be8fa4bcd1615df49f5e1507c409d8285f977e2f010272be` |
| [v2.0](../v2.0/) | [ZIP](Thermo_v2.0_Historical_Relink.zip) | `b346992586bb51f24b320817ab6fe69fb43cb8fcdd009bace3168513260942e5` | `793523a84cee3b9ec14dc559bc4fdd2ec7a9a5f5936d3e39819506043eef5b6c` |
| [v2.1](../v2.1/) | [ZIP](Thermo_v2.1_Historical_Relink.zip) | `5af4520e93fd7c0b5e36ad7ef150462f41e00bb0a56b34f67878f117087eb509` | `87ac6d5df2a857b0d39011fafdafd4dbf2885593a1535942af9d6129efb70948` |
| [v2.2](../v2.2/) | [ZIP](Thermo_v2.2_Historical_Relink.zip) | `4feae66b093643ced61de28c6c0683ea3f19520e132da3f6ec9ab1c40b303087` | `dd0974b638933e6af961c1acc8ebee772c37f33b80bafea9909cccf76545195c` |

## Как перелинковать (Linux x86_64)

1. Установите Arduino CLI и официальный ESP32 Arduino core 2.0.17: `arduino-cli core install esp32:esp32@2.0.17 --additional-urls https://espressif.github.io/arduino-esp32/package_esp32_index.json`. Использованные пакеты: ESP32 2.0.17, RISC-V GCC esp-2021r2-patch5 / 8.4.0, esptool.py 4.5.1. Проверенные SHA-256 содержатся в дополнении; доступность официальных пакетов проверена 30.12.2026.
2. Установите Python-зависимости в отдельное окружение: `python3 -m pip install pyserial reedsolo "bitstring<5" ecdsa cryptography`. Распакуйте ZIP соответствующей версии.
3. Выполните `python3 relink.py --arduino-data ~/.arduino15 --out ./relinked`. При использовании собственного каталога Arduino укажите его путь. Скрипт создаёт ELF и BIN только локально; устройство не прошивается. Для соответствующей Arduino-библиотеки можно пересобрать исходники тем же компилятором и ABI и передать `--core-archive` или `--replace-object libraries/WiFi/WiFi.cpp.o=/path/WiFi.cpp.o`. В дополнении также есть самостоятельный мини-скетч зависимостей.

**Результат:** 7/7 комплектов заново перелинкованы и сравнены со скачанными публичными BIN. Заголовки, размеры и адреса всех загружаемых сегментов совпадают; внутри сегментов отличается только 31–32 байта поля ELF SHA-256 в метаданных ESP32. Контрольная сумма/хеш всего образа закономерно отличаются. Это проверка соответствия исполняемых байтов, не заявление о побайтном совпадении целого BIN. Исторические 1.5 и 1.7 восстановлены из соответствующих снимков; в 1.5 удалены две не используемые в загружаемом образе строки пути сборки. 2.2 отдельно проверена замена объекта WiFi из сохранённой сборки (без изменения поведения). Физическая прошивка не выполнялась. Не заменяйте опубликованные образы результатами перелинковки без самостоятельной проверки.

**Границы аудита:** исходники и лицензии сторонних компонентов предоставлены в указанном объёме. Применимость условий каждого CA-сертификата, закрытых vendor radio blobs, полный правовой статус и долговременная доступность upstream SDK требуют дальнейшей оценки. Не является юридическим заключением или подтверждением полного соответствия. Сторонние сервисы погоды имеют собственные условия использования.

## English

Historical relink materials for application binaries 1.5, 1.7–2.2. Download the matching third-party source, supplementary build source and license notices, plus the version-specific object kit above. Original Thermo application source stays closed; no new license is granted or imposed on original project materials. All rights under applicable third-party licenses, including LGPL modification, relinking and reverse engineering for debugging such changes, are preserved.

Install Arduino ESP32 2.0.17 (RISC-V GCC 8.4.0 esp-2021r2-patch5, esptool.py 4.5.1). On Linux run `python3 relink.py --arduino-data ~/.arduino15 --out ./relinked`; use the replacement options described above. All seven kits were relinked anew and checked against public binaries: identical headers, segment layouts and loaded bytes except the 31–32 byte embedded ELF SHA-256; resultant full-image hashes differ. No device flashed. See VERIFICATION.json and third-party notices. This is a technical remediation, not a claim of comprehensive legal compliance.
