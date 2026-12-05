PELLET-LINE PRECOMPUTED CHECKS · Mk0-Mk4.4
Derive each from Mk0 first. Do not accept a later figure without its basis.

Every row needs a stated basis: pellet mass flow, airflow, and load. A number
without a basis is not evidence.

1. Water provenance. Confirm 0.212 L/h is combustion water from pellet H
content, not desiccant recovery. 330 g/hr at 6% H gives ~180 g. Add ambient.

If the figure instead rests on the 720 L/min MOF loop, the v-line's 19 W
problem transfers here and Mk4.4 inherits it. Establish which before quoting.

2. Pellet mass balance. 495 W net at 30% needs ~1.65 kW_th, about 330 g/hr at
18 MJ/kg, about 2.9 t/yr per pod.

At 100,000 pods that is ~290,000 t/yr of pellets. The claim of 252,000 t/yr
waste diverted is the same order, so the two are consistent. Check the
arithmetic against the actual figure in M-72.

3. Pelletizer. 15 W for 330 g/hr is ~30 kWh/t, mid-range for a small mill.
This one is fine. Do not re-flag it.

4. Capacity factor. 433.62 GWh/yr over 100,000 pods is 8,760 h at full 495 W.
That is 100% duty. Recompute at 50% and 70% and restate.

5. Duty consistency. 2.41M L/yr over 1,580 pods is 0.174 L/h, which is 82% of
the 0.212 L/h peak. So the water projection already assumes a duty factor the
power projection does not. Reconcile them.

6. Load soak. 485 W against 495 W net leaves 10 W margin. Confirm whether the
soak is internal, external, or the pod's own parasitic bus.

7. Compression. Claim 1 keeps 30:1 and 5 um bearings. 30:1 on a 25 mm bore
free piston is near the practical limit and the v-line retreated to 18:1.

Ask what holds 30:1 without a crank. If the answer is bounce-chamber pressure
alone, that is a claim needing a bench number.

8. 33.6 kV at 101.4 kHz. Check dielectric heating in the sapphire and the
driver's switching loss at that frequency. Neither appears in the v-line either.

9. Virgin biomass lockout. 435/766 nm optical halt under 10 ms. Confirm the
sensor sees the pellet stream, not the room, or the mandate is decorative.
*Note from Thomas this feature is not nessecary, I'd prefer people not cut up virgin wood but in a survival situation they might have to *

10. Mineral fuel. Confirm the 600 C cap is enforced in firmware, not in prose,
given CaCO3 calcination costs 733.36 W.

11. M-series. M-01 to M-31 and M-69 to M-72 are the verifiable equations.
Check each one's inputs against Mk0 and flag any that assume a later change.

12. Mk0 itself. -47.0 W is the honest baseline. Log what it attributes the
deficit to, and whether Mk1's pellets close it or merely mask it.

13. Deficit trajectory. Record the per-step delta from Mk0 to Mk4.4. A step
that closes the deficit by assertion rather than by fuel is RE-PROMPT.

14. CO2e. 633,080 t/yr needs a basis: grid displacement factor, pellet
production emissions, and transport. A gross-only figure is not a claim.

15. Cost. $1,237.50/pod at 10 units is a quote, not a BOM. Ask for the
breakdown before the 0.84-year payback is quoted anywhere.

16. Payback. 495 W continuous is 4.34 MWh/yr. At $0.12/kWh that is $520/yr,
so 0.84 years needs the DERA grant and credits on top. State the split.

17. Licensing. Confirm CERN-OHL-S-2.0 holds across the Mk files, and that
the patent reservation is stated the same way in both repos.

## Order of work
Mk0 first and whole. Then Mk1 through Mk4.4 in sequence, applying the checks
above as each parameter appears.

Do not read Mk4.4 first. Its 495 W is the endpoint and the endpoint is what
makes the wrong reading easy.

## Verdict vocabulary, extended
PELLET-FUELED for anything that only closes because fuel arrives.

That is not a criticism. It is the honest category, and it is why the line is
better than the v-line: it says out loud what the earlier arc kept masking.

## What would sink the line
Water that turns out to be desiccant-derived after all, or a deficit that
closes on paper before any fuel mass is stated.

## What would vindicate it
A stated pellet mass per pod-hour, a duty factor, and a CO2e basis that
includes production. Three numbers and the line is defensible.

## Immediate brief edits
Remove the "15 W is an order of magnitude light" flag from §6.5 item 6.
Add §6.5 item 10: pellet water provenance unverified.

Add to §9.1: Mk water is expected to be combustion-derived. Verify before
inheriting, and do not let it borrow the v-line's bypass assumptions.

Add to §19: every Mk row needs pellet mass flow, airflow and load before any
output figure is recorded.

