# COOL POWER CORE (v35.0): Engineering, Fabrication & Operations Manual
**Designer:** Thomas G. Coleman  
**Version:** 35.0 (Production Baseline)  
**Operational Goal:** Continuous, self-powered air purification and potable water condensation with zero external emissions and zero net electrical export.

---

## 1. Nine-Stage Thermodynamic & Remediation Cycle

### Stage 1: Electrostatic Intake Capture (`SUB-01`)
* Unfiltered, humid, polluted ambient air is drawn past a **316L Stainless Steel + CVD Monolayer Graphene Ion Capture Grid** operating at $8\text{–}12\text{ kV}$ DC.
* Suspended particulates ($PM_{0.1}$ to $PM_{10}$), spores, and aerosols acquire a negative surface charge and precipitate onto grounded graphene collector plates before entering the intake orifice (`ANG-01`: $21.0^\circ$ bellmouth).
* Optional variable-speed **Intake Density Fan (`SUB-02`)** modulates mass flow and chamber mixture density. If the fan is powered down or fails, the system continues running passively via Venturi ejector draft.

### Stage 2: Thermal & Humidity Conditioning (`SUB-03`)
* Pre-cleaned air enters the mixing plenum where it blends with recycled high-heat exhaust gas and vapor drawn from a **$90^\circ\text{C}$ Water Reservoir** housed in borosilicate-lined titanium wrapped in silica-graphene gas-infused aerogel (`SUB-12`).
* Raising inlet specific humidity provides the water mass required for downstream radical generation and boosts latent heat recovery.

### Stage 3: Hydrodynamic Cold-Steam Cavitation (`SUB-04`)
* The warm, humidified mixture accelerates through a **Reaction-Bonded Silicon Carbide (RBSiC) Venturi Cavitation Chamber** (`ANG-02`: $21.0^\circ$ convergent cone; `ANG-03`: $7.0^\circ$ divergent diffuser).
* Static pressure at the throat drops below local vapor pressure, nucleating micro-bubbles that implode in the diffuser, shearing liquid droplets into a sub-micron **cold-steam aerosol** while generating localized hydroxyl radicals ($^\bullet OH$).

### Stage 4: Non-Thermal Plasma (NTP) Radicalization (`SUB-05`)
* Cold-steam mist enters a Dielectric Barrier Discharge (DBD) **Alumina ($Al_2O_3$) + Graphene-Copper Mesh NTP Chamber** fitted with helical swirl vanes (`ANG-04`: $30.0^\circ$ axial pitch; `ANG-05`: $12.0^\circ$ radial cup).
* High-voltage nanosecond pulses ($12\text{–}18\text{ kV}$) dissociate $H_2O$ and $O_2$ into **atomic hydrogen ($H^\bullet$)**, **hydroxyl radicals ($^\bullet OH$)**, and **ozone ($O_3$)**.
* VOCs, $NO_x$, $SO_x$, carbon monoxide, and pathogens undergo rapid radical oxidation into benign water vapor, trace $CO_2$, and mineralized salts.

### Stage 5: Free-Piston Opposed-Piston (FPOP) Autoignition Core (`SUB-06`, `SUB-07`)
* The radical-primed cold-steam charge enters a **Silicon Nitride ($Si_3N_4$) / Diamond-Like Carbon (DLC)** cylinder via $45.0^\circ$ tangential scavenging ports (`ANG-06`).
* Dual opposed **Carbon-Carbon / Zirconia-crowned free pistons** compress the charge symmetrically ($18:1$ to $24:1$ compression ratio).
* High concentrations of $H^\bullet$, $^\bullet OH$, and $O_3$ trigger homogeneous low-temperature **compression autoignition**, releasing thermal and acoustic pressure pulses without crankshafts, spark plugs, or external hydrocarbon fuel.

### Stage 6: Multi-Modal Solid-State & Turbo Harvesting (`SUB-08`, `SUB-09`, `SUB-10`)
* **Pyroelectric + TEG Hybrid Array (`SUB-08`):** PMN-PT single-crystal pyroelectric layers capture rapid combustion temperature transients ($dT/dt$), while $Bi_2Te_3$/Skutterudite thermoelectric modules harvest steady spatial heat flux ($\Delta T$) across the cylinder wall.
* **PZT-8 Piezoelectric Stacks (`SUB-09`):** Mounted at bounce-chamber end-stops and cylinder head mounts to convert mechanical shock, vibration, and acoustic pressure spikes into AC/DC pulses.
* **Exhaust Micro-Turbocharger (`SUB-10`):** Inconel 718 turbine on oil-free $Si_3N_4$ ceramic bearings extracts residual exhaust expansion energy to drive a brushless micro-alternator and assist intake compression.

