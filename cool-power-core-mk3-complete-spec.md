# Cool Power Core (CPC-Mk3): Field Multi-Fuel, On-The-Fly Pelletizer & Planetary Engineering Specification

**System Revision:** CPC-Mk3 (Universal Field & Planetary Edition + Continuous On-The-Fly Pelletizer)  
**Target Service Life:** >= 25,000 Operating Hours  
**Net Electrical Output:** 485 W Continuous (Terrestrial Air-Breathing) / 445 W Continuous (Lunar/Martian Closed-Loop Oxy-Fuel)

---

## 1. Executive Summary & System Evolution
The **Cool Power Core (CPC-Mk3)** integrates a **50 Hz opposed free-piston linear alternator**, **33.6 kV nanosecond ZVS corona plasma**, **90°C waste-heat-assisted dual-stage ultrasonic cavitation**, and a **Thomas G. Coleman fluidic vortex amplifier** with an **On-The-Fly Waste-Heat Pelletizer**. Raw, heterogeneous combustibles—from terrestrial brush, municipal plastics, and coal fines to Martian crop residue and Lunar habitat waste—are shredded, thermally softened using recycled engine exhaust heat (`110°C–145°C`), and extruded into uniform **`6 mm x 12 mm` fuel pellets** on demand (`<= 15 W` electrical draw).

---

## 2. Running System Upgrade History (Mk1 -> Mk3)
* **Baseline (CPC-Mk1):** 50 Hz opposed free-piston (`25 mm` bore x `40 mm` stroke, `30:1` CR), `5 um` air bearings, `33.6 kV` Cockcroft-Walton ZVS plasma (`20 W`), `90°C` water reservoir (`383.84 W` waste heat saved, `-68.2%` cavitation pressure threshold), dual cavitators (`30 W + 15 W`), VGT, `V2O5/TiO2` SCR, Tesla micro-steam turbine, TEG/pyroelectric harvesting.
* **Fuel & Control Upgrade (CPC-Mk2):** Added dual-mode solid fuel architecture (Mode A intact pellet slow-pyrolysis vs. Mode B `<25 um` micro-milled powder), **CPC-Blend 01** formulation (`23.4 MJ/kg`), annular counter-flow pyrolysis retort (`68 mm x 220 mm`), 6-state ECU FSM, and `5 um` bearing positive-pressure HEPA purge shields.
* **Planetary & Field Upgrade (CPC-Mk2.5):** Expanded combustion envelope to any carbonaceous solid/liquid/gas across Earth, Mars, and Luna; upgraded linear alternator magnets from N52H (`120°C` limit) to **`Sm2Co17` (`450°C` Curie limit)**; introduced **`CO2/H2O` exhaust thermal dilution** for closed-loop oxy-fuel operation.
* **Current Release (CPC-Mk3):** Integrated **On-The-Fly Pelletizer Module** (`15 W` auger + heated die), **Closed-Loop Oxy-Fuel Condenser/Scrubber**, **Lunar Noon Heat-Pipe Radiator (`1.65 m²`)**, and **Optical Plasma Emission Spectroscopy (OES) + Wideband Lambda ECU Auto-Tuning**.

---

## 3. On-The-Fly Pelletizer Module (Continuous Field Fuel Manufacturing)
To eliminate pre-manufactured pellet logistics in remote or off-world deployments, raw heterogeneous combustibles are converted into standardized cylindrical pellets (`6.0 mm` diameter x `12.0 mm` length, bulk density `1,050–1,180 kg/m³`) directly aboard the unit.

