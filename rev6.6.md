# rev 6.6 — patch against rev 6.5
**Date:** 2026-11-30
**Nature:** change document. Apply to the 6.5 master; do not read standalone.
**Supersedes:** the 3,000 C figure, the 8-stage ambiguity, the 25,000 h floor,
the water-as-fuel label, and the 6.5 contract position.
**Retains:** all of 6.5's remediation reframe, claim metrics, normalised ledger,
life basis and bypass default.

## 1. Decisions added

D18 Slayer coil demoted to optional. Provenance: designer's suggestion.
     The +185% radical gain is flux, not efficiency. At 250 ns the cost is
     66% worse per joule and a 3x quench bed (120 -> 372 cm3). Re-entry
     condition: driver at 10 ns. Reopens on that, not on argument.

D19 Flywheel out. Battery and supercap already cover the jobs. Five-axis
     score lost on rotary, containment, gyroscopic and service interval.

D20 Break-even basis fixed at 2,000 ppm toluene. The 140 and 600 ppm figures
     came from parasitic lists missing the bearing compressor, blower,
     cavitator and desiccant regeneration. Withdrawn.

D21 Water loop is closed. Water is working fluid and radical source, not fuel.
     Net export = produced - injected, positive only above feed threshold.
     Supersedes the 0.54 L/h "fuel" label and the -1.4 L/day README decoy.

D22 Life: 20,000 h to first service, 25,000 h with a bearing change at 10,000 h.
     Supersedes the flat 25,000 h minimum.

D23 Theatre rail: surplus only, one keyed connector, no firmware, no settings.
     Pulling it is a supported state, not a fault.

D24 Pellet path: optional, bulk-fuel deployments only, never the consumer spec.
     F17 applies.

D25 Claim metrics M1-M4 exist and every claim cites its operating mode.
     M1 cannot be met in 19 W bypass; state the mode or drop the claim.

## 2. Corrections

C2 **3,000 C is a combustion peak, not a compression temperature.**
     30:1 from 25 C gives 889 C at gamma 1.4, 554 C at gamma 1.3. Reaching
     3,273 K would need gamma 1.704, which air does not have. With 90 C preheat
     it needs gamma 1.646. Derivation: rev6.6-arithmetic.md §1.
     The prompt's "3000C" now reads as the plasma/combustion peak and the
     compression stage is quoted at 889 C.

C6 **The 8-stage multiplier is correct; 33.6 kV is the loaded figure.**
     Correction of my own prior note. An 8-stage CW is 16x ideal: 4.2 V ->
     67.2 V, x1000 -> 67.2 kV no-load. 33.6 kV at 20 W is a 50% droop and is
     the operating point. Stage capacitance 48-100 pF at 2 MHz. Derivation:
     rev6.6-arithmetic.md §2.

C10 **No-load voltage exceeds the gap breakdown.** 67 kV at 1 atm needs ~22 mm
     of air; at 4,400 m (0.58 atm) it needs more. Fit a clamp spark gap across
     the CW output set for the lowest operating pressure, or the stack flashes
     over before load is applied. New sub-fault under F16.

C7 **SCR needs a named reductant.** V/TiO2 without NH3 or urea does nothing for
     NOx. Also competes with the O3 corona for the same species. F10 stays open.

C8 **Oxygen is consumed, not produced, by oxidation.** Output list keeps O2 but
     carries a balance obligation. In clean air the net O2 is negative.

C9 **N52H is a 120 C class.** State magnet location as outside the hot zone or
     the grade is wrong. Moot if the alternator is remote-mounted.

C5 **0.54 L/h water at 61 g/h heptane is 6.1x too high.** Heptane gives
     0.088 L/h. See D21 and rev6.6-arithmetic.md §3.

## 3. Faults

F17 opened: pellet path has no ash fraction, tar yield, devolatilisation energy
or mass balance. Tar is the one that matters — it fouls the quench bed that D18
already tripled.

## 4. Contract position

V6 broken, never deploy: decimals mismatch drains the basket, does not compile,
not an ERC-20. V7 is a competent rewrite and fixes all of it. V7 still not
deployable: no asset delisting, so one dead oracle bricks deposits permanently;
NAV-average redemption is arbitrageable in an imbalanced basket; uncompiled,
unaudited; no permit; CPC sent to the contract is unrecoverable. Testnet only.
V8 patch drafted. An audit costs more than the bench rig; sequence the rig first.

## 5. Attribution

Architecture, component selection, humidity control law, exhaust split, fluidic
amplifier, Slayer suggestion, and the majority of revisions: T. G. Coleman.
Additional use cases and market documents: Gemini. Arithmetic audit, ledger
normalisation, fault register: Venice.

Consequence: most of the repository is machine output. Copyright there is
unsettled. The provisional claims the human-authored clauses and is the primary
asset, not a secondary one.

## 6. Still open

F4, F5, F6, F10, F13, F15, F16 (+C10), F17. Nothing in 6.6 closes a fault.