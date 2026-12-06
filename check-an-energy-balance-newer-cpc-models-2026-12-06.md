**Verdict:** **UNMEASURED** / **PELLET-FUELED** / **ARITHMETIC-ONLY**

*Note from Thomas this was Gemini-4-hydrogen asked to evaluate mk3 + v35 *

### 1. Is this a real functional design?
**No—not yet.** It is a paper consolidation of competing revisions, not a proven, bench-tested machine. Status is **modelled and unmeasured** until bench gates **G1** (desorption W/L first), **FT-19**, and **M1–M4** pass.
* Do not treat the document's references to "verified equations" or "QA-01–QA-08 passed" as independent verification; `v2` itself flags `M-21–M-47` and `M-52–M-92` as unevidenced.
* The design **cannot** self-power on ambient air pollution (Mode A is a net power consumer or requires host exhaust / P05 pellet trickle). Net electricity only comes from burning pellet fuel (Mode B/C) or coupling to host exhaust.

---

### 2. Energy & Mass Balance Check (Arithmetic)

#### A. Airflow & Swept Volume (`v2` §3 vs `v1` §5)
* **`v1` Tier 1 (`80 × 80 mm`, opposed pair = `160 mm` total stroke, `50 Hz`, `VE = 0.85`):**
  $$\dot{V} = \pi (0.04\text{ m})^2 \times 0.16\text{ m} \times 50\text{ s}^{-1} \times 3600\text{ s/h} \times 0.85 = 123.05\text{ m}^3/\text{h}$$
  *(Matches `v1` table: `123 m³/h`.)*
* **`v2` Tier 1 (`Db = 68 mm`, total stroke `2.40 Db = 163.2 mm`, `50 Hz`, `VE = 0.85`):**
  $$\dot{V} = \pi (0.034\text{ m})^2 \times 0.1632\text{ m} \times 50\text{ s}^{-1} \times 3600\text{ s/h} \times 0.85 = 90.68\text{ m}^3/\text{h}$$
  **Discrepancy:** `v2` §3 lists `76.6 m³/h` (`~0.85 × 90.68`), which appears to apply `VE = 0.85` twice or use an unstated stroke. Every tier in `v2` §3 has this same ~15% arithmetic mismatch.

#### B. Concentration & Air-Only Ceiling (`v1` §3)
* At `1 mg/m³` urban VOC in `120 m³/h` (`0.12 g/h` at `43 MJ/kg`), total chemical power in the air is **1.43 W thermal**.
* At `7.07 m³/h` core flow (`~2.36–2.51 g/s` air), reaching `240 W` thermal (`60 W` electric at 25% efficiency) requires `20 g/h` fuel = `166.7 mg/m³` in `120 m³/h` (`55–333×` urban VOC). The physics ceiling holds: ambient air cannot net-generate.

#### C. Heating Value, Efficiency & Parasitic Loads (`v1` §1, `v2` §1)
* **P01 fuel input:** `254.3 g/h` = `0.07064 g/s`. Against the `mk3-6` `1,752 W` thermal match:
  $$\text{LHV}_{\text{P01}} = \frac{1,752\text{ J/s}}{0.07064\text{ g/s}} = 24.80\text{ MJ/kg}$$
* **Electrical arithmetic contradiction:** Both `v1` and `v2` state `495 W gross, 485 W net, 95 W parasitic`:
  * $495\text{ W} - 95\text{ W} = \mathbf{400\text{ W net}}$ (not `485 W`).
  * Alternatively, $485\text{ W net} + 95\text{ W parasitic} = \mathbf{580\text{ W gross}}$ (not `495 W`).
* **Implied efficiency on `1,752 W` thermal:**
  * If `495 W` gross / `400 W` net: **28.3% gross / 22.8% net**.
  * If `580 W` gross / `485 W` net: **33.1% gross / 27.7% net**.
  * Both are unmeasured; `5 µm` air-bearing blowby and friction losses at `30:1` could drop net output well below `400 W`.
* **Mode A (`47 g/h` P05 trickle):** At `~24.8 MJ/kg`, `47 g/h` is `~324 W` thermal. At `~28%` gross (`90 W` electric), parasitic load (`95 W` in Mode B) leaves `0 W` export.