### Mechanical & Thermal Architecture
1. **Low-Speed Rotary Shear Shredder (`6 W` BLDC Gearmotor):** Reduces raw twigs, cardboard, HDPE/PP plastic wrappers, dried crop stalks, or coal chunks to `< 3 mm` flakes at `0.60 kg/hr` throughput.
2. **Waste-Heat Conditioning Barrel (`110°C – 145°C`):** A graphene-coated copper jacket routes medium-grade exhaust gas (`~180°C`) around the compression auger. At `110°C–145°C`, natural wood lignins glass-transition and waste plastics (PE, PP, PET) or paraffin binders soften into a cohesive thermoplastic matrix—eliminating external chemical binders.
3. **Hardened Tungsten-Carbide Ring Die (`9 W` Auger Drive):** Extrudes densified strands through a `6 mm` orifice at `18–25 MPa` die pressure, chopped by a rotary fly-knife into `12 mm` pellets that drop directly into the **Pyrolysis Retort Buffer Hopper (`0.80 L`)**.
4. **Energy Efficiency Gain:** Using engine waste heat for thermal softening cuts mechanical extrusion power by **62%** (`15 W` total vs. `40 W` cold pelletizing), consuming just `25 Wh/kg` of finished fuel.

### Feedstock Blending Rules for On-The-Fly Pelletizing
* **High-Lignin Biomass (Wood, Cardboard, Martian Straw):** Requires `10–14%` moisture (auto-regulated by misting `90°C` reservoir water into the conditioning barrel) and `120°C` die temperature for natural lignin binding.
* **Low-Lignin / Inert-Rich Feed (Coal Fines, Lunar Regolith Volatiles, Char):** Blended with `12–18 wt%` shredded municipal/habitat thermoplastics (polyethylene/polypropylene) or reclaimed wax at `135°C` to form structurally rigid, dust-free pellets.

---

## 4. Thermodynamic & Power Budget Balance (CPC-Mk3)

| Subsystem / Parameter | Terrestrial (Air-Breathing) | Mars / Lunar (Closed Oxy-Fuel) | Engineering Basis |
| :--- | :--- | :--- | :--- |
| **Waste Heat -> 90°C Water Tank** | **+383.84 W** | **+383.84 W** | `40.79 W` sensible + `343.05 W` latent (`0.54 L/hr`) |
| **Cavitation Barrier Reduction** | **-68.2%** | **-68.2%** | Vapor pressure rises `3.17 kPa` -> `70.14 kPa` |
| **Gross Electrical Generation** | **580.0 W** | **580.0 W** | `495 W` `Sm2Co17` Alternators + `55 W` Turbine + `30 W` TEG/Pyro |
| **Plasma + Cavitators + ECU** | -75.0 W | -75.0 W | `20 W` ZVS + `30 W` Primary + `15 W` Trim + `10 W` ECU/OES |
| **On-The-Fly Pelletizer Draw** | -15.0 W | -15.0 W | `6 W` Shredder + `9 W` Waste-Heat Extrusion Auger |
| **Oxy-Fuel `CO2` Blower / Condenser** | -5.0 W (VGT/Pumps) | -45.0 W | Recirculation blower + cryo/radiator coolant pump |
| **Net Continuous Electrical Output** | **485.0 W** | **445.0 W** | Sustained `>= 25,000 hr` continuous duty rating |
| **Nominal Fuel Feed (at 22 MJ/kg)** | **0.296 kg/hr** | **0.296 kg/hr** | `1,812 W` thermal input @ `32%` combined efficiency |

---

## 5. Closed-Loop Oxy-Fuel Mass Balance (Mars & Lunar Habitats)
Without atmospheric nitrogen (`78% N2` on Earth), pure `O2` combustion reaches `>3,200°C`, which would destroy the YSZ liners and generate extreme thermal stress. The CPC-Mk3 recycles cooled exhaust `CO2` and `H2O` through the **Thomas G. Coleman fluidic vortex amplifier** to replicate terrestrial specific heat capacity (`gamma ≈ 1.33`).

* **Oxidizer Stoichiometry (for `0.296 kg/hr` CH1.4O0.4 composite pellet):**
  * **Pure `O2` Consumed:** **`0.518 kg/hr`** (`6.05 L/min` STP), supplied from Martian MOXIE/ISRU electrolysis or Lunar habitat `O2` reserves.
  * **Recirculated `CO2` Diluent Mass Flow:** **`1.68 kg/hr`** (`14.2 L/min` @ `90°C`), maintaining an artificial `26% O2 / 56% CO2 / 18% H2O` molar intake charge.
