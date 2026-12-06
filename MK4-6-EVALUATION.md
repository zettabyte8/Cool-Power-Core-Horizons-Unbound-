EVALUATION · CPC-Mk4.6-MASTER, 29 Nov 2026
Seattle/Tacoma 75-pod corridor pilot

VERDICT: The strongest commercial document in the corpus and the weakest
engineering one. Capex is finally on one basis and duty is finally per-node. But
O&M is absent entirely, and the four new equations carry five hard errors. The
0.84-year payback does not survive an O&M line.

## 1. Arithmetic audit — M-77 to M-80

**A1. M-78 is wrong by 4.14×.** 33,600 V / 0.0032 m / 1.75e25 m⁻³ = 600 Td, not
145. The document's own answer reproduces exactly if the gap is 13.2 mm
(33,600/0.0132/1.75e25 = 145.45 Td). So either 3.2 mm is the alumina barrier
thickness and the gap is 13.2 mm, or E/N is 600 Td. One label is wrong and
nothing else in §2.2 can be read until it is fixed: at 600 Td the discharge is
streamer-dominated, Te is 8–10 eV not 3.8, the O3 yield falls and k_eff rises.

**A2. M-77's numerator is inverted.** σ = (P_core − Pv)/½ρv² with P_core =
28.40 and Pv = 70.14 gives −41.74 kPa, so σ is negative. The 0.42 reproduces
only if you invert the numerator to (Pv − P_core) and use v = 14.2 m/s. Both
give "cavitating", so the conclusion stands, but the formula as printed does not
produce the answer.

**A3. M-77 uses the wrong velocity.** 14.2 m/s is the axial velocity from M-80.
σ must use the tangential jet velocity at the throat. A vortex with S = 0.84
implies a jet an order of magnitude faster; at 60 m/s the dynamic head is
1,796 kPa and σ = −0.023. The stated 0.42 is an artefact of the axial basis.

**A4. The droplet count is wrong by 1,670×.** 0.150 g/s at D32 = 4.2 µm is
3.87e9 droplets/s. The document says 2.32e6. That count corresponds to D32 =
49.8 µm. So either the count is wrong or the 4.2 µm is; a flashing jet at
14 m/s gives 30–60 µm, so 49.8 µm is the more likely truth and 4.2 µm is
optimistic.

**A5. M-79 and M-80 are asserted, not derived.** k_eff = 1,088 s⁻¹ is the tuning
constant that produces 98.40%; nothing derives it. M-79's 42 g O3/kWh is a
manufacturer-class figure for air-fed ozone, not a result for this gap and this
field. Bolsig+ is named in §1 but no rate coefficient, drift velocity or
reduced-mobility output appears. "1-D/2-D CFD" is named with no mesh, solver,
convergence or validation.

M-79's and M-80's arithmetic do reproduce. The inputs do not.

## 2. Physics that does not follow

**P1. "CO + H2 syngas" from an oxidative discharge.** With O2 present at 21%,
CO oxidises to CO2. You get syngas only in a fuel-rich zone. §2.2 claims syngas
"prior to compression" with no local equivalence ratio shown.

**P2. "Preventing thermal NOx" while the engine runs at 1,115 K.** The 420 K
figure applies to the plasma zone only. Zone 3's own key output claims −22% NOx,
and the zone is named "Piston & SCR" — but there is no SCR chemistry, no urea
dosing, no ammonia slip anywhere. M-08's 842.5 °C also uses γ−1 = 0.33; at the
correct 0.4 it is 1,142 °C, which makes the NOx problem worse.

**P3. −46% PM2.5 needs a mass balance.** A collar that harvests exhaust and
returns treated gas can only lower PM if the returned stream is cleaner than the
taken one. Nothing shows that. It is a plausible outcome, not a shown one.

**P4. The ozone destructor is load-bearing and unspecified.** 0.84 g O3/h in
120 m³/h is 3.6 ppm — above the 0.05–0.1 ppm comfort limit. The destructor is a
passive cartridge with no capacity, interval or breakthrough figure.

**P5. 46 mm chamber cannot contain a 54 mm discharge length** unless the chamber
is longer than stated. Minor, but §2.1 and §2.2 are describing one component.

