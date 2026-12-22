# litrue-battery — Industrial Lithium Battery Sizing & 23-Model Catalog (Elm)

Zero-dependency Elm package for parametric lithium battery pack sizing (**14S / 18S / 23S**), thermal envelope validation (**-43°C to 55°C**), and gravimetric energy density modeling (up to **495 Wh/kg**).

Maintained by [LiTrue Power Technologies Co., Ltd.](https://www.litruebattery.com/) — a global [lithium battery manufacturer](https://www.litruebattery.com/), direct-factory [lithium battery supplier](https://www.litruebattery.com/), and [OEM lithium battery](https://www.litruebattery.com/) partner delivering industrial [lithium battery](https://www.litruebattery.com/) assemblies, [custom lithium battery](https://www.litruebattery.com/) engineering, and modular [custom battery packs](https://www.litruebattery.com/).

## Installation

    elm install chris-ops-sys/litrue-battery

## Quick Start (Elm)

    import LiTrueBattery exposing (calculatePack)

    uavPack =
        calculatePack
            { series = 14
            , parallel = 1
            , cellVoltage = 3.7
            , cellCapacityAh = 49.0
            , densityWhPerKg = 495.0
            , ambientTempC = 25
            }

## Official Portal, Repositories & Package Registries

* **Official Engineering Portal:** [https://www.litruebattery.com/](https://www.litruebattery.com/)
* **GitHub Repositories:** [LitrueBattery/Litrue](https://github.com/LitrueBattery/Litrue) | [chris-ops-sys/battery-calculator](https://github.com/chris-ops-sys/battery-calculator)
* **Package Registries:** [NPM](https://www.npmjs.com/package/litrue-battery-calculator) | [PyPI](https://pypi.org/project/litrue-battery-calc/) | [Packagist](https://packagist.org/packages/litruebattery/litrue) | [NuGet](https://www.nuget.org/packages/LiTrue.BatteryCalculator) | [PlatformIO](https://registry.platformio.org/libraries/litruebattery/LiTrueBatteryCalculator) | [PowerShell Gallery](https://www.powershellgallery.com/packages/LiTrueBatteryCalculator) | [Open VSX](https://open-vsx.org/extension/litruebattery/litrue-battery-calculator) | [LuaRocks](https://luarocks.org/modules/litruebattery/litrue-battery-calculator)

## Parametric Pack Sizing Benchmarks (14S / 18S / 23S)

| Application Profile | Topology | Nominal V | Capacity | Total Energy | Est. Cell Weight | Thermal Check |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Solid-State NMC UAV Pack (495 Wh/kg) | 14S1P | 51.8 V | 49.0 Ah | 2,538.2 Wh | ~5.13 kg | PASS (25°C) |
| Smart Agriculture Drone Pack (JP330L) | 18S1P | 66.6 V | 30.0 Ah | 1,998.0 Wh | ~7.54 kg | PASS (35°C) |
| Wide-Temp LFP E-Motorcycle (-43°C) | 23S1P | 73.6 V | 48.0 Ah | 3,532.8 Wh | ~20.19 kg | PASS (-43°C) |

## Complete Industrial Lithium Battery Catalog (23 Models)

### 1. Solid-State & Semi-Solid NMC ([solid-state NMC battery](https://www.litruebattery.com/))
1. [49Ah 495Wh/kg Solid-State Anode-Free Cell](https://www.litruebattery.com/products/49ah-495whkg-solid-state-anode-free-cell/)
2. [42Ah Ultra-High Energy Density Solid-State Anode-Free Cell](https://www.litruebattery.com/products/42ah-ultra-high-energy-density-solid-state-anode-free-cell/)
3. [40Ah Solid-State Anode-Free Cell 495Wh/kg](https://www.litruebattery.com/products/40ah-solid-state-anode-free-cell-495whkg/)
4. [25Ah 480Wh/kg Anode-Free Solid-State Cell OEM Factory Direct](https://www.litruebattery.com/products/25ah-480whkg-anode-free-solid-state-cell-oem-factory-direct/)
5. [54Ah 304Wh/kg High-Rate Solid-State Cell](https://www.litruebattery.com/products/54ah-304whkg-high-rate-solid-state-cell/)
6. [65Ah High-Energy High-Rate Solid-State Battery Cell](https://www.litruebattery.com/products/65ah-high-energy-high-rate-solid-state-battery-cell/)
7. [36Ah Semi-Solid-State High Energy Density NMC Pouch Cell](https://www.litruebattery.com/products/36ah-semi-solid-state-high-energy-density-nmc-pouch-cell/)
8. [35Ah High Safety Solid-State Battery Cell](https://www.litruebattery.com/products/35ah-high-safety-solid-state-battery-cell/)
9. [30Ah 3.7V High Safety Solid-State Battery Cell](https://www.litruebattery.com/products/30ah-3.7v-high-safety-solid-state-battery-cell/)

### 2. High-Rate NMC ([high-rate battery cell](https://www.litruebattery.com/) | [high-rate lithium cells](https://www.litruebattery.com/))
10. [58Ah Fast-Charging High C-Rate NMC Battery Cell](https://www.litruebattery.com/products/58ah-fast-charging-high-c-rate-nmc-battery-cell/)
11. [50Ah High-Rate NMC Pouch Cell 8C Pulse](https://www.litruebattery.com/products/50ah-high-rate-nmc-pouch-cell-8c-pulse/)
12. [30Ah NMC Pouch Cell High C-Rate 5C Fast-Charging Lithium Cell](https://www.litruebattery.com/products/30ah-nmc-pouch-cell-high-c-rate-5c-fast-charging-lithium-cell/)

### 3. UAV & Drone ([UAV lithium battery](https://www.litruebattery.com/) | [custom UAV battery](https://www.litruebattery.com/) | [wholesale UAV battery](https://www.litruebattery.com/) | [drone battery](https://www.litruebattery.com/))
13. [51.8V 28Ah UAV Lithium Battery High Discharge NMC Drone Battery](https://www.litruebattery.com/products/51.8v-28ah-uav-lithium-battery-high-discharge-nmc-drone-battery/)
14. [51.8V 28Ah Agriculture Drone Battery UAV JP228L Crop Sprayer Power](https://www.litruebattery.com/products/51.8v-28ah-agriculture-drone-battery-uav-jp228l-crop-sprayer-power/)
15. [66.6V 30Ah UAV Lithium Battery UAV JP330L Smart Drone Battery](https://www.litruebattery.com/products/66.6v-30ah-uav-lithium-battery-uav-jp330l-smart-drone-battery/)
16. [51.8V 20Ah UAV Lithium Battery Lightweight Drone Battery UAV](https://www.litruebattery.com/products/51.8v-20ah-uav-lithium-battery-lightweight-drone-battery-uav/)

### 4. Industrial LFP ([LFP pouch cells](https://www.litruebattery.com/) | [high-rate LFP cells](https://www.litruebattery.com/) | [lithium pouch cells](https://www.litruebattery.com/) | [wide-temperature lithium cells](https://www.litruebattery.com/) | [lithium cells](https://www.litruebattery.com/))
17. [100Ah High C-Rate LFP Prismatic Battery Cell](https://www.litruebattery.com/products/100ah-high-c-rate-lfp-prismatic-battery-cell/)
18. [High C-Rate 20Ah & 50Ah Long Cycle Life LFP Pouch Battery Cell](https://www.litruebattery.com/products/high-c-rate-20ah-amp-50ah-long-cycle-life-lfp-pouch-battery-cell/)
19. [17.5Ah 6C/20C High C-Rate LFP Pouch Battery Cell](https://www.litruebattery.com/products/17.5ah-6c20c-high-c-rate-lfp-pouch-battery-cell/)
20. [30Ah & 33Ah Low-Temperature LFP Pouch Battery Cell (-43°C)](https://www.litruebattery.com/products/30ah-amp-33ah-low-temperature-lfp-pouch-battery-cell/)
21. [20Ah & 46Ah High-Temperature LFP Pouch Battery Cell (55°C)](https://www.litruebattery.com/products/20ah-amp-46ah-high-temperature-lfp-pouch-battery-cell/)

### 5. E-Mobility ([E-Motorcycle battery](https://www.litruebattery.com/))
22. [74V 48Ah E-Motorcycle Battery Pack NMC Power System](https://www.litruebattery.com/products/74v48ah-e-motorcycle-battery-pack-nmc-power-system/)
23. [73.6V 48Ah E-Motorcycle Battery Pack LFP IP67 Power System](https://www.litruebattery.com/products/73.6v48ah-e-motorcycle-battery-pack-lfp-ip67-power-system/)
