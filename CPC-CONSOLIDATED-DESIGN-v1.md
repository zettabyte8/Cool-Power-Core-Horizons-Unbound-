COOL POWER CORE · CONSOLIDATED DESIGN v1
Assembled from Mk0–Mk5.0, the V2.0 manual, the pellet formulations and the
ecosystem spec. Every donor is named in the donor map.

PURPOSE
A machine that runs on air at the lowest pollution input achievable, takes
pellet on demand to supply pollution destruction and output, delivers clean air,
clean water and electricity as the base model, and closes to an ECLSS loop in
the advanced model.

## 1. Design bases — resolved, not carried

These are the six gates from the review, decided here so the build does not
inherit them.

| Gate | Resolution |
|---|---|
| 383.84 W | Recovered thermal output, counted once, in a dedicated exhaust recuperator. Never a "saving". Mk0 baseline restated as net-with-external. |
| Duty | Per class: 6,000 h intermittent, 7,600 h continuous, 8,760 h ECLSS. 7,200 h is retired as a design value and survives only as a labelled mean. |
| Feed | Only P01 254.3 / P02 247.3 / P03 742 / P04 303.8 / P05 40.4 g/h. 269.54, 279 and 0.3502 kg/h struck. |
| Electrical | 495 W gross exhaust-coupled, 485 W net pellet, 95 W parasitic stated per row (65 control, 15 pelletizer, 15 bearings; P03 25 bearings). No other figure is quoted. |
| Capex | Four columns: COGS $985/pod (500-unit RFQ), distributor $1,650, MSRP $2,850, pilot overhead $3,497/pod. Every payback names its column. |
| Enthalpy | ΔHvap 41,300 J/mol for all water duty. ΔHf is retired. |

## 2. Modes

**Mode A — air, parasitic.** Host exhaust or external power. No pellet. Plasma
and condensation run at the floor: 60–90 W, 0.5–0.75 L/h water, 0.0 W export.
Host-exhaust-coupled Mode A is genuinely pellet-free. Standalone Mode A needs
~47 g/h of P05 trickle and is not pellet-free — state that plainly.

**Mode B — pellet, standalone.** Self-powered. P01–P05, 485 W net, 0.214 L/h
water, 254.3 g/h at the P01 design point.

**Mode C — ECLSS.** Continuous, Mode B at full duty, feeding an O2 and CO2 loop.
One pod per crew member plus one spare.

Mode is a selector, not a build variant. Same core, different plumbing.

## 3. Why air alone cannot be the only mode

Tier 1 needs 240 W thermal for 60 W electrical. From 2.51 g/s of air that is
95.6 kJ/kg — 20 g/h of fuel at 43 MJ/kg, AFR ~450:1. Urban VOC is 0.5–3 mg/m³;
20 g/h in 120 m³/h is 167 mg/m³, 50–300× ambient. Tier 4 is worse at AFR
~2,200:1. So the plasma floor treats air but cannot net-generate; the pellet is
the only net source, and host exhaust is the only pellet-free one.

## 4. Fluid path

Three stages, from the V2.0 manual, corrected.

**Stage 1 — intake and density control.** 120 m³/h nominal at Tier 1. Ejector
draft is the passive path at 35–45% and stays. Blower is the active path.

**Stage 2 — Venturi cavitation.** Throat 11.5 mm on a 32 mm inlet, area ratio
7.7, throat velocity 227 m/s for a 31 kPa depression. Water at 90 C has a vapour
pressure of 70.14 kPa against 101.33 ambient — a 68.23% relief on the margin
versus 25 C, which is correct physics and is kept. The throat must be air, not
steam, in Mode A; in Mode B the working fluid is exhaust and the density changes,
so the throat is re-tabulated per mode.

**Stage 3 — DBD and condensation.** 14–18 kV DBD in Mode A; 33.6 kV CW plasma in
Mode B. Both discharge into the graphene condenser.

## 5. Geometry — corrected

The V2.0 tier table was short on swept volume by 3.3× to 15.9× at every tier,
because the bores were scaled on angle rather than displacement. Corrected
square geometry at 50 Hz and 0.85 volumetric efficiency:

| Tier | Bore × stroke | Swept | Airflow | Service |
|---|---|---|---|---|
| 1 | 80 × 80 mm | 123 m³/h | 120 | room, cab, suit port |
| 2 | 125 × 125 | 469 | 450 | building, locomotive |
| 3 | 152 × 152 | 844 | 850 | industrial skid |
| 4 | 368 × 368 | 11,977 | 12,000 | container, habitat |

All within 5% of target. Compression 30:1, peak 3.04 MPa. Opposed pair, gas
springs, 50 Hz resonance, 5 µm air bearings.

