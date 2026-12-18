# Anakin’s Geyser Tweaks

All design and gameplay decisions made by humans. Coded with AI

Adjusts geyser output and eruption cycles to make some underwhelming geysers more interesting.

## Values

Ranges show minimum–maximum values from the game’s geyser definitions. Temperatures are in kelvin. Other values use the game’s raw field units.

| Geyser | Temperature (K) | Rate per cycle | Iteration length | Iteration fraction | Year length | Year fraction |
| --- | --- | --- | --- | --- | --- | --- |
| GeyserGeneric_oil_drip | 363.15 | 1436.79–2624.24 | 600–600 | 1.0–1.0 | 300–360 | 0.70–0.80 |
| GeyserGeneric_hot_po2 | 1173.15 | 200–400 | 60–1140 | 0.10–0.90 | 15000–135000 | 0.40–0.80 |
| GeyserGeneric_slimy_po2 | 333.15 | 200–400 | 2700–3300 | 0.005–0.01 | 2700–3300 | 0.40–0.80 |
| GeyserGeneric_chlorine_gas | 5000.0 | 73.7696–147.5391 | 60–1140 | 0.10–0.90 | 15000–135000 | 0.40–0.80 |
| GeyserGeneric_chlorine_gas_cool | 240.15 | 400–800 | 60–1140 | 0.10–0.90 | 15000–135000 | 0.40–0.80 |
| GeyserGeneric_hot_co2 | 773.15 | 410.4282–820.8563 | 60–1140 | 0.10–0.90 | 15000–135000 | 0.40–0.80 |
| GeyserGeneric_liquid_co2 | 218.0 | 838.8791–1677.7582 | 60–1140 | 0.10–0.90 | 15000–135000 | 0.40–0.80 |

## Build

Run ` .\build_anakins_geyser_tweaks.ps1 -GameDir 'D:\SteamLibrary\steamapps\common\OxygenNotIncluded' ` in PowerShell. The script compiles against the installed game assemblies.

## Install

Copy `mod/` into `Documents/Klei/OxygenNotIncluded/mods/Local/AnakinsGeyserTweaks/`, enable the mod and restart when prompted. Existing saves and DLC combinations require play testing.

## Workshop

Paste `workshop_geyser_change_description.txt` into the uploader description. Use the contents of `mod/` as the data directory and `mod/preview.png` as the preview.