* **Exhaust Products & Recovery:**
  * **Total Water Output:** **`0.752 L/hr`** (`0.540 L/hr` injected steam + `0.212 L/hr` combustion `H2O`). Condensing **`71.8%`** sustains the `90°C` thermal reservoir and exports **`+0.212 L/hr`** (`5.09 L/day`) of distilled potable water to the habitat.
  * **Net `CO2` Output:** **`0.625 kg/hr`** captured at `1.2 bar` downstream of the condenser, ready for Martian Sabatier fuel synthesis (`CO2 + 4H2 -> CH4 + 2H2O`) or Lunar algae/hydroponic greenhouses.

---

## 6. Lunar Noon Heat-Pipe Radiator Sizing (`120°C` Sink)
During Lunar noon at the equator/mid-latitudes, sunlit regolith reaches **`120°C` (`393.15 K`)**, preventing low-temperature water radiators (`90°C`) from rejecting heat.
* **Heat Rejection Load (`Q_rej`):** `1,812 W` thermal input `- 580 W` gross electric `- 110 W` latent/chemical losses = **`1,122 W` continuous heat rejection**.
* **High-Temperature Radiator Loop:** Exhaust and stator cooling heat is stepped up via a **Sodium-Potassium (`NaK-78`) variable-conductance heat pipe** to **`155°C` (`428.15 K`)** radiator skin temperature (coating emissivity `epsilon = 0.92`, solar absorptivity `alpha = 0.08` Z93 white).
* **Stefan-Boltzmann Sizing (`Q = epsilon * sigma * A * (T_rad^4 - T_sink^4)`):**
  * Net radiative flux at `155°C` against a `120°C` regolith/shielded sky sink (`T_eff ≈ 365 K` with parabolic specular reflector shield): **`680 W/m²`**.
  * **Required Deployable Radiator Area:** **`1.65 m²`** (two folding `0.825 m²` carbon-carbon heat-pipe wings, total mass `3.8 kg`). During the `14-day` lunar night (`100 K` sink), variable-conductance argon buffering throttles radiator area down to `0.28 m²` to prevent freezing.

---

## 7. Multi-Planetary Combustibles Matrix (Earth, Mars, Luna)

| Environment | Feedstock Category | LHV (MJ/kg) | Pelletizer Mode | Plasma / ECU Adaptation |
| :--- | :--- | :--- | :--- | :--- |
| **Earth** | Torrefied Wood / Forestry Brush | 20.5 – 22.0 | `120°C` Lignin Self-Bind | Standard air-breathing, `lambda = 3.1` |
| **Earth** | Municipal Plastics (HDPE, PP, PET) | 38.0 – 44.0 | `135°C` Melt-Extrude + `30%` Biomass | `33.6 kV` corona cracks dioxins/PAHs; `V2O5` SCR |
| **Earth** | Bituminous Coal Fines / Peat | 24.0 – 30.0 | `135°C` + `15%` Waste Plastic Binder | Mode B `<25 um` powder; ESP traps fly ash |
| **Earth** | Waste Cooking / Motor Oil | 37.0 – 42.0 | Absorbed into Sawdust/Cardboard (`25 wt%`) | Direct vortex atomization + `90°C` cold steam |
| **Mars** | Crew Polymer Waste & Food Packaging | 32.0 – 40.0 | `135°C` Thermoplastic Extrusion | Closed Oxy-Fuel (`26% O2 / 56% CO2 / 18% H2O`) |
| **Mars** | Bioregenerative Crop Residue (Straw/Algae) | 16.5 – 18.5 | `120°C` Steam-Assisted Lignin Bind | Exports `+0.21 L/hr` water + `CO2` to Sabatier |
| **Mars** | ISRU Sabatier Methane (`CH4`) / `CO` | 50.0 / 10.1 | Bypass Pelletizer -> Direct Vortex Port | Plasma partial oxidation prevents coking |
| **Luna** | Habitat Trash, Wipes & Nitril/Nylon Gear | 28.0 – 36.0 | `135°C` Vacuum-Lock Extruder | Closed Oxy-Fuel + `1.65 m²` `NaK` Lunar Radiator |
| **Luna** | PSR Beneficiated Volatiles (`CH4/NH3/H2S`) | 18.0 – 45.0 | Cryo-Trap -> Direct Gas/Liquid Port | SCR reduces `NH3` to `N2`; `ZnO` bed traps `H2S` |
| **Luna** | Earth-Launched Hexamine / Carbon-Paraffin | 30.0 – 34.0 | Pre-Pressed or On-Site Re-Extruded | Zero ash (`<0.05%`), max energy per launch kg |