Creepage raised from 104 to 135 mm so the no-load margin (67.2 kV) is 2.0× rather
than 1.55×. 5.5 mm PDMS potting, 132 kV dielectric.

## 6. Thermal and electrical

Recuperator takes the 383.84 W (40.79 sensible + 343.05 latent at 0.54 L/h) and
returns it to the reservoir. Parasitic 95 W itemised. Net 485 W at P01.

Rejection: the condenser must shed 20.8 kW at Tier 4 full pellet, which is 4:1
against generation. It needs a second airstream or a refrigerant loop — the
manual never specified one and this design does: a segregated dry cooler on the
container roof, isolated from the process air.

## 7. Water chain

Leachate in at 0.54 L/h per pod, through Venturi, DBD, condenser, then:
0.45 µm → GAC → remineralisation to pH 7.2–7.6 → TDS <15 ppm → UV. Ozone
destructor before discharge. Combustion water 0.214 L/h net, honest, no desiccant
claim.

## 8. Oxygen chain — new, the corpus had none

The machine makes clean air, not oxygen. Net O2 is consumed in Mode B
combustion. Oxygen comes from electrolysis of the machine's own water.

Solid-polymer electrolyser, 5.0 kWh/kg O2, 1.125 kg water per kg O2. O2 at
99.5% through a deoxo and dryer. Electrolysis H2 is not vented — it goes to the
CO2 reactor (§9).

Stated plainly: the core does not generate oxygen. It generates the water and
the power from which oxygen is made.

## 9. CO2 chain — ECLSS only

Two-bed zeolite swing, electrically regenerated, 1.5 kWh/kg CO2. Bosch reactor
at 650 C: CO2 + 2H2 → C + 2H2O. The H2 from metabolic-O2 electrolysis is exactly
sufficient (0.364 kg H2 needed for 4 kg CO2; 0.42 available). Water returns to
the loop. Solid carbon accumulates at 1.09 kg/day for four crew and is the one
true waste stream.

CaO dry scrubbing stays for the marine single-pass variant only — 308 kg of CaO
and 748 kg of gypsum per swap is a hopper, and it is not regenerative.

## 10. Trace contaminant control

The DBD is the TCCS. It destroys rather than adsorbs, which is better than
carbon beds, and it is the machine's core advantage. Ozone destructor
downstream. CO catalyst added — the corpus only had ozone.

## 11. Materials

316L wetted, Sm2Co17 for the space variant (no Nd, no Dy), aerogel at
<0.015 W/m·K, 25/35/45/75 mm by tier, graphene-on-copper condenser, PDMS 5.5 mm,
LTO 600 Wh for cold start, IP67 land / IP69K washdown marine.

## 12. Control

100 Hz ECU, 10 ms frame, 3.50 ms used, 65% headroom. Cold start per Mk3.1: LTO
preheat, clamp gap on the Paschen-correct side, staged to 30:1. ERR-P05 at
435/766 nm on the 200–850 nm spectrometer, <10 ms, gating P01 against virgin
biomass. AS7341 handles the 11-channel photometry separately. 0.2 Hz
ECDSA-P256 telemetry, Ed25519 roots, 90 KB/day.

## 13. Test programme

Inherited and corrected:

- QA-01 hipot aligned to FAT-01 at ≤5.0 µA (10 GΩ), not ≤50 µA.
- QA-07 floor raised from 480 to 485 W to match FAT-08 and the rating.
- QA-03 states the 100 V part; 18.23 V is 5.49×.
- FAT-05 relabelled: 600 m³/h is the collar slipstream, 7.07 m³/h is the core.
- New: flow bench on a single pod, hot-wire at the throat, fuel mass balance.
- New: hipot to breakdown, loaded and no-load.
- New: external surface at 40 C ambient against the 58 C SOLAS limit.
- New: sulfur on P01 and P02.

## 14. Performance, stated honestly

| | Mode A standalone | Mode B | Mode C |
|---|---|---|---|
| Pellet | 47 g/h P05 | 254.3 g/h P01 | 254.3 g/h P01 |
| Electrical | 90 W | 485 W net | 485 W net |
| Water | 0.6 L/h | 0.214 L/h net | 0.214 L/h net |
| Export | 0 | 485 W | 485 W, less loop load |

Mode A makes more water than Mode B because the water duty is met from pellet
rather than from the 383.84 W recuperator.

## 15. Open items

1. Tier 4 condenser rejection path, dry cooler sizing.
2. Bosch reactor fouling life — unknown, bench only.
3. On-site pellet production for long missions (§ ECLSS balance).
4. M-21–M-47 and M-52–M-92 unevidenced; the design is built on M-01–M-20,
   M-32–M-35, M-48–M-50, M-64–M-76 and M-93–M-96 only.

