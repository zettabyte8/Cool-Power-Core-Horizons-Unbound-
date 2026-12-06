REVIEW · Cool_Power_Core_Engineering_Manual.md V2.0 + CAD_Dimension_Sheet +
Nozzle_and_Chamber_Angles + README

This is the air-only machine. It is a different product from the Mk line and the
corpus never says so.

## P1 — The tier table does not survive its own bore and stroke

Swept volume per cycle for an opposed pair is 2 × (π/4)b² × s; at 50 Hz:

| Tier | Bore × stroke | Core displacement | Airflow claimed | Shortfall |
|---|---|---|---|---|
| 1 | 28 × 34 mm | 7.54 m³/h | 120 m³/h | 15.9× |
| 2 | 51.8 × 62.9 | 47.7 | 450 | 9.4× |
| 3 | 68.0 × 82.6 | 108 | 850 | 7.9× |
| 4 | 219.8 × 266.9 | 3,646 | 12,000 | 3.3× |

Every tier is short, and the shortfall *shrinks* with size — so the scaling law
is wrong, not a constant. Tier 1 at 7.54 m³/h also means 94% of the intake never
enters the combustor, the plasma or the condenser: the "air remediation" claim
covers 6% of the air. And at 35–45% passive throughput (42–54 m³/h) the core
still cannot draw what the fan was moving.

## P2 — There is no fuel, and the arithmetic says so

At 25% conversion, 60 W needs 240 W thermal. From 7.54 m³/h (2.51 g/s) of air
that is 95.6 kJ/kg, or 20 g/h of fuel — AFR ~450:1. Tier 4 needs 1.94 kg/h in
4,271 kg/h of air — AFR ~2,200:1.

Urban VOC loading is 0.5–3 mg/m³. Twenty grams per hour in 120 m³/h is
167 mg/m³ — 50 to 300 times ambient. **Air alone cannot fuel this machine**, and
that is the mechanical reason the air-only design "operated poorly." No tier can
be self-powered on VOC content; every tier needs pellet or slipstream heat.

## P3 — Water fails at Tier 1 and passes at Tier 4

18 L/day is 750 g/h against 7.54 m³/h of core flow = 99.5 g/m³. Saturation at
30 C is 30.4 g/m³, so Tier 1 demands 3.3× the moisture physically present.
Tier 4: 91.7 L/h over 3,646 m³/h = 25.8 g/m³, which is 85% of saturation — hard
but real. The tiers are not on one curve.

## P4 — The condenser has no heat sink

Tier 1 must reject ~0.47 kW latent plus 60 W of dissipation through 0.45 m² —
about 1.2 kW/m² air-side at a 10 K approach, needing ~120 W/m²K. No refrigerant,
no second airstream, no regenerator. Tier 4 is worse: 91.7 L/h is 20.8 kW latent
against 4.2–5.8 kW of internal power, a 4:1 rejection-to-generation ratio. The
heat-rejection path is undefined at every tier.

## P5 — Zero export is not reconciled with the Mk line

The manual states net export 0.0 W and dissipates surplus in LEDs and fans.
Mk5.0 §3 exports 24.25 kW from a container. Tier 4 is 2,600 × 1,600 × 1,980 mm —
the same footprint as the Mk5.0 20-ft unit — at 4.2–5.8 kW against Mk5.0's
24.25 kW. Same box, 4–6× apart, opposite export philosophy.

## P6 — Voltage architecture diverges

Manual: 8–12 kV ion grid, 14–18 kV DBD, tri-rail 12–18 kV / 24–48 V / 3.3–12 V.
Mk line: 33.6 kV CW, 800 V bus, 24/48/400 V export. Neither document mentions the
other's numbers.

## P7 — "Identical angles preserve fluid dynamics" is only half true

Geometric similarity preserves shape, not regime. At 7.85× linear the Reynolds
number rises 7.85×, so cavitation inception and diffuser separation move. What is
needed is cavitation-number (σ) similarity, which requires matching throat
pressure and velocity, not angles. The tier matrix is built on the claim that no
recalculation is needed.

## P8 — Insulation does not scale with the rest

25 / 35 / 45 / 75 mm against linear 46 / 61 / 188. Deliberate, probably, but the
angle table is the only stated invariant and insulation quietly breaks it.

## P9 — Compression ratio conflicts

18:1–24:1 here; 30:1 in Mk5.0 and in M-08. Same free-piston architecture.

## P10 — Miscellaneous

- 18:1 HCCI with no spark and no injector needs residual or intake temperatures
  HCCI cannot reach cold; the 600 Wh LTO pack in the Mk line is the cold-start
  answer and has no counterpart here.
- Tier 4's 12,000 m³/h is 24 air changes/min through 8.2 m³. Fan power alone at
  500 Pa is ~1.7 kW against 4.2 kW harvested.
- Step 5 says HCCI "fully mineralizes" hydrocarbons; there is no CO catalyst, only
  an ozone destructor.
- "not an electrical generator" is stated flatly, then 45–60 W of harvest is
  listed per tier. Both cannot be the headline.

## What holds

- The angle table is coherent and every angle has a stated purpose.
- M-04's 68.23% is correct physics and correct arithmetic.
- Passive ejector draft at 35–45% is a genuine fail-safe idea.
- pH 7.2–7.6 after remineralisation, TDS <15 ppm in FAT-08, ozone destructor
  before discharge — the water and air polishing chains are complete.
- Aerogel at k < 0.015 W/m·K with a stated thickness per tier.

## The one test that settles it

Instrument one Tier 1 at 120 m³/h with a hot-wire at the throat and a fuel mass
balance. If the throat reads ~7.5 m³/h the bore is wrong by 4×; if it reads 120
the piston cannot be at 50 Hz. Either answer collapses P1 and P2 together.

