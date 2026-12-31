# THERMO · Thermo DEMO

**[V4.1 — current numbered print kit (RU), STL 01–14 and ZIP](hardware/V4/README.md)** — item 06 aperture Ø33.5 mm; rear item 01 reinforced on 30 December, the other 13 STL are unchanged from the previous V4.1. Use this table for printing; no firmware change.

**[Historical V3.5 + experimental track/detent LAB (RU)](hardware/parts-gallery/PRINT_CURRENT_RU.md)** — archival ZIP with the old unreinforced rear and old LAB aperture; mechanical only.

[Illustrated catalog of every STL (RU)](hardware/parts-gallery/README.md) · rendered from the actual meshes.

[🇷🇺 Русский](README.md) | 🇬🇧 **English**

**A local heating temperature monitor — from concept to engineering prototype.**

<p align="center">
  <strong>ESP32-C3 · Round display · Local Wi-Fi · V3 enclosure</strong>
</p>

<p align="center">
  <img src="hardware/V3/boiler-concept.png" alt="Concept: THERMO next to a pellet boiler with two external temperature probes" width="100%">
</p>

*AI-generated concept visualization based on the actual DEMO v1.6 interface, not a photograph of a completed installation. Two probes on the supply and return pipes are a proposed future configuration.*

[Features](#what-the-demo-can-do) · [Roadmap](#what-could-be-added) · [3D models and assembly](#v3-enclosure-and-assembly) · [Firmware](#firmware-v22-beta)

## 31 December 2026, 00:25 (Minsk) — first working prototype

**THERMO is working in its assembled enclosure!** The ESP32-C3, round GC9A01 display and a single DS18B20 have produced their first real temperature readings together. A bench test warming the probe showed 34.6–35.8 °C. This marks the transition from simulation to a physical device.

The prototype demonstrates monitoring; the optical encoder, alarm checks, pipe-probe mounting and long-duration testing remain ahead. This is not a production-ready device or a boiler safety system.

## Manual nightly test build 2.3.11-night — routed LAN access

[Release notes, BIN and exact relink](v2.3.11-night/README.md) · [Night manifest](night/manifest.json). Individually opt in admin and viewer access from an explicit private IPv4 CIDR or all RFC1918 private networks. Disabled by default; operator, initial commissioning and firmware updates stay local. Lossless gzip web interface leaves 76,848 bytes of OTA capacity. CI, Chromium and exact relink passed; physical routing and OTA still pending.

## Previous manual nightly test build 2.3.10-night — custom MQTT publications

[Release notes, BIN and exact relink](v2.3.10-night/README.md) · [Night manifest](night/manifest.json). Nine independent publication switches and full topic names; return and delta may be disabled, alarm topic can feed an external smart-home gateway. Legacy prefix and credentials retained, TLS and telemetry-only design unchanged. CI, Chromium and exact relink passed; physical MQTT/NVS checks pending. Explicit Night confirmation only; Beta/Stable unchanged.

## Previous manual nightly test build 2.3.9-night — persistent LCD mapping

[Release notes, BIN and exact relink](v2.3.9-night/README.md) · [Night manifest](night/manifest.json). Choose mapping 1–120, test the picture, explicitly save the verified mapping and SPI frequency. Reboot uses the saved speed; legacy records remain readable. ESP32-C3 compilation, web checks and exact relink passed. Physical reboot and 2.3.9 OTA testing remain pending. Night requires confirmation; Beta/Stable unchanged.

## Previous manual nightly test build 2.3.8-night — primary sensor and LCD search

[Release notes, BIN and exact relink](v2.3.8-night/README.md) · [Night manifest](night/manifest.json). Admin bench-only LCD search, 120 permutations of GPIO2–6, pause/stop and explicit mapping save. [Previous revision archived](v2.3.8-night/previous-before-lcd-search/README.md). A single supply DS18B20 is sufficient; optional return failure does not erase valid supply data. Delta requires both readings. Daylight palette retained; local runtime diagnostics added. Manual NIGHT confirmation only; alarm/fault blocks network update. Software and exact relink passed. OTA, LCD search and single-sensor readings were confirmed on the first prototype; remaining physical tests are pending.

## Previous manual nightly test build 2.3.7-night — daylight palette

[Release notes, BIN and exact relink](v2.3.7-night/README.md) · [Night manifest](night/manifest.json). Warm green/brown daylight woodland for snowless winter and late autumn, subtle evergreen accents in snowy winter. Night scenes and snow mask unchanged. Explicit Night confirmation only; Beta/Stable unchanged. Software/OTA and exact relink passed, physical verification pending.

## Previous manual nightly test build 2.3.6-night — first WEB login

[Release notes, application BIN and exact relink](v2.3.6-night/README.md) · [Night manifest](night/manifest.json). Fresh uncommissioned units only: temporary WEB login thermo / ThermoSetup with mandatory unique new password. Wi-Fi retains an individual WPA2 key physically shown on LCD/QR. Existing accounts and AP keys are not reset. Update from 2.3.5-night by selecting Night and confirming NIGHT; GitHub installation is blocked for active alarm/sensor fault. Software/Chromium/target/OTA/exact relink checks passed; physical test pending.

## Previous manual nightly test build 2.3.5-night — separate Night channel

[Release notes, application BIN and exact relink](v2.3.5-night/README.md) · [Night manifest](night/manifest.json). After a one-time update to 2.3.5-night, select Night in web settings, check GitHub, type NIGHT and confirm installation of a newer version. No automatic installation. Earlier firmware does not know this endpoint and needs the first local application BIN update. GitHub installation is blocked during sensor fault/alarm. Beta 2.2 and Stable unchanged. Host/Chromium/target/OTA and exact relink passed; no physical OTA test.

## Previous manual nightly test build 2.3.4-night

[Release notes, application BIN and exact relink](v2.3.4-night/README.md). The status badge no longer overlaps the Pipe / Weather controls. Real Chromium layout test: 107 cases, zoom and larger text; prior overlap −6 px, new minimum gap 12 px. Wi-Fi scan and alarm logic remain unchanged. Night/manual only, hardware tests pending.

## Previous manual nightly test build 2.3.3-night

[Release notes, application BIN and exact relink](v2.3.3-night/README.md). Added explicit local admin Wi-Fi 2.4 GHz discovery: show SSID, RSSI and security type; choose a name and confirm connection separately. Manual SSID entry remains available. Software/OTA checks, application SHA-256 and exact relink passed; radio and alarm hardware checks pending. Not stable or a safety system. Beta channel 2.2 remains unchanged.

## Previous manual nightly test build 2.3.2-night

[Release notes, application BIN, exact relink and licenses](v2.3.2-night/README.md). Two real DS18B20 probes, separate settings and LCD schedule, skipped unchanged weather frames. Real mode requires independent sensor assignment; DEMO is separate. Software and OTA checks passed; physical sensors, sounder and thermal behavior remain untested. Not stable or a safety system; manual only. Existing beta remains 2.2. The following DEMO materials describe historical versions.


## V3.4 enclosure — updated mechanical nightly prototype

[STL models](hardware/V3.4/THERMO_V3_4_STL.zip) · [Illustrated guide, 20 pages (RU)](hardware/V3.4/THERMO_V3_4_Assembly_RU.pdf) · [Fit coupon](hardware/V3.4/fit_coupon_ESP_DC.stl) · [Notes](hardware/V3.4/README.md).

![V3.4 digital exploded view](hardware/V3.4/exploded.jpg)

Rear enclosure with ESP32-C3 Super Mini cradle, USB-C access, 12 V DC 5.5×2.5 mm inlet and cable routing; includes matching V3.2 H94 front parts and optional V3.3 detachable wall mount. Do not mix with the old H88 rear. Nominal CAD checks only; physical and electrical qualification pending. Print the coupon first. The current power plan uses a verified 12-to-3.3 V converter; the 12-to-5 V block in the PDF is an earlier illustrative placeholder, not a wiring instruction.

## Why THERMO

THERMO is conceived as a compact hydronic heating monitor: view pipe temperatures, observe a user-defined alarm threshold, identify unusual heating patterns, and access the readings on a local network. The current prototype uses a round GC9A01 display (240 × 240) and an ESP32-C3 controller.

<p align="center">
  <img src="hardware/V3/product-concept.png" alt="Concept of a white enclosure with a rotary ring, round DEMO display and two future probes" width="780">
</p>

*AI-generated product concept with two proposed contact probes. The pictured display is based on the DEMO graphics; photographic details may differ from the exact digital rendering.*

### DEMO display

<p align="center">
  <img src="hardware/V3/lcd-preview.png" alt="Exact digital DEMO LCD rendering: NORMAL, 62.4°C, limit 80°C" width="400">
</p>

*Exact digital rendering of the v1.6 LCD/Web interface (240 × 240, enlarged with nearest-neighbor scaling). Synthetic demo parameters: 62.4°C, threshold 80°C and illustrative time 12:00. Network details are masked; no password is shown. These are not real sensor readings.*

## What the DEMO can do

| Feature | Implementation |
| --- | --- |
| Temperature and alarm | Simulated heating and cooling, an adjustable threshold, warning and alarm acknowledgment |
| Round display | Scale with a green temperature marker and an amber threshold marker |
| Local web panel | View data and adjust parameters on the local network |
| Connectivity | Wi-Fi and a QR code for initial setup |
| Updates | Upload the application BIN over Wi-Fi (OTA); no automatic installation |

**Status:** engineering demo; all temperatures are simulated. Individual builds have been compiled and tested in software; each new version still requires physical verification on the board and on the intended network.

## What could be added

The current nightly firmware supports one primary DS18B20 and an optional second probe. An optional local read-only MQTT/Telegram companion for readings, charts and alerts has been prototyped, but has not been tested with a live broker or Telegram and is not included in this release. Local alerts do not depend on it.

- **Two external DS18B20 probes** on the supply and return pipes to observe heating and the temperature difference. Accuracy, attachment and calibration must be verified before use; an external contact probe measures pipe surface temperature.
- **Temperature and event history** for analyzing heating cycles and identifying unusual changes.
- **Approved pellet boiler integration:** a future version could receive burner status and, when permitted by the manufacturer, issue requests to change the operating mode or pellet feed demand via the manufacturer's supported automation interface. This would require separate development, qualified verification and all independent boiler safeguards to remain in place. Direct control of the auger or burner, or bypassing safety systems, is not intended.

> **Important:** this is an interface demonstration, not a safety device or a boiler controller. Do not connect it to gas automation, fuel feed mechanisms or mains circuits, and do not place its plastic enclosure next to hot surfaces. Concept illustrations are not wiring instructions.

## V3 enclosure and assembly

*Historical H88 revision; use V3.4 above for a new build.*

A printable 114 × 88 mm enclosure with a marked rotary ring and a hidden removable retainer. Models are available for trial printing.

<p align="center">
  <img src="hardware/V3/front-panel.jpg" alt="Actual CAD rendering of the V3 front panel and ring" width="390">
  <img src="hardware/V3/rear-assembly.jpg" alt="Actual CAD rendering of the rear ring assembly and optical disk" width="390">
</p>

*Renderings of the exported STL meshes: front panel, ring and internal assembly. Electronics are not shown; physical fit has not been verified.*

| Material | Link |
| --- | --- |
| Illustrated assembly guide, 6 pages (Russian) | [PDF](hardware/V3/Thermo_V3_Assembly_Guide.pdf) |
| Main models, 14 STL files | [ZIP](hardware/V3/Thermo_Case_V3_PROTOTYPE.zip) |
| Interchangeable retainers, 4 STL files | [ZIP](hardware/V3/Thermo_V3_Fit_Stops.zip) |
| Printing and assembly notes (Russian) | [README](hardware/V3/README.md) |

STL geometry has been checked programmatically. Physical clearances, encoder and button mechanics, and the durability of moving parts have not been tested. Start with a trial sector and dry fit; the serviceable removable-retainer version is preferred.

## Firmware v2.2 beta

**Beta test release. Not recommended for installation outside controlled testing.** Version 2.2 adds outbound MQTT telemetry over TLS (disabled by default, no remote control) and a broad sun arc from sunrise to sunset. Pipe temperature remains simulated DEMO data. The administrator configures the broker; local panel, visual alarm, weather diorama, display rotation, manual and remote OTA remain available. No stable release exists yet.

- [BIN v2.2 beta](v2.2/Thermo_DEMO_v2_2_application.bin) · [v2.2 beta release notes](v2.2/README.md) · [test channel manifest](manifest.json)
- Archive: [BIN v2.1 beta](v2.1/Thermo_DEMO_v2_1_application.bin) · [notes](v2.1/README.md).
- Archive: [BIN v2.0 beta](v2.0/Thermo_DEMO_v2_0_application.bin) · [notes](v2.0/README.md).
- Archive: [BIN v1.9 beta](v1.9/Thermo_DEMO_v1_9_application.bin) · [v1.9 beta release notes](v1.9/README.md) 
- Archive: [BIN v1.8 beta](v1.8/Thermo_DEMO_v1_8_application.bin) · [notes](v1.8/README.md).
- Archive: [BIN v1.7 beta](v1.7/Thermo_DEMO_v1_7_application.bin) · [notes](v1.7/README.md).
- Archive: [BIN v1.5](v1.5/Thermo_DEMO_v1_5_application.bin) (do not downgrade).

In the existing local administrator web panel, select only the application BIN, confirm the OTA update, wait for restart and sign in with the current web credentials. Do not erase Flash or downgrade a newer version to an older one. An empty board requires a separate initial flashing package.

The manifest includes SHA-256 for integrity checking — **it is not an independent developer signature**. The device does not install updates automatically.

### Weather diorama examples

<p align="center"><a href="v1.9/README.md"><img src="v1.9/weather-examples.png" alt="Six examples of the v1.9 beta weather carousel" width="960"></a></p>

*Software rendering from the corresponding firmware version using synthetic values (not a photograph of the LCD or a real forecast).* [v1.8 beta examples](v1.8/weather-examples.png) · [v1.9 beta examples](v1.9/weather-examples.png).

## Public materials

This repository contains only application binaries, release descriptions, exported 3D models, CAD renderings, concept illustrations and instructions. CAD and firmware source code, personal information and contact details are not published.


[Four seasonal backgrounds and independent animated rain, snow and fog layers](visual-previews/README.md) — separate visual previews of the corrected renderer (not a separate firmware release).


## Archived enclosure V3.5-night — fit correction

[Complete STL/SCAD ZIP](hardware/V3.5/THERMO_V3_5_STL_SCAD.zip) · [Instructions](hardware/V3.5/README_EN.md) · [Fit diagram](hardware/V3.5/fit_layout.svg). ESP longitudinal fit 29 mm (19.9 mm side guide unchanged); 18×12 mm DC/DC pocket for a 17×11×4 mm module. Print both coupons first. Physical V3.5 fit and electrical safety unverified. Current logic supply is verified 12→3.3 V, separate 12 V buzzer branch.

