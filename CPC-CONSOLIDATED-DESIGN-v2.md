COOL POWER CORE · CONSOLIDATED DESIGN v2
Supersedes v1. Air-line donor changed from the V2.0 manual to v35.

CHANGE FROM v1: v35 replaces V2.0 as the air-line source. Its BOM/SUB/ANG scheme,
nine-stage order, tolerance table, parametric ratios, load-shedding logic and
sealed-habitat tier are all adopted. V2.0 is demoted to the water polish chain
and the ejector only. Bores recomputed against v35 airflow. All six design bases
from v1 stand unchanged.

## 1. Design bases — unchanged

383.84 W is recovered output, counted once, in the recuperator. Duty per class
6,000 / 7,600 / 8,760 h. Feed only P01–P05 at 254.3 / 247.3 / 742 / 303.8 /
40.4 g/h. Electrical 495 gross, 485 net, 95 W parasitic itemised. Capex in four
labelled columns. ΔHvap 41,300 J/mol.

## 2. Modes — unchanged

A: air, parasitic, no pellet, host exhaust or external power.
B: pellet, standalone, self-powered.
C: ECLSS.
Mode is a selector on one core.

## 3. Geometry — v35 ratios, corrected bores

Keep every v35 parametric ratio (bellmouth 1.85 Db, throat 0.42 Db, NTP 1.35 Db
diameter and 3.20 Db length, stroke 2.40 Db total, splitter 0.75 Db, aerogel
0.45 Db, fin pitch capped). Replace only Db:

| Tier | Db | Swept at 50 Hz, VE 0.85 | Airflow target |
|---|---|---|---|
| 1 | 68 mm | 76.6 m³/h | 76.5 |
| 2 | 104 | 271.0 | 271.8 |
| 3 | 143 | 693.5 | 696.4 |
| 4 | 294 | 6,108 | 6,115 |

Stroke follows 1.20 Db, so Tier 1 is 68 × 81.6 and Tier 4 is 294 × 352.8.
Compression 30:1, peak 3.04 MPa, 5 µm air bearings, 135 mm creepage (2.0× at
67.2 kV no-load).

Frequency is fixed at 50 Hz in all tiers. This is the mechanical choice: a 405 Hz
Tier 1 piston is a wear item.

## 4. Fuel — the v35 gap, closed

v35 Stage 5 claims autoignition "without external hydrocarbon fuel". At AFR
725:1 that is not true. Three fills, in order:

1. **Host exhaust** (Mk3.4 Coandă collar). Pellet-free. Mode A.
2. **P05 trickle** at ~47 g/h for standalone Mode A. 90 W.
3. **P01 at 254.3 g/h.** Mode B and C. 485 W net.

The plasma floor alone treats air and makes water; it does not net-generate.

## 5. Heat rejection — new

The condenser must shed 2.5–2.9× internal generation. Segregated dry cooler,
isolated from process air, on every tier above 1. Tier 1 uses a rear fin stack
and accepts derating above 35 C ambient. Tier 3 in a sealed habitat rejects to
cabin air, which is correct there and only there.

Fin pitch capped at 6 mm minimum growth; fin height and count carry scale.

## 6. Exhaust chemistry — new

Gas-side alkali cartridge (CaO or CaCO3) between the splitter and the exhaust ion
polisher, to neutralise HNO3 and H2SO4 aerosol. The condensate-side calcite bed
stays and does not substitute for it. CO catalyst added beside the ozone
destructor.

PM claim is PM1, not PM0.1, unless a dedicated charger is added ahead of the grid.

## 7. Water chain — v35 with the V2.0 polish

Venturi → DBD → condenser → 0.45 µm → GAC → calcite/magnesia → pH 7.2–7.6 →
TDS <15 ppm → UV. Ozone destructor. Combustion water 0.214 L/h net in Mode B/C;
Mode A yields from ambient only.

## 8. Oxygen chain — unchanged from v1

No O2 in v35 either. Electrolysis of the machine's own water, 5.0 kWh/kg O2,
1.125 kg water per kg O2, 99.5% through deoxo and dryer. H2 to the CO2 reactor.

The core does not make oxygen. It makes the water and the power.

## 9. CO2 chain — unchanged from v1

Zeolite swing at 1.5 kWh/kg. Bosch at 650 C. CaO only for marine single-pass.

## 10. Power density — why ECLSS uses Mode B, not Tier 3

| | Volume | Output | Density |
|---|---|---|---|
| Pellet pod | 0.0336 m³ | 485 W | 14.4 kW/m³ |
| v35 Tier 3 | 0.316 m³ | 460 W | 1.46 kW/m³ |

The pellet pod is 10× the power density. A habitat uses Tier 3 for air treatment
and Mode B cores for power. v35 Tier 3 does not replace the pellet core in ECLSS.

## 11. Materials, control, test — as v1

316L, Sm2Co17 space variant, aerogel, graphene-copper condenser, PDMS, LTO.
100 Hz ECU, ERR-P05 on the 200–850 nm spectrometer at 435/766 nm inside 10 ms,
AS7341 separate. QA-01 to FAT-01 alignment, QA-07 floor at 485 W, QA-03 on the
100 V part, FAT-05 relabelled to the collar slipstream.

## 12. Open items

1. Tier 4 dry cooler sizing at 40 C ambient.
2. Bosch fouling life.
3. Gas-side alkali consumption rate — unmeasured.
4. PM1 vs PM0.1 charger decision.
5. M-21–M-47 and M-52–M-92 still unevidenced.

