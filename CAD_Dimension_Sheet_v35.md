# CAD Dimension & Parametric Scaling Sheet — Cool Power Core (v35)
**Designer:** Thomas G. Coleman  
**Reference Standard:** All linear dimensions scale parametrically from the FPOP Bore Diameter ($D_b$), while all aerodynamic and fluidic angles remain **invariant** across every deployment tier.

---

## 1. Scale Tier Specifications

| Scale Tier | Application Domain | FPOP Bore $D_b$ (mm) | Overall Envelope $L \times W \times H$ (mm) | Airflow Capacity (Fan / Passive) | Potable Water Output (Fan / Passive) | Internal Power Harvested (W) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Tier 1: Personal** | Desktop, Room, Off-Grid Cabin | $32\text{ mm}$ | $380 \times 210 \times 260$ | $45\text{ / }19\text{ CFM}$ | $12\text{ / }5\text{ L/day}$ | $55\text{ W}$ |
| **Tier 2: Vehicle** | EVs, Trucks, RVs, Marine Cabins | $56\text{ mm}$ | $640 \times 340 \times 410$ | $160\text{ / }68\text{ CFM}$ | $42\text{ / }18\text{ L/day}$ | $185\text{ W}$ |
| **Tier 3: Sealed Habitat** | Spacecraft, Submarines, Deep-Sea | $85\text{ mm}$ | $980 \times 520 \times 620$ | $410\text{ / }175\text{ CFM}$ | $110\text{ / }46\text{ L/day}$ | $460\text{ W}$ |
| **Tier 4: Municipal** | City Smog Towers, Industrial Remediation | $240\text{ mm}$ | $2800 \times 1500 \times 1850$ | $3600\text{ / }1520\text{ CFM}$ | $950\text{ / }400\text{ L/day}$ | $3800\text{ W}$ |

---

## 2. Parametric Geometry Ratios (Relative to Bore $D_b$)
* **Intake Bellmouth Entry Diameter (`ANG-01`):** $1.85 \times D_b$
* **Venturi Cavitation Throat Diameter (`ANG-02`/`ANG-03`):** $0.42 \times D_b$
* **NTP Dielectric Chamber Inner Diameter (`ANG-04`):** $1.35 \times D_b$
* **NTP Active Plasma Length:** $3.20 \times D_b$
* **FPOP Total Opposed Stroke ($2 \times S$):** $2.40 \times D_b$
* **Thermal Splitter Throat Width (`ANG-07`/`ANG-08`):** $0.75 \times D_b$
* **Condenser Fin Pitch:** $0.12 \times D_b$ (minimum $2.5\text{ mm}$ capillary clearance)
* **Gas-Infused Aerogel Wall Thickness (`SUB-12`):** $0.45 \times D_b$ (minimum $14\text{ mm}$ on Tier 1)
