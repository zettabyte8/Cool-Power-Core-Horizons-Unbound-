# Project Cool Power Core — Version 35.0 (v35)

**Principal Designer:** Thomas G. Coleman  
**System Classification:** Self-Powered Atmospheric Water Harvester & Closed-Loop Air Remediation Engine  
**Primary Outputs:** Potable Mineralized Water + Zero-Pollution Purified Air (Zero Net Electrical Export)

---

## Overview
Version 35.0 (`v35`) unifies the nine-stage thermodynamic, electrochemical, and mechanical subsystems of **Project Cool Power Core** into a standardized, scalable architecture. The system draws in humid, polluted ambient air, strips particulates via an intake ion capture grid, conditions humidity via a $90^\circ\text{C}$ water reservoir and Venturi cold-steam cavitation chamber, dissociates contaminants in a Non-Thermal Plasma (NTP) reactor ($H^\bullet$, $^\bullet OH$, $O_3$), and sustains autoignition inside a Free-Piston Opposed-Piston (FPOP) combustion chamber.

Solid-state Pyroelectric + TEG arrays, PZT piezoelectric stacks, and an exhaust micro-turbocharger harvest thermal, acoustic, and kinetic energy into a **Tri-Rail DC Power Bus (High / Medium / Low)**. Excess electrical output is intentionally dissipated internally via high-output LED arrays and auxiliary circulation fans so the unit remains strictly an air purifier and dehumidifier rather than an external power generator.

---

## Repository Structure (`v35`)
* `README.md` — System overview, stage summary, and version 35 release notes.
* `docs/Cool_Power_Core_v35_Engineering_Manual.md` — Complete theory of operation, thermodynamic cycle, passive fail-safe mechanics, assembly phases, and safety protocols.
* `bom/Bill_of_Materials_v35.csv` — Standardized 16-item component manifest (`SUB-01` to `SUB-14`) specifying graphene composites, ceramics, and gas-infused aerogels.
* `geometry/CAD_Dimension_Sheet_v35.md` — Parametric dimensions across four scale tiers (Personal, Vehicle, Spacecraft/Deep-Sea, Municipal) and invariant flow angles.
* `geometry/Nozzle_and_Chamber_Angles_v35.csv` — Machine-readable table of invariant angles (`ANG-01` to `ANG-10`) and manufacturing tolerances.
* `firmware/Control_Firmware_Logic_v35.txt` — Touchscreen HMI state machine, timing/mixture control rules, and tri-rail load balancing specification.
* `firmware/hmi_controller_v35.py` — Executable Python simulation of the v35 tri-rail power balancer, intake fan density modulator, and passive fail-safe mode.
* `maintenance/Preventive_Maintenance_Schedule_v35.csv` — Multi-year inspection and service schedule mapped to subsystem IDs.

---

## What's New in v35
1. **Unified Subsystem & Angle Indexing:** Every component (`SUB-01`–`SUB-14`) and aerodynamic angle (`ANG-01`–`ANG-10`) is cross-referenced across BOM, CAD, firmware, and maintenance logs.
2. **Enhanced Passive Venturi Ejector Tuning:** Refined $21.0^\circ$ convergent and $7.0^\circ$ divergent cavitation geometry to guarantee continuous operation at $38\%–45\%$ baseline throughput when the variable-speed intake fan is off or unpowered.
3. **Tri-Rail Zero-Export Load Balancing:** Explicit proportional allocation across High-kV (Plasma/Ion Grids), Medium-V (Fans/LED Dissipation), and Low-V (Touchscreen HMI/Sensors) rails.