## 3. Table versus xlsx

| | Table §3 | xlsx |
|---|---|---|
| Total solid waste | 22.32 t/yr | 94.57 t/yr |
| Node A waste | 13,250 L diesel | 11.15 t |
| Node C power | 48.50 MWh/yr | 48.50 |

The table's total counts only Node C and drops 72.25 t. Node A mixes a volume
into a mass column. And 48.50 MWh does not follow: 10 pods × 495 W × 8,000 h =
39.6 MWh, so Node C is overstated 22% and the 271.50 total inherits it.

## 4. The feed rate regresses

Node C remediates 22.32 t/yr from 10 pods at 8,000 h. That is 0.279 kg/h — the
orphan rate. The pellet table says P01 is 0.2543 kg/h. At 0.2543 the node
remediates 20.34 t and makes 495 W; at 0.279 it makes 545 W. Node C's tonnage
and its power are on different feeds.

## 5. Carbon is carried, not recomputed

474.81 t CO2e/yr is identical to Mk4.2, where it was built on 214.8 t of waste
and a 57,250 L fuel volume. Mk4.6's waste is 94.57 t and its fuel is 13,250 L.
Neither reproduces 474.81. Rough rebuild: 22.32 t × 1.42 = 31.7; 13,250 L ×
2.68 kg/L = 35.5; grid ~16; total ~83 t, not 475. The headline is ~5.7× high.

## 6. The DEF claim fails its own standard

Roadmap step 3 sends 112,466 L/yr into DEF blending as "ISO 22241-1". The water
chain specifies TDS <15 ppm, which is roughly 22 µS/cm. ISO 3696 grade 3, which
22241-1 requires, is ≤5 µS/cm — about 3 ppm. The water as specified fails by 4×.
It also over-supplies: 112,466 L makes 166,600 L of DEF against a fleet need of
~530 L/yr.

## 7. Node A water is on the wrong basis

Node A is exhaust-coupled and pellet-free, so its water is combustion-derived
from the truck's diesel. At 0.0815 L/h saved, the diesel flow is 0.249 L/h and
the maximum combustion water is 0.251 L/h. The 0.212 L/h used is the *pellet*
figure. It works out to 84.5% recovery — above the 68.4% threshold Mk1 states.

## 8. What Mk4.6 gets right

- **One capex basis.** MSRP $2,850 at all three nodes, grant applied to MSRP, no
  mixing of COGS with price. First document to do this.
- **Duty per node.** 6,500 / 7,200 / 8,000 h instead of a flat figure. First
  document to do this too.
- **Payback arithmetic is clean.** All four figures reproduce from the savings.
- **Node structure is sensible.** Fleet, marine and plant are genuinely different
  use cases and the feedstocks match them.
- **The 24-week schedule is real** — fabrication, bolt-on, commission, verify, in
  that order, with a V-band clamp that fits the actual installation.
- **Telemetry to a named authority** (WA Dept of Ecology, EPA DERA) rather than a
  generic "verification portal".
- Pv(90 °C) = 70.14 kPa is correct, and dropping the piezo for flashing
  cavitation is the right call.

## 9. Gaps: closed, partly closed, open

CLOSED: capex basis (G5).
PARTLY CLOSED: duty basis (G2) — per-node now, but Node C's 8,000 h exceeds the
7,600 h continuous class.
OPEN: feed (G3, regressed to 279), electrical (G4, clean at 495/485 but with no
parasitic row), the 383.84 W labelling (G1), ΔHvap (G6, not used here).
NEW: no O&M, no maintenance schedule, no envelope dimensions, no CaO consumption
cost, no rebuild provision.

## 10. Verdict by node

| Node | Revenue/pod | O&M/pod | Net |
|---|---|---|---|
| A drayage | $1,935 | $1,272 | **+$663** |
| B marine | $1,844 | $1,836 | **+$8** |
| C micro-plant | $1,781 | $1,771 | **+$10** |

Node A carries the pilot. Node B and Node C are break-even at best, and Node B
only because sludge disposal is priced at ~$1,000/t — which is the top of the
US range and is never stated in the document. If sludge is $400/t, Node B loses
$900/pod/yr and the pilot loses money.

Full cost model in the companion file.