---

## 8. Embedded ECU Auto-Tuning Firmware (Optical Plasma Spectroscopy + Lambda)
Because raw field feedstocks vary wildly in heating value (`16` to `44 MJ/kg`), moisture, and ash content, the **CPC-Mk3 ECU** pairs a **fiber-optic plasma emission spectrometer (`200–850 nm`)** at the `33.6 kV` chamber with a **wideband `ZrO2` lambda sensor** to auto-tune fuel feed and cavitation in real time (`100 Hz` loop).

```c
// CPC-Mk3 Multi-Fuel Adaptive Control Loop (100 Hz Interrupt)
#include <stdint.h>

typedef struct {
    float t_reservoir_c;     // Target: 90.0 C
    float t_liner_c;         // Target: 480.0 - 650.0 C
    float t_pellet_die_c;    // Target: 120.0 - 135.0 C
    float lambda_o2;         // Target: 3.10 (Air) or 1.05 (Oxy-Fuel)
    float oes_oh_309nm;      // Hydroxyl radical peak (steam cracking intensity)
    float oes_ch_431nm;      // Hydrocarbon radical peak (fuel richness)
    float oes_na_589nm;      // Sodium/alkali ash spike (slagging warning)
    float alternator_w;      // Measured electrical output
} cpc_telemetry_t;

void cpc_mk3_control_step(cpc_telemetry_t *t, float target_power_w) {
    // 1. Optical Emission Spectroscopy (OES) Fuel Energy Estimation
    float fuel_richness_idx = t->oes_ch_431nm / (t->oes_oh_309nm + 0.01f);

    // 2. Dynamic Pelletizer & Retort/Mill Feed Trim
    float power_err = target_power_w - t->alternator_w;
    if (power_err > 15.0f && fuel_richness_idx < 0.85f) {
        enable_micro_mill_boost(power_err * 0.04f); // Mode B powder injection
    } else {
        set_pyrolysis_vortex_valve(power_err, t->lambda_o2); // Mode A slow-pyrolysis
    }

    // 3. On-The-Fly Pelletizer Die Temperature & Auger Regulation
    if (t->t_pellet_die_c < 118.0f) {
        open_exhaust_bypass_to_pelletizer(0.85f); // Route 180C exhaust to die jacket
        set_pellet_auger_rpm(0.0f);               // Hold extrusion until thermoplastic melt
    } else if (t->t_pellet_die_c > 142.0f) {
        open_exhaust_bypass_to_pelletizer(0.15f); // Prevent premature pyrolysis in die
        set_pellet_auger_rpm(18.0f);
    } else {
        set_pellet_auger_rpm(14.0f);              // Nominal 0.30 kg/hr pellet production
    }

    // 4. Ash / Alkali Slagging Protection via Plasma & Steam Trim
    if (t->oes_na_589nm > 0.75f) {
        increase_primary_cavitation_w(35.0f);     // Boost OH radicals to vaporize tars
        pulse_esp_rapper_coil();                  // Shed collected ash from 33.6kV plate
    }

    // 5. 5um Air Bearing Differential Pressure Lock
    maintain_bearing_hepa_purge_kpa(45.0f);       // Always +45 kPa above chamber peak
}
```
