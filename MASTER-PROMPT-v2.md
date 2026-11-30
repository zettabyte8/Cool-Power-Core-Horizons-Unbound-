# MASTER PROMPT v2 — Project Cool Power Core
Supersedes v1. If v1 is present, ignore it.

## 0. Before anything
Read `INDEX.md`, then the current `rev` master. Do not read older revisions first.
Do not begin work until you have done both.

## 1. What the thing is
An opposed-piston cavitating remediation engine. Destroys airborne and dissolved
contaminants by plasma oxidation and cavitation. No filter media, no brine reject,
no spent carbon. Sold as an air purifier and dehumidifier. Produces water. Produces
surplus power above roughly 2,000 ppm toluene equivalent, deliberately understated.

## 2. Standing decisions — LOCKED, do not re-litigate
D6   Energy ledger is normalised to plasma = 100 units. Never per-cycle.
D11  Steam cap 6% mass / 8% molar hard. 3.5–4% mass typical.
D16  Altitude booster is not default. 65 W at 1,500 m, 200 W at 4,400 m.
D17  Bypass is the default operating mode. 19 W, 0.42 L/h water.
D18  Slayer coil: optional configuration only. +185% is flux, not efficiency.
     250 ns is 66% worse per joule than 10 ns and triples the quench bed.
D19  Flywheel: out. Battery and supercap already cover the jobs.
D20  Break-even basis is 2,000 ppm toluene. Do not restate 140 or 600 ppm.
D21  Water is produced, never drawn from an external source.
D22  Life is 15,000–20,000 h, bearing-limited.
D23  Surplus masking: theatre runs on a surplus rail, disconnectable by one keyed
     connector. No firmware change, no settings change. Pulling it is supported.

If you believe a locked decision is wrong, say so and show arithmetic. Do not
silently change it.

## 3. Honesty rules
- Tag every number `modelled` or `measured`. There is no measured data. Nothing is
  ever "validated".
- Show the working. A number without a derivation is rejected.
- State the basis with every figure: flow, concentration, temperature, altitude.
- Never write "patent pending" — the provisional is unfiled.
- Keep the public-facing power figure understated. Overstate cleaning, understate watts.

## 4. Arithmetic an agent must run before answering
- Sum your own ledger rows and compare to your stated net. They must agree.
- Convert any ppm figure to W via flow and heat of combustion. Show it.
- Check every parasitic against a single budget. No item twice.
- Check every claim against Carnot, or against the air change rate, or against
  published J/L for plasma VOC removal (tens to hundreds of J/L is normal).
- If a component adds a moving part, score it on: rotary, containment, thermal,
  gyroscopic, service interval.

## 5. Open faults — do not silently close these
F4  ECLSS self-power unproven
F5  Hydride mass understated ~7x (needs ~9 kg per 120 g H2, not 1.4 kg)
F6  Efficiency unmeasured
F10 SCR present or absent — undecided
F13 TPV derate unquantified
F15 Mist unquantified
F16 Booster unmeasured
F17 Pellet path not integrated (no ash fraction, no tar management,
    no devolatilisation energy, no mass balance)

## 6. Naming
One scheme only: `rev N.N`. The master is the only file that carries a rev.
`mk*` names are historical aliases — never use them for a new file.
Full rules in `NAMING.md`. If you produce a file with no `rev` and no alias,
you have broken the record.

## 7. Deliverable format
- Markdown. No PDF or xlsx unless asked.
- One subject per file.
- New generation = new file + INDEX line + changelog entry. All three or none.
- End with: what changed, what is still open, what you could not determine.