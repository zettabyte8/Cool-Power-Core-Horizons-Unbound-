COOL POWER CORE · SYSTEMS AND BUILD MANUAL v1
Consolidated Design v2. Tier 1 worked in full; other tiers by ratio.

## 0. How to read this

Twelve sections. Each has a purpose, a working principle, its interfaces, its
dimensions, its materials and tolerances, its failure mode and its service. Every
dimension scales from Db by the ratio in brackets. Tier 1 Db = 68 mm.

## 1. Intake and density control

**Purpose.** Move 76.5 m³/h and hold throat conditions.
**How.** Blower primary at 38 Pa, passive ejector secondary at 38–45% of flow.
Ejector uses the exhaust jet as the motive stream, so a fan failure drops the
machine to 38–45% rather than to zero.
**Interface.** In to S2, out to S12 for flow and pressure.
**Dimensions.** 90 mm duct, bellmouth flange 126 mm [1.85 Db].
**Material.** 316L.
**Tolerance.** Duct bore ±0.5 mm, flange flatness 0.2 mm.
**Failure.** Ejector clog → throughput falls to blower-only; the ECU derates and
raises the LED load to burn surplus.
**Service.** Duct swab 2,000 h.

## 2. Bellmouth and pre-swirl

**Purpose.** Accelerate without separation; impart pre-swirl.
**How.** 1.85 Db radius bellmouth, ANG-01 at 14.0° ±0.5°. The pre-swirl reduces
the tangential work the vortex chamber must do.
**Dimensions.** Bellmouth 126 mm, throat 28.6 mm [0.42 Db], converging length
62 mm.
**Material.** 316L, 0.8 mm wall.
**Tolerance.** ANG-01 ±0.5°, throat roundness 0.05 mm.
**Failure.** Separation at the throat → flow noise and 15% loss.
**Service.** Visual 4,000 h.

## 3. Vortex cavitation chamber

**Purpose.** Drop local pressure below vapour pressure and flash the injected
water into a 4.2 µm aerosol.
**How.** Tangential jet at 60 m/s into a 46 mm chamber. Swirl number 0.84 against
a critical 0.60, so the vortex is stable. Core pressure falls to 28.4 kPa against
a vapour pressure of 70.14 kPa at 90 °C — a 72% depression, well into flashing.
Dynamic head 1,796 kPa at the jet, so σ = −0.023. Bubble collapse does the
atomisation; no piezo, so no piezo wear.
**Interface.** Water injection 0.54 L/h at 90 °C, 0.150 g/s. Out to S4.
**Dimensions.** Chamber 46 mm bore × 88 mm, tangential inlet 8 mm, 30° swirl
(ANG-04 ±0.2°).
**Material.** RBSiC liner, 316L body.
**Tolerance.** Inlet tangency ±0.3°, liner bore ±0.05 mm.
**Failure.** Swirl collapse at S < 0.60 → droplets rise to 50 µm, cracking falls
about 20%.
**Service.** Liner inspection 8,000 h.

## 4. NTP DBD reactor

**Purpose.** Crack and oxidise VOCs and odour before combustion.
**How.** 13.2 mm gap, alumina barrier 3.2 mm, 33.6 kV from the CW string at
100 kHz, 45 ns pulses, 20 W average. E/N 145 Td at 420 K. Residence 3.8 ms axial,
extended 2.4× by the swirl. Modelled 98.4% conversion. Ozone co-produced at
0.84 g/h and destroyed downstream.
**Interface.** In from S3, out to S5.
**Dimensions.** Inner diameter 91.8 mm [1.35 Db], discharge length 218 mm
[3.20 Db].
**Material.** Alumina 96%, 316L shell, Inconel 718 electrodes.
**Tolerance.** Gap 13.2 ±0.1 mm, barrier thickness 3.2 ±0.05 mm.
**Failure.** Barrier puncture → arc, ozone collapses, ECU trips on overcurrent.
**Service.** Barrier stack 8,000 h.

## 5. Free-piston compressor and combustor

**Purpose.** Compress to 30:1 and autoignite.
**How.** Opposed pair, 68 mm bore × 81.6 mm stroke each, 50 Hz on gas springs, 5 µm
air bearings. Peak 3.04 MPa, 1,115 K adiabatic. Pellet enters at the clamp.
LTO preheat raises the clamp above the Paschen-correct point for cold start.
**Interface.** In from S4 and S10, out to S6.
**Dimensions.** Bore 68 mm, stroke 81.6 mm, total opposed stroke 163 mm [2.40 Db].
**Material.** Si3N4 bore liner, DLC coating, 316L shell.
**Tolerance.** Bore ±0.01 mm, roundness 0.005 mm, spring preload ±2%.
**Failure.** Bearing air loss → piston contact, seizure inside 30 s.
**Service.** Bearings 25,000 h, full rebuild 25,000 h.

## 6. Thermal splitter and recuperator

**Purpose.** Take 383.84 W back to the reservoir and send the rest to the
condenser.
**How.** Splitter at 51 mm [0.75 Db] divides the exhaust. The recuperator
transfers 40.79 W sensible and 343.05 W latent into the 90 °C reservoir.
**Dimensions.** Splitter 51 mm, recuperator plate stack 40 × 120 mm, 12 plates at
6 mm pitch.
**Material.** 316L, graphene-on-copper plates.
**Tolerance.** Plate gap 6 ±0.2 mm.
**Failure.** Splitter stuck → water duty met from pellet, water output halves.
**Service.** Plate clean 4,000 h.

