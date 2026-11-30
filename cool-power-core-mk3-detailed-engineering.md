# Cool Power Core (CPC-Mk3.1): Complete Engineering & Subsystem Specification

## 1. Running Upgrade History (`Mk1` → `Mk3.1`)
* **CPC-Mk1 (Baseline Core):** 20 W ZVS 33.6 kV plasma + 45 W dual cavitators + 90°C preheated reservoir (383.84 W thermal savings, 68.2% cavitation barrier drop) + 50 Hz opposed free-piston linear alternators (`Sm2Co17` magnets, `5 μm` air bearings, YSZ liners) + Thomas G. Coleman fluidic vortex amplifier + V₂O₅/TiO₂ SCR + graphene heat exchangers.
* **CPC-Mk2 (Universal & Off-World Multi-Fuel):** Added dual-mode pyrolysis retort (Mode A) and `8 W` ceramic micro-burr powder mill (Mode B), HEPA positive-pressure air bearing purge shields, electrostatic ash precipitation (ESP), and closed-loop oxy-fuel `CO2/H2O` dilution for Earth, Mars, and Lunar feedstocks.
* **CPC-Mk3 (On-The-Fly Pelletizer & Closed-Loop Habitat Integration):** Added a `15 W` waste-heat pelletizer (`110°C–145°C` exhaust sleeve) to extrude raw biomass, plastics, and regolith-wax blends into uniform `Ø6.0 × 12.0 mm` pellets, plus a `1.65 m²` NaK-78 lunar noon radiator and optical plasma spectroscopy auto-tuning.
* **CPC-Mk3.1 (Detailed Mechanical CAD, HV Dielectric & Cold-Start Package):** Defined exact auger/ring-die tolerances, dual-gate vacuum airlock hopper, `Al2O3`/quartz `33.6 kV` dielectric isolation stack, and hybrid `600 Wh` LTO + `48.6 Wh` supercapacitor cold-start architecture for `-150°C` lunar night recovery.

---

## 2. Mechanical CAD Dimensions & Tolerances: Waste-Heat Pelletizer

### 2.1 Pellet Geometry & Throughput
* **Pellet Dimensions:** `Ø6.00 mm ± 0.05 mm` diameter × `12.0 mm ± 0.5 mm` length (`0.339 cm³` volume, `1.15 g/cm³` compressed density, `0.390 g` per pellet).
* **Production Rate:** Up to `350 g/hr` (`897 pellets/hr` or `0.25 Hz` guillotine shear rate), exceeding peak fuel demand (`173–355 g/hr`) with buffer accumulation.

### 2.2 Tapered Compression Auger & Tungsten-Carbide Ring Die
* **Barrel & Auger:** `17-4 PH` stainless steel barrel (`ID 22.10 mm +0.02/-0.00 mm`) housing a progressive-pitch tapered screw (`OD 22.00 mm ± 0.02 mm`, radial clearance `0.05 mm`, pitch tapering from `14.0 mm` at feed throat to `7.5 mm` at die face). Driven at `12 RPM` by a `15 W` brushless DC planetary gearmotor (`42 Nm` peak torque).
* **Ring Die:** `WC-Co` (Tungsten Carbide-Cobalt) stationary die plate (`HRC 74`), featuring four `Ø6.00 mm` extrusion bores with a `30°` conical entry chamfer and `18.0 mm` parallel compression land (`4.5:1` area compression ratio).
* **Waste-Heat Jacket:** Exhaust gas from the low-temp split (`110°C–145°C`) circulates through a graphene-coated helical jacket around the barrel, softening wood lignins (`>115°C`) and thermoplastics (`130°C–145°C`) without electrical resistance heaters.

### 2.3 Dual-Gate Vacuum Airlock Hopper (Lunar / Mars Operation)
* **Mechanism:** Two pneumatically/solenoid-actuated `PTFE`-sealed stainless knife gates separated by a `0.45 L` lock chamber (`ID 80 mm × 90 mm`).
* **Cycle:** Upper gate opens to accept loose feedstock (`0–101 kPa` ambient); upper gate seals (`leak rate < 10⁻⁴ sccm`); chamber equalizes to pyrolysis retort pressure (`120 kPa` internal) via dry `CO2` bleed; lower gate opens to drop feedstock onto the auger. Prevents `O2` or volatile loss in Lunar vacuum (`10⁻¹² torr`) or Martian `6 mbar` atmosphere.

---

## 3. High-Voltage (`33.6 kV`) ZVS & Dielectric Isolation Schematic

