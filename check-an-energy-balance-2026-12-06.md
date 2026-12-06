**Verdict:** `UNMEASURED` / `ARITHMETIC-ONLY` / `PELLET-FUELED`

### 1. Is it a real, functional design?
**Not yet.** Every figure in `CPC-OPERATING-EVALUATION-v1.md` is **modelled and unmeasured**. Until bench gates **G1** (starting with the desorption watts-per-litre test), **FT-19**, and **M1–M4** pass, this is a desk consistency check, not a proven machine. On the document's own numbers, Modes B and C are net water consumers ($-2,478\text{ L/yr}$) and financially negative at $\$120/\text{t}$ pellet, while Mode A's economics depend entirely on unmeasured diesel displacement and an unstated heating value for P05.

---

### 2. Energy Balance Check (Arithmetic)

* **Airflow & Inlet Concentration:**
  * Stated airflow: $76.5\text{ m}^3/\text{h} = 0.02125\text{ m}^3/\text{s}$ ($\approx 91.8\text{ kg/h}$ at $1.2\text{ kg/m}^3$).
  * **Missing:** Inlet pollutant/VOC/PM concentrations, temperature, and relative humidity. Ambient air pollutants carry negligible chemical energy; the thermodynamic ceiling is chemical energy in from the fuel/feedstock.
* **Heating Value & Conversion Efficiency (Unstated LHV):**
  * **Mode A** ($47\text{ g/h}$ P05 $\rightarrow 185\text{ W}$ gross, $90\text{ W}$ net):
    * Even at an impossible $100\%$ conversion, $185\text{ W} / 0.047\text{ kg/h} = 3,936\text{ Wh/kg}$ ($14.17\text{ MJ/kg}$).
    * Assuming diesel-grade P05 ($\approx 43\text{ MJ/kg} = 11.94\text{ kWh/kg}$): thermal input $= 0.047 \times 11,944 = \mathbf{561.4\text{ W}}$.
    * Implied efficiency: $\mathbf{33.0\%}$ gross electrical, $\mathbf{16.0\%}$ net.
    * **Red flag:** $185\text{ W}$ gross electric $+ 383.84\text{ W}$ recuperator water duty $= \mathbf{568.8\text{ W}}$, which already exceeds the entire $561.4\text{ W}$ thermal input before accounting for exhaust heat, wall losses, or heating $91.8\text{ kg/h}$ of air (heating that air by just $20\text{ K}$ without recuperation takes $91.8 \times 1.005 \times 20 / 3.6 = \mathbf{512.6\text{ W}}$). Unless the $383.84\text{ W}$ is latent heat recovered *by condensing the steam inside the loop*, Mode A's thermal balance does not close.
  * **Modes B & C** ($254.3\text{ g/h}$ P01 $\rightarrow 580\text{ W}$ gross, $485\text{ W}$ net):
    * Assuming clean plastic ($\approx 40\text{ MJ/kg} = 11.11\text{ kWh/kg}$): thermal input $= 0.2543 \times 11,111 = \mathbf{2,825.6\text{ W}}$. Implied efficiency $= \mathbf{20.5\%}$ gross, $\mathbf{17.2\%}$ net.
    * Assuming RDF/biomass ($\approx 18\text{ MJ/kg} = 5.0\text{ kWh/kg}$): thermal input $= \mathbf{1,271.5\text{ W}}$, requiring $\mathbf{45.6\%}$ gross electrical efficiency—unrealistic at sub-kW scale.
* **Water & Latent Heat Duty:**
  * Injected water: $0.54\text{ L/h}$ in all modes.
  * Sensible + latent heat to vaporise $0.54\text{ L/h}$ from $25^\circ\text{C}$ to $100^\circ\text{C}$ steam:
    $$0.54 \times \frac{(4.184 \times 75) + 2,257}{3.6} = \mathbf{385.6\text{ W}}$$
    (This matches the document's $383.84\text{ W}$ recuperator figure: $383.84 / 0.54 = 710.8\text{ Wh/L}$.)
  * In Mode B, $0.54\text{ L/h}$ goes in and $0.214\text{ L/h}$ comes out ($-0.326\text{ L/h}$). Uncondensed vapour leaving the stack at $0.326\text{ L/h}$ carries away $0.326 \times 2,257 / 3.6 = \mathbf{204.4\text{ W}}$ of latent heat.
* **Parasitic Loads:**
  * Stated as $95\text{ W}$ (Modes A/B) and "$95\text{ W} + \text{loop}$" (Mode C).
  * **Unverified:** There is no component breakdown for the $76.5\text{ m}^3/\text{h}$ blower, $67.2\text{ kV}$ DBD supply, UV lamp, ion grid, water pump, SCR dosing, and controls. Mode C's loop load is unquantified.

---

### 3. What Must Be Measured (Before Any Claims)
1. **Desorption / vaporisation $\text{W/L}$ (G1 test 1):** Actual thermal and electrical power consumed per litre of injected water, and actual condenser recovery.
2. **Feedstock LHV & mass flow:** Bomb calorimetry ($\text{MJ/kg}$) of P01 and P05, plus steady-state feed rate ($\text{g/h}$).
3. **Airflow, $\Delta P$, and gas speciation:** Measured $\text{m}^3/\text{h}$ across loaded filters/DBD/CaO/SCR, plus inlet and outlet VOCs, PM1, $\text{CO}$, $\text{NO}_x$, and $\text{O}_3$.
4. **Parasitic power budget:** Direct watt-meter readings on every load (blower, HV DBD, UV, ion grid, pumps, Mode C loop).
5. **Water balance & potability/effluent quality:** Condensate $\text{L/h}$ vs. injection $\text{L/h}$, plus TOC, pH, metals, and nitrates before calling the output "clean water."

**Safety & Uncertainty Flags:**
* **$67.2\text{ kV}$ no-load DBD** ($135\text{ mm}$ creepage) with injected water/condensate presents a severe tracking/arcing hazard.
* **$\text{O}_3$ and $\text{CO}$ breakthrough** if the $2,000\text{ h}$ / $4,000\text{ h}$ catalysts foul or degrade; requires automated shutoffs.
* **$\text{CaO}$ + water** is exothermic and produces caustic sludge.
* **No financial returns or payback are guaranteed**; Mode B/C lose money on the stated numbers, and Mode A is unverified.

---

### 4. How to Improve It (Simplest Path That Obeys Physics)
Radicals and water only raise conversion of the feed's own chemical energy; they cannot create energy. To remediate air, water, and waste while outputting clean air, clean water, and electricity:
1. **Cut or eliminate the $0.54\text{ L/h}$ water injection** unless G1 proves it is strictly required. Dropping it removes $\sim 384\text{ W}$ of latent heat duty and stops Mode B from being a net water consumer.
2. **Add a true condensing heat exchanger** on the exhaust so any steam formed (from moisture or hydrocarbon combustion) condenses against incoming air/water—recovering latent heat and producing liquid water instead of venting $204\text{ W}$ of steam.
3. **Decouple high-energy waste-to-power from air/water polishing:** Feed high-calorific industrial waste (gate-fee plastics/solvents) into the thermal/power stage, and use the recovered waste heat and surplus electricity to drive the air/water remediation stage—rather than forcing a single $76.5\text{ m}^3/\text{h}$ pod to do both on $47\text{ g/h}$ of fuel.
4. **Pass G1, FT-19, and M1–M4 on a single instrumented bench unit** before quoting 56-pod containers or fleet payback.