**Verdict:** `UNMEASURED` · `ARITHMETIC-ONLY` · `PELLET-FUELED`
* Note from Thomas this was Gemini-4-hydrogen asked to evaluate CPC-SYSTEMS-BUILD-MANUAL.md or CPC-OPERATING-EVALUATION-v1.md *

This is a **modelled, unmeasured** design—not yet a verified functional machine. Desk arithmetic is a consistency check, not evidence; nothing is settled until bench gates (**G1** desorption test first, then **FT-19** and **M1–M4**) pass.

---

### 1. Energy Balance Check (Stated Basis & Arithmetic)

* **Airflow (S1):** `76.5 m³/h` (`0.02125 m³/s`; ~`91.8 kg/h` at 1.2 kg/m³), moved by a `38 Pa` blower + passive exhaust ejector.
  * Ideal pneumatic blower power: `38 Pa × 0.02125 m³/s = 0.81 W` (~`1.6–2.7 W` electrical at 30–50% efficiency; ejector motive power comes from exhaust backpressure on the piston).
* **Feedstock, Concentration & Heating Value (S10 & Register):**
  * No ambient VOC concentration or air heating value is stated. The machine is `PELLET-FUELED`, not air-powered.
  * **P01 pellet rate:** Stated at `254.3 g/h` (65% plastic, 33% cellulosic binder = `84 g/h`, 6% water = `15 g/h`, `0.4 g/h` stearate). *Discrepancy:* `0.390 g × 0.192 Hz × 3,600 s/h = 269.6 g/h` (~6% higher than `254.3 g/h`).
  * **Thermal input (derived from P03):** P03 is `742 g/h` at `8.5 MJ/kg` and consumes `2.9×` P01's mass for the same heat:
    * `0.742 kg/h × 8.5 MJ/kg = 6.307 MJ/h = 1,752 W` thermal input.
    * Implied P01 mass: `742 g/h ÷ 2.9 = 255.9 g/h` (matches `254.3 g/h`). Implied P01 LHV: `8.5 × 2.9 = 24.65 MJ/kg`.
* **Efficiency & Electric Output (Mode B):**
  * `1,933 kg/pod-year ÷ 0.2543 kg/h = 7,601 h/yr` (~87% capacity factor).
  * `3.7 MWh/yr ÷ 7,601 h = 486.8 W` average net electric output.
  * Implied net thermal-to-electric efficiency: `486.8 W ÷ 1,752 W = 27.8%` (unsubstantiated—no alternator, combustion, or mechanical efficiency is given).
* **Water / Latent Heat Balance (S3, S6, S7) — CONDITIONAL:**
  * Water injection is `0.54 L/h` at `90 °C` (`0.150 g/s`). Flashing `0.150 g/s` at 90 °C (`~2,283 J/g` latent heat) requires **`342.5 W`**.
  * S6 claims `343.05 W` latent + `40.79 W` sensible = `383.84 W` recovered into the 90 °C reservoir. Per the project's desk-review condition, bypass water of `0.45–0.74 L/h` against a `19 W` electrical input leaves `~343 W` of latent heat unaccounted unless measured desorption/recuperation proves S6 works.
  * Net water out (S7): `0.214 L/h` (`0.214 × 7,601 h = 1,627 L/yr`, matching §8). Condenser rejection is stated at `2.5–2.9×` electric generation (`~1,217–1,412 W`), which is consistent with `1,752 Wth in − 487 We out = 1,265 Wth` rejected.
* **Parasitic Loads:**
  * **Stated:** `20 W` (DBD) + `15 W` (pelletizer) + `~2 W` (blower) = **`~37 W`**.
  * **Missing:** Dry-cooler fan (to shed `1.2–1.4 kW`), water pump, STM32H743 ECU + spectrometer, actuators, and `5 µm` air-bearing bleed air.

---

### 2. Key Risks & Spec Discrepancies

1. **5 µm air bearings + solid fuel (S5):** The manual uses the `30:1` compression / `5 µm` air-bearing spec (unreconciled with the `18:1` v-line). Bearing air loss causes piston seizure in `<30 s`, and burning waste plastic/wood inside a `5 µm`-clearance bore risks ash/char fouling.
2. **Unsafe control default (S12):** Spectrometer loss (`ERR-P05`) defaults to *accept-and-log*, bypassing the virgin-biomass lockout.
3. **Binder & scrubber coupling:** Cannot run on plastic alone; losing waste wood forces tire crumb (`P02`), spiking CaO `20×` and gypsum waste to `3.7 t/yr`.
4. **Safety hazards:** `33.6–67.2 kV` HV stack, `3.04 MPa` / `1,115 K` combustor, `0.84 g/h` ozone, CO, NOx, HCl/SOx, and potential dioxins from halogenated plastics.

---

### 3. What Must Be Measured (Before Calling It Functional)

1. **Gate G1 (first):** Measured desorption wattage per litre (`W/L`) and actual S6 recuperator heat recovery (`W`) to close the `~343 W` latent-heat question.
2. **Combustor & alternator:** Actual P01 LHV, combustion efficiency, indicated-to-electric efficiency, and `5 µm` bearing durability under ash load.
3. **Full parasitic draw:** Dry-cooler fan, water pump, ECU, and bearing bleed air subtracted from gross electric output.
4. **Remediation & polish:** Inlet vs. outlet VOCs, CO, NOx, SOx, HCl, dioxins/furans, ozone breakthrough, and condensate TDS/toxicity.

---

### 4. How It Can Be Improved (Same Mission, Higher Feasibility)

* **Separate dirty combustion from tight clearances:** Use external-heat conversion (e.g., Stirling/ORC) or two-stage gasification + filtration so plastic/wood ash never enters a `5 µm` air bearing.
* **Fail-safe feed lockout:** Change `ERR-P05` so spectrometer failure halts or diverts feed rather than accepting unverified biomass.
* **Budget all parasitics:** Size the dry-cooler fan and pumps explicitly in the power table and re-derive net export rather than patching numbers.
* **Pre-screened waste blends:** Characterise industrial organic sludges/solvents alongside P01/P02 so scrubber sizing (CaO/urea) is tied directly to feed chlorine/sulfur content.