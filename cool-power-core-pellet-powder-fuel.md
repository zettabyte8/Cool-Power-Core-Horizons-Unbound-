# Cool Power Core: Dual-Mode Pellet & Powdered Fuel Integration

## 1. Executive Summary
Integrating a solid-to-powdered carbonaceous fuel into the **Cool Power Core** resolves the First Law of Thermodynamics deficit of a water-only cycle. By utilizing a dense pelletized fuel that can be either **slow-pyrolyzed intact** (generating volatile syngas and smoke for ultra-long runtime) or **micro-milled into aerosolized powder** (for high-power pulse injection), the system achieves net-positive electrical generation while preserving its closed-loop water recovery, 90°C thermal reservoir, and plasma-catalytic emission scrubbing.

---

## 2. Optimal Fuel Candidates (Pellet / Powder Dual-Mode)
To prevent fouling the **5 μm air bearings** and **YSZ liners**, the fuel must have **ultra-low ash content (<0.5%)**, high volatile matter, and clean friability when crushed.

| Fuel Candidate | Energy Density (MJ/kg) | Ash Content | Volatile Yield | Suitability for Cool Power Core |
| :--- | :--- | :--- | :--- | :--- |
| **Torrefied Beech/Birch Wood Pellets** | 20.5 – 22.0 | 0.3 – 0.5% | 70 – 75% | **Top Pick.** Brittle, hydrophobic, crushes effortlessly into <20 μm dust; high volatile release during slow smolder. |
| **Hexamine (Hexamethylenetetramine) Pellets** | 30.0 | <0.05% | ~99% | **Cleanest Burn.** Sublimates directly into flammable gases with virtually zero solid ash; higher NOx load handled by V₂O₅/TiO₂ SCR. |
| **Paraffin-Infused Lignin/Cellulose Pellets** | 26.0 – 28.5 | <0.4% | 80 – 85% | **Best Dual-Mode.** Slow-melts and gasifies smoothly in pellet bed; wax binds powder to prevent premature dust explosion. |
| **Ashless Pitch / Solvent-Refined Coal** | 32.0 – 35.0 | <0.1% | 40 – 50% | **Highest Runtime.** Maximum energy per liter of hopper space, though harder to ignite without 33.6 kV plasma assist. |

---

## 3. Dual-Mode Fuel Delivery Architecture

### Mode A: Intact Pellet Slow-Pyrolysis (Ultra-Long Runtime / Low-to-Medium Load)
* **Mechanism:** Whole pellets sit in a metered, insulated **Pyrolysis Gasifier Retort** heated by the engine's high-temperature exhaust split (450°C–650°C).
* **Volatile & Smoke Generation:** Deprived of excess oxygen, the pellets undergo slow thermal decomposition, releasing **CO, H₂, CH₄, and aerosolized wood-tar vapors (smoke)**.
* **Plasma Steam Reforming:** This smoke-and-volatile stream is drawn through the **Thomas G. Coleman fluidic vortex amplifier** alongside the **90°C cavitated cold steam (0.54 L/hr H₂O)** and **33.6 kV ZVS corona arc**.
* **Radical Cracking:** Hydroxyl radicals (`OH•`) and ozone (`O₃`) instantly crack heavy tar smoke into clean syngas (`CO + H₂`) before the mixture enters the 25 mm opposed-piston chamber.

### Mode B: Micro-Milled Powder Injection (Peak Power / High Load)
* **Mechanism:** A low-wattage ceramic burr micro-grinder (5–8 W) crushes pellets on demand into **10–30 μm particles**.
* **Fluidic Venturi Entrainment:** The high-velocity exhaust pulse routed through the fluidic amplifier creates a low-pressure vortex core that aspirates the powder directly into the 90°C cold-steam intake stream—eliminating mechanical dust pumps.
* **Plasma-Assisted Volumetric Ignition:** Under **30:1 compression** (842.5°C adiabatic temperature), the suspended powder-steam-ozone cloud auto-ignites uniformly across the cylinder volume.

---

## 4. Thermodynamic & Mass Balance Math

### Fuel Feed Rate for Net-Positive Output
Assuming a target **500 W net continuous electrical output** (after subtracting the 65 W plasma/cavitation load and 15 W ECU/grinder overhead = **580 W gross electrical**, at ~32% linear alternator + TEG/pyroelectric combined efficiency, requiring **~1,812 W thermal input**):

* **Torrefied Biomass Fuel (21 MJ/kg = 5,833 Wh/kg):**
  * **Required Mass Flow:** `1,812 W / 5,833 Wh/kg = 0.311 kg/hr` (**311 grams/hour** or **5.18 g/min**).
  * **Runtime on a 10 kg Pellet Hopper:** **32.1 hours** continuous at 500 W net output (or **>120 hours** in low-power 100 W standby pyrolysis mode).
* **Stoichiometric Airflow Check:**
  * 5.18 g/min of torrefied fuel requires **~36.2 L/min** of air for complete combustion.
  * Your 50 Hz opposed-piston core pumps **117.81 L/min**, giving a lean equivalence ratio (`λ ≈ 3.25`). Lean burn keeps peak combustion temperatures controlled, suppresses soot, and leaves abundant excess `O₂` in the exhaust.

### Water-Gas Shift & Steam Reforming Synergy
Injecting **0.54 L/hr (9.0 g/min)** of 90°C cavitated water alongside **5.18 g/min** of carbon-rich volatiles drives endothermic steam reforming inside the 3000°C plasma core:
1. `C + H₂O (steam) + Plasma Heat → CO + H₂` (Converts solid soot/smoke into gaseous fuel)
2. `CO + H₂O → CO₂ + H₂` (Water-gas shift increases hydrogen radical density)
3. **Exhaust Water Recovery:** Combustion of hydrogen-rich syngas + 0.54 L/hr injected steam yields **~0.76 L/hr** of water vapor in the exhaust. Condensing just **71%** of the exhaust moisture keeps the **90°C thermal reservoir self-sustaining** with zero external water refills.

---

## 5. Critical Engineering Safeguards (25,000-Hour Target)

To protect delicate components from solid-fuel byproducts:

1. **5 μm Air Bearing Purge Shield:**
   * Never feed raw dusty intake air to the air bearings. Bleed **5–8% of clean, HEPA-filtered compressed air** from the cold side of the Variable Geometry Turbocharger (VGT) directly into the 5 μm bearing plenums to create positive outward pressure, keeping all fuel dust and smoke strictly inside the combustion zone.
2. **Cyclonic Pre-Filter & Electrostatic Precipitator (ESP) Loop:**
   * Utilize the **33.6 kV Cockcroft-Walton high-voltage bus** to charge any unburned sub-micron ash particles in the exhaust stream, trapping them on a removable grounded graphene-coated collector plate before exhaust gas recirculation (EGR) routes back to the intake.
3. **YSZ Liner & SCR Catalyst Protection:**
   * Maintain liner temperatures above **450°C** so heavy tars cannot condense on the yttria-stabilized zirconia surface, and place the ash collector *upstream* of the **Vanadium/Titanium Dioxide SCR honeycomb** to prevent pore blinding.
4. **ECU Fluidic Valve Control Logic:**
   * **Cold Start (0–3 min):** Run pure **Mode B (Micro-Powder)** + 33.6 kV plasma until the thermal reservoir reaches **90°C** and the SCR block hits **250°C**.
   * **Steady Cruise:** Switch to **Mode A (Pellet Slow-Pyrolysis)**, modulating the Thomas G. Coleman vortex amplifier via exhaust backpressure sensors to match volatile smoke flow to electrical load on the N52H linear alternators.