### Stage 7: Thermal Exhaust Bifurcation (`SUB-11`)
* Exhaust passes through a Coanda-effect thermal splitter wye (`ANG-07`: $25.0^\circ$ high-heat branch; `ANG-08`: $15.0^\circ$ low-heat branch).
* **High-Heat Stream:** Routed back to the intake mixing plenum and $90^\circ\text{C}$ reservoir heat exchanger to sustain pre-heating and passive ejector suction.
* **Low-Heat Stream:** Routed to the condensing and cleaning loop.

### Stage 8: Condensation, Mineralization & Exhaust Polishing (`SUB-13`, `SUB-14`)
* Low-heat vapor enters a **Laser-Textured Copper + Superhydrophobic Graphene Condenser** (`ANG-09`: $32.0^\circ$ drainage fin slope). Dropwise condensation sheds pure distilled water into a **Coconut Carbon + Calcite/Magnesia Remineralization Bed** (`SUB-14`), outputting balanced potable water ($	ext{pH } 7.2\text{–}7.6$).
* Remaining scrubbed air passes through an **Exhaust Ion Capture Grid** (`ANG-10`: $18.0^\circ$ louver angle) to trap any residual sub-micron aerosols before release.

### Stage 9: Tri-Rail Power Split & Zero-Export Dissipation
* Harvested electrical power is rectified and split into three DC rails:
  1. **High-Voltage Rail ($8\text{–}18\text{ kV}$):** Powers Intake/Exhaust Ion Capture Grids and NTP Reactor.
  2. **Medium-Voltage Rail ($12\text{–}48\text{ V}$):** Powers Intake Density Fan, internal cooling/circulation fans, and high-output LED illumination banks.
  3. **Low-Voltage Rail ($3.3\text{–}5\text{ V}$):** Powers the Touchscreen HMI, timing/mixture microcontroller, and optical/pressure sensors.
* **Zero-Export Guarantee:** Whenever harvested power exceeds purification demand, the controller routes surplus wattage into internal **LED illumination banks and auxiliary air-mixing fans**, converting excess electrical byproduct into useful light and internal thermal/convective balance.

---

## 2. Passive Fail-Safe Operation (Zero-Fan / Zero-External-Power Mode)
1. **Fluidic Ejector Loop:** Recycled high-heat exhaust injected into the $21.0^\circ$ Venturi throat creates a continuous sub-atmospheric pressure zone that draws ambient air through the intake grid without mechanical fan assistance.
2. **Automatic Load Shedding:** Upon detecting intake fan stoppage or zero external power, the controller isolates the Medium-Voltage rail (turning off auxiliary fans and dissipation LEDs) and directs $65\%$ of harvested solid-state power to the High-Voltage rail (Plasma + Ion Grids) and $35\%$ to the Low-Voltage rail (Sensors + HMI).
3. **Continuous Reduced Output:** The system stabilizes at $38\%–45\%$ of rated air and water throughput indefinitely until normal fan control is restored.

---

## 3. Five-Phase Assembly Sequence
1. **Phase 1 — Core Chamber & Piston Stack:** Seat $Si_3N_4$ cylinder liner (`SUB-06`), install opposed free pistons (`SUB-07`), and torque PZT-8 end-stop stacks (`SUB-09`) to $42\text{ N}\cdot\text{m}$.
2. **Phase 2 — Solid-State Thermal Harvester Bonding:** Apply high-temperature silver-graphene thermal interface paste and clamp PMN-PT + TEG modules (`SUB-08`) around the cylinder exterior.
3. **Phase 3 — Upstream Conditioning & Plasma Assembly:** Bolt the RBSiC Venturi nozzle (`SUB-04`) to the alumina NTP reactor (`SUB-05`), connect the $90^\circ\text{C}$ titanium reservoir (`SUB-03`), and mount the intake ion grid (`SUB-01`).
4. **Phase 4 — Exhaust Splitter, Turbo & Condenser Loop:** Install the micro-turbocharger (`SUB-10`), Coanda thermal splitter (`SUB-11`), graphene condenser (`SUB-13`), remineralization bed (`SUB-14`), and exhaust ion grid (`SUB-15`).
5. **Phase 5 — Aerogel Encapsulation & HMI Commissioning:** Wrap all hot-side assemblies in silica-graphene gas-infused aerogel (`SUB-12`), wire the Tri-Rail power board and touchscreen HMI (`SUB-16`), and verify passive draft startup.