#### D. Water & Latent Heat (`v1` §6, `v2` §1)
* At $\Delta H_{\text{vap}} = 41,300\text{ J/mol}$ (`2,292.5 J/g`), `0.54 L/h` (`0.15 g/s`) equals **343.9 W** latent heat (matches the `343.05 W` + `40.79 W` sensible = `383.84 W` recuperator figure).
* **Conditional status:** The legacy `0.45–0.74 L/h` water figure against `19 W` input left `~343 W` of latent heat unaccounted. All water-autonomy and Mode A condensation (`0.6 L/h` = `~382 W` latent heat removal) claims remain **CONDITIONAL** until desorption W/L is measured. Condensing `0.6 L/h` from `76.6 m³/h` (`7.8 g/m³`) also requires cooling the airstream below its dew point, which a passive dry cooler at `35–40°C` ambient cannot do.

#### E. ECLSS Balance (`CPC-ECLSS-MASS-BALANCE.md`)
* **Supply mismatch:** `5 × 11.88 kWh/day = 59.4 kWh/day` assumes `495 W` per pod (the *gross* figure), not `485 W` net (`58.2 kWh/day`) or `400 W` net (`48.0 kWh/day`).
* **Stoichiometry:** Electrolysis (`3.78 L` H2O → `3.36 kg` O2 + `0.42 kg` H2 at `16.8 kWh`) and Bosch (`4.0 kg` CO2 + `0.364 kg` H2 → `1.09 kg` C + `3.27 kg` H2O at `4.8 kWh`) balance arithmetically.
* **Critical O2/Fuel Blind Spot:** Burning `30.5 kg/day` of P01 pellet (`~24.8 MJ/kg`) consumes **~60–75 kg/day of O2** and produces **~75–90 kg/day of CO2**—roughly **20×** the 4-crew metabolic load (`3.36 kg/day` O2, `4.0 kg/day` CO2). Mode C cannot run pellet combustion on cabin air, and on Mars there is no atmospheric O2 to run it externally.

---

### 3. What Must Be Measured
1. **G1 (First):** Actual desorption watts-per-litre (W/L) and condensate yield across ambient temperature/RH.
2. **Fuel & Power Balance:** Bomb calorimetry (LHV, sulfur, ash) on P01–P05; measured shaft/electrical power vs. fuel-in and parasitic draw (resolving `495 W` vs `485 + 95 W`).
3. **Swept Volume & Bearings:** Hot-wire/orifice airflow at `50 Hz` (`68 mm` vs `80 mm` bore) and `5 µm` air-bearing blowby/drag at `30:1` (`3.04 MPa`).
4. **Exhaust Stack:** Outlet `O3`, `CO`, `NOx/HNO3`, `SOx/H2SO4`, and `PM1` across the alkali cartridge, CO catalyst, and ozone destructor.
5. **ECLSS Subsystems:** 30-day Bosch carbon-fouling run and PEM electrolyser life on actual polished condensate (`TDS <15 ppm`).

---

### 4. Safety Risks
* **High-Voltage Flashover:** `33.6 kV` CW (`67.2 kV` no-load) operating near condensing acid mist (`HNO3`/`H2SO4`) and `O3`.
* **Mechanical Seizure:** `30:1` compression (`3.04 MPa`) with `5 µm` air bearings in a particulate/ash/condensate stream.
* **Toxic Breakthrough:** Unmeasured alkali cartridge consumption rate risks venting `HNO3`, `H2SO4`, `CO`, and `O3`.
* **Bosch Reactor:** `650°C` `H2`/`CO`/`CO2` with `398 kg/yr` solid carbon accumulation and unmeasured fouling life.

---

### 5. How to Improve It
1. **Separate the Remediation Stack from the `30:1` Piston:** Keep the **Venturi + DBD + condenser + polish chain** as a low-pressure modular remediation unit. Drive the `P01` waste-to-electricity side with a proven, serviceable prime mover (e.g., micro-gasifier + commercial ICE or ORC) rather than a high-risk `5 µm` air-bearing `30:1` free-piston engine.
2. **Fix the Basis & Arithmetic:** Reconcile `495 W` gross vs `485 W net + 95 W parasitic`, correct the `68 mm` swept volume table (`90.7 m³/h`), and size the Tier 4 dry cooler for `40°C` ambient before building.
3. **Decouple ECLSS from Pellet Combustion:** Run Mode C (ECLSS) on external power (solar/nuclear) or externally vented combustion where atmospheric O2 exists—never burn `30.5 kg/day` of carbon/hydrocarbon pellet inside a closed O2/CO2 habitat loop.
4. **Keep Mode A Honest:** Treat Mode A as an externally powered air/water scrubber that only condenses ambient water when air is above its dew point.