## 7. Condenser

**Purpose.** Condense 0.214 L/h net.
**How.** Graphene-on-copper, dropwise, on the segregated dry cooler circuit. Must
shed 2.5–2.9× internal generation.
**Dimensions.** 180 × 140 mm face, fin pitch 6 mm, fin height 22 mm, 9 fins.
**Material.** Copper, graphene monolayer, 316L frame.
**Tolerance.** Fin pitch ±0.2 mm.
**Failure.** Fouling → condensing temperature climbs, water falls.
**Service.** Fin wash 2,000 h.

## 8. Water polish train

**Purpose.** Bring condensate to pH 7.2–7.6 and TDS <15 ppm.
**How.** 0.45 µm → GAC → calcite/magnesia → UV. Ozone destructor before discharge.
**Dimensions.** 320 mm train length, 25 mm cartridges.
**Material.** 316L, food-grade media.
**Tolerance.** Cartridge seal 0.1 mm.
**Failure.** Media exhaustion → pH drift, TDS rise.
**Service.** Filter 500 h, GAC and calcite 720 h, UV 9,000 h.

## 9. Exhaust polish

**Purpose.** Neutralise acids, destroy ozone and CO.
**How.** Gas-side CaO cartridge at 5.7 g/h, SCR urea at 2.8 g/h, CO catalyst,
ozone destructor, ion polisher at <15 Pa. PM1 capture only.
**Dimensions.** 260 mm stack, 40 mm bore.
**Material.** 316L, MnO2/CuO ozone media, Pt/Pd CO catalyst.
**Tolerance.** Cartridge seat 0.2 mm.
**Failure.** CaO exhaustion → acid slip; destructor breakthrough → ozone odour.
**Service.** CaO and urea 720 h, destructor 2,000 h, CO catalyst 4,000 h.

## 10. Pellet feed and pelletizer

**Purpose.** Meter 254.3 g/h to the clamp.
**How.** 3.0 mm die, 12 mm pellet, 0.390 g, 0.192 Hz. 15 W drive. Binder 33%,
extrusion water 6%, stearate 0.4 g/h.
**Dimensions.** Die 3.0 mm, pellet 3.0 × 12.0 mm, hopper 1.2 L.
**Material.** Hardened 440C die, 316L hopper.
**Tolerance.** Die bore ±0.02 mm, pellet mass ±5%.
**Failure.** Die wear → pellet mass drift, clamp misfeed.
**Service.** Die 2,000 h, hopper clean 720 h.

## 11. Electrical

**Purpose.** Make and deliver power.
**How.** 8-stage Cockcroft-Walton to 67.2 kV no-load, 33.6 kV at 20 W, 70.8 pF per
stage. 800 V bus, 48 V logic, 24 V actuators, 400 V export. IPT015N10N5 low-side,
18.23 V peak (5.49× on 100 V). 2 oz copper, 5.5 mm PDMS potting, 135 mm slotted
creepage.
**Dimensions.** Board 180 × 110 mm, CW zone 68–176 mm.
**Material.** FR4 2 oz, PDMS Sylgard 184.
**Tolerance.** Creepage 135 ±2 mm, potting 5.5 ±0.2 mm.
**Failure.** PDMS void → tracking. Overcurrent trip at 1.4× rated.
**Service.** Repot 25,000 h, electrodes 12,000 h.

## 12. Control and safety

**Purpose.** 100 Hz ECU, mode logic, telemetry.
**How.** STM32H743, 10 ms frame, 3.50 ms used, 65% headroom. ERR-P05 on the
200–850 nm spectrometer at 435/766 nm, <10 ms, locking out virgin biomass. AS7341
photometry separate. 0.2 Hz ECDSA-P256 signed roots, Ed25519, 90 KB/day.
Load shed 65% HV / 35% LV.
**Dimensions.** 120 × 80 mm board, shielded.
**Tolerance.** Clock ±20 ppm.
**Failure.** Spectrometer loss → ERR-P05 defaults to accept-and-log.
**Service.** Calibration annual.

## 13. ECLSS add-on

Electrolyser (5.0 kWh/kg O2), zeolite swing (1.5 kWh/kg), Bosch reactor at 650 °C,
deoxo, dryer. Adds 27 kg and 0.29 m³. One pod per crew member plus one spare.

## 14. Assembly

Bellmouth to chamber at 42 N·m on the V-band. Chamber to NTP on the alumina seat,
gap set by shim. NTP to piston on the clamp. Piston to splitter, splitter to
condenser, condenser to polish train. Electrical last, PDMS pot before first
power. Leak check 50 kV hipot at ≤5.0 µA, 10 GΩ.

## 15. Envelope and mass by tier

| Tier | Envelope | Mass | Container fit |
|---|---|---|---|
| 1 | 700 × 320 × 300 mm | 52 kg | 56 per 20-ft |
| 2 | 1,070 × 490 × 460 | 180 | 12 per 20-ft |
| 3 | 1,470 × 675 × 630 | 460 | 6 per 40-ft |
| 4 | 3,020 × 1,385 × 1,300 | 4,100 | 1 per 20-ft; building only |

Tier 4 will not containerise. Containers use Tier 1.