### 3.1 Electrical Topology
* **Primary Stage:** `4.2 V DC` bus (`4.76 A` nominal, `20.0 W`) feeding a `120 kHz` Zero-Voltage Switching (ZVS) Royer/Mazzilli oscillator driving a `1000:1` `MnZn` ferrite U-core transformer (`4.2 kVpp` secondary output).
* **Multiplier Stage:** `8-stage` Cockcroft-Walton voltage multiplier using `16 × 1000 pF (1 nF), 6 kV C0G/NP0` ceramic capacitors (`8.82 mJ` stored per capacitor) and `16 × 8 kV` ultrafast `SiC` Schottky diodes (`trr < 15 ns`), delivering `33.6 kV` peak nanosecond-pulsed corona/arc discharge.

### 3.2 Dielectric & Thermal Isolation Stack (Graphene Safety)
Because graphene is highly electrically conductive (`~10⁶ S/m`), it is strictly isolated from the `33.6 kV` bus:
1. **High-Voltage Feedthrough:** `99.8%` dense alumina (`Al2O3`, dielectric strength `15 kV/mm`) ribbed ceramic bushing with `6` annular sheds providing `48.0 mm` surface creepage distance (`1.43 mm/kV` margin).
2. **Primary Chamber Barrier:** `6.0 mm` thick `Al2O3` cylindrical sleeve (`90 kV` breakdown rating, `2.68×` safety factor) separating the inner plasma zone from the outer grounded graphene heat-exchanger fins.
3. **Inner Thermal-Shock Liner:** `4.0 mm` fused quartz tube (`100 kV` breakdown, rated to `1200°C` continuous / `3000°C` transient plasma pulse) protecting the `Al2O3` from thermal spalling.
4. **Optical Spectrometer Port:** `Ø8.0 mm × 3.0 mm` synthetic sapphire window recessed `25 mm` behind a HEPA purge air curtain to monitor `OH*` (`309 nm`) and `O*` (`777 nm`) emission lines without soot fouling.

---

## 4. Cold-Start Energy Storage & Thaw Sizing

To bootstrap the `1.2 L` water reservoir (`90°C`) and `2.4 kg` aluminum/inconel retort-pelletizer block (`120°C`) from cold-soak conditions before exhaust waste heat is available:

| Deployment Environment | Initial Temp | Phase Change & Sensible Math | Total Thermal Energy | Electrical Storage Required | Warm-Up Time |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Earth Ambient** | `20°C` | `1.2×4.184×70 + 2.4×0.90×100` | `567.5 kJ` | **`157.6 Wh`** | `3.8 min` (`2.5 kW` pulse) |
| **Mars Winter** | `-60°C` | `1.2×(2.05×60 + 333.5 + 4.184×90) + 2.4×0.90×180` | `1,372.4 kJ` | **`381.2 Wh`** | `15.2 min` (`1.5 kW` heaters) |
| **Lunar Night** | `-150°C` | `1.2×(2.05×150 + 333.5 + 4.184×90) + 2.4×0.90×270` | `1,804.3 kJ` | **`501.2 Wh`** | `20.0 min` (`1.5 kW` heaters) |

### Hybrid Cold-Start Storage Architecture
* **Primary Cryo-Rated Battery (`600 Wh`):** `24 V, 25 Ah` Lithium Titanate (`LTO`) battery pack rated for direct discharge down to `-50°C`, wrapped in `15 mm` argon aerogel with an internal `40 W` self-heating film. Supplies `501.2 Wh` to thaw and preheat the Lunar Night core with `98.8 Wh` (`16.5%`) reserve.
* **High-Power Pulse Supercapacitor Bank (`48.6 Wh`):** `16 × 3000 F, 2.7 V` ultracapacitors in series (`43.2 V` bus, `187.5 F`, `175.0 kJ`). Delivers `2.5 kW` instantaneous peak power to drive the linear alternators in motoring mode (`7.5 seconds` to achieve `50 Hz` compression lock) and fire the `33.6 kV` ZVS plasma arc without voltage sag.

---

## 5. Net Power & Mass Balance Summary
* **Terrestrial Operation:** `560 W` gross generation (`495 W` linear alternators + `65 W` Tesla turbine/TEG/pyroelectric) minus `75 W` parasitic load (`20 W` plasma + `45 W` dual cavitators + `15 W` pelletizer/mill + `7 W` ECU - `12 W` fluidic recovery) = **`485 W` net continuous electrical output**.
* **Mars & Lunar Closed-Loop Oxy-Fuel Operation:** `485 W` minus `40 W` cryogenic `O2/CO2` condenser & `NaK-78` radiator pump = **`445 W` net continuous electrical output**, plus **`+0.212 L/hr` net exported potable water** and **`0.625 kg/hr` captured pure `CO2`**.
