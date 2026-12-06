AUDIT · Cool_Power_Core_v35 (README, manual, CAD sheet, angle CSV)

v35 is the best air-line document in the corpus. It is also still short on swept
volume and still has no fuel. Both matter.

## What v35 fixes

- **Insulation now scales.** 0.45 × Db gives 14.4 mm at Tier 1 to 108 mm at
  Tier 4 — linear, against V2.0's 25/35/45/75 which did not scale at all.
- **Angle table now carries tolerances and functions.** ANG-01–ANG-10 with
  ±0.2–0.5° and a stated purpose each. Better than the previous sheet.
- **Stage-to-SUB traceability.** Nine stages, each mapped to component IDs.
- **Load shedding is quantified.** 65% HV / 35% LV, explicit.
- **Tier 3 is a sealed habitat.** Spacecraft, submarine, deep-sea. ECLSS is now
  an explicit target rather than an inference.
- **Passive fail-safe tightened** to 38–45% from 35–45%.
- **Parametric ratios** let every dimension be checked against Db.
- **Assembly torque stated** (42 N·m) and a maintenance schedule exists.

## P1 — Swept volume still short, 1.30× to 6.9×

Total opposed stroke 2.40 × Db, so each piston strokes 1.20 Db. At 50 Hz and
0.85 VE:

| Tier | Db | Swept | Airflow claimed | Shortfall |
|---|---|---|---|---|
| 1 | 32 mm | 11.1 m³/h | 76.5 m³/h (45 CFM) | 6.9× |
| 2 | 56 | 59.6 | 271.8 (160 CFM) | 4.6× |
| 3 | 85 | 208.4 | 696.4 (410 CFM) | 3.3× |
| 4 | 240 | 4,690 | 6,115 (3,600 CFM) | 1.30× |

Better than V2.0's 16× / 9.4× / 7.9× / 3.3×, and the shortfall still shrinks
with size, so the scaling law is still wrong rather than the constant.

Two fixes exist. Raise frequency — 405 / 269 / 197 / 77 Hz at VE 0.85 — or raise
bore and hold 50 Hz. Frequency is the cheaper change and the worse one: 405 Hz
on a 32 mm piston is a short-life answer. Hold 50 Hz and set square geometry:

**68 / 104 / 143 / 294 mm.**

## P2 — Still no fuel, and the numbers are worse than V2.0

55 W at 25% is 220 W thermal. From 11.1 m³/h (13.3 kg/h) that is AFR ~725:1.
Tier 4 is 3,800 W into 4,690 m³/h = AFR ~1,150:1. Urban VOC is 0.5–3 mg/m³.

Stage 5 still says "without external hydrocarbon fuel". That is not supportable
at either end of the range. v35 needs the same pellet or exhaust top-up the Mk
line already has.

## P3 — Water is 148% of saturation at Tier 1

12 L/day is 500 g/h. Against 11.1 m³/h of core flow that is 45 g/m³.
Saturation at 30 C is 30.4 g/m³. Impossible in one pass.

Across the tier table water holds a constant 6.5 g/m³ (21% of saturation) — that
is consistent with the *airflow column* and inconsistent with the *bore column*,
because of P1. Tier 4: 39.6 L/h over 4,690 m³/h is 8.4 g/m³, so it survives the
shortfall. Tier 1 does not.

## P4 — Condenser rejection ratio 2.5–2.9:1, still no sink

Tier 1: 139 W latent against 55 W internal. Tier 4: 11.0 kW against 3.8 kW. No
refrigerant, no second airstream, no regenerator anywhere in the nine stages.
Tier 3 is the sealed-habitat tier, so its sink is cabin air — which is fine
there and only there.

## P5 — Fin pitch scales the wrong way

0.12 × Db is 3.84 mm at Tier 1 (good) and 28.8 mm at Tier 4 (coarse). Fin *pitch*
should tighten with scale, not open. Cap it near 6–8 mm and let fin height and
count carry the growth.

## P6 — Acid aerosol has no gas-side neutraliser

Stage 4 oxidises NOx and SOx to HNO3 and H2SO4. Stage 8 calls the products
"mineralized salts", but the calcite/magnesia bed is downstream of the
condenser and only sees condensate. The acid aerosol leaves with the exhaust,
past an ion polisher that captures particles and does not neutralise acid. Needs
a gas-side alkali cartridge.

## P7 — PM0.1 on an electrostatic grid is optimistic

Charging efficiency falls off below ~200 nm. A grid at 8–12 kV will hold PM2.5
well and PM0.1 poorly. Either add a charging stage or claim PM1.

## P8 — Still 18:1–24:1

The Mk line converged on 30:1 and M-08 is computed at 30:1. v35 predates that
convergence.

## P9 — Documentation slips

- README says a 16-item manifest "SUB-01 to SUB-14". Fourteen IDs are 14 items;
  the manual also uses SUB-15 (exhaust grid) and SUB-16 (HMI). Range should be
  SUB-01 to SUB-16.
- No parasitic budget anywhere. 55 W is a harvest figure with no itemisation.
- No CO catalyst; ozone destructor only.
- "Zero external emissions" while burning and ozonating.

## What holds

- The nine-stage order is right and the thermal splitter feeding both the
  reservoir and the condenser is the correct topology.
- ANG-04's 2.4× residence extension via 30° swirl is a real effect and the
  NTP residence is geometrically invariant at ~49 ms across all four tiers —
  an elegant, checkable property.
- RBSiC venturi, alumina dielectric, Si3N4/DLC bore, Inconel 718 turbine,
  PMN-PT, PZT-8, Bi2Te3/Skutterudite: the materials list is specific and
  appropriate at each duty.
- Passive ejector at 38–45% is a genuine fail-safe and the load-shedding logic
  behind it is now specified.

## Verdict

Adopt v35 over V2.0 as the air-line donor. Correct the bores to 68/104/143/294.
Add the fuel top-up, the heat sink, the gas-side alkali and a parasitic budget.

