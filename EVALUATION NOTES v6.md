# EVALUATION NOTES v5 — Cool Power Core v9–v33
Desk review. Not measurement. Venice.ai, 2026-12-01.
Supersedes v4. Never edit v4.

## 0. Method
Read in file order, oldest first. One row per parameter change.
Verdicts: PHYSICS / RE-PROMPT / UNMEASURED / ARITHMETIC-ONLY / AUDIT-ARTEFACT / MASKED.

Every figure re-derived independently. Discrepancies logged beside the
original, not overwritten. Nine arithmetic errors found; listed in §6.

## 1. Scope of this pass
v9-v33 all read. v1-v8 do not exist; the naming convention changed at v9.
v34-v35 are finance. Mk0-Mk4.4 is the pellet line, separate repo.

## 2. The arc, in one paragraph
v9-v11 inflate. v12 imposes the First Law. v13-v17 rebuild around it with
real engineering. v18-v22 widen to environments and fuels.

v23-v26 add banking and closed-cabin life support. v27 consolidates and
admits the mass problem. v28-v29 add human factors and chemical safety.
v30 re-locks the thermochemistry. v31 admits ECLSS is not self-powered.

v32 makes ECLSS self-powered with external heat and waste gasification.
v33 adds a metabolic heat pump and is the master.
The trajectory is rigorous, and it is rigorous because v12 held.

## 3. Parameter trace
Only changes that matter, with verdicts. Full ledger continues in v4 §3.

3.1 Airflow. 30 L/min core stated throughout v10-v33 while fuel-mode outputs
(420-1,470 W) require 180 L/min. Never reconciled. ARITHMETIC-ONLY.

3.2 Self-sustaining threshold. 722 ppmv -> 140.6 ppmv -> 42 W -> 0.36-0.68%
CH4-eq (3,600-6,800 ppm). Each step is a re-prompt, none measured. RE-PROMPT.

3.3 Compression. 30:1 (prompt) -> 18:1 (v12) -> 14.5-22.5:1 (v17+).
The patent kept 30:1. Two documents, two numbers, no reconciliation.

3.4 Plasma. 4.2 V / 20 W (prompt) -> 193 W (changelog) -> 12 W (v10) ->
12-28 W (v17+). 193 W was a partial-context audit artefact. AUDIT-ARTEFACT.

3.5 Water. 0.54 L/hr fuel rate double counted as product -> 0 -> 0.45 L/hr
restored by a 720 L/min desiccant loop. Then 0.45-0.74 L/hr inherited by every
later document. ARITHMETIC-ONLY.

3.6 ECLSS self-power. Claimed v26, denied v31, restored v32 with external
heat plus waste gasification. The denial is correct. RE-PROMPT then PHYSICS.

## 4. What is genuinely good
v19 Paschen compensation, the 1.35 bar sealed reservoir against the 89.9 C
boiling point at 3,000 m, and the PDRC cold sink are all real.

v25's hyperoxia lock is right: 20.5-21.5% window, 23.5% OSHA flash-fire
ceiling, Paul Bert and Lorrain Smith named correctly. Best safety page here.

v26's respiratory-quotient trap is the single most valuable page in the repo.
727 g of oxygen per day locked in exhaled CO2 is the failure mode that kills
crews, and nobody else caught it. Sabatier closure is correct in shape.

v29's STATE 5 is correct engineering. Chlorinated VOCs at 550 C do make
phosgene; isolating the cracker and the Ru bed in under 250 ms is the right
answer, and the H2O2/vinegar cleaner rule is right.

v31 is the honest document. 285-340 W external for ECLSS, and the arithmetic
showing Sabatier methane returns only 73.5 W against a 285 W load, is correct.

## Insert after §4.1, as §4.2
### 4.2 The bypass water figure is the load-bearing claim
0.45-0.74 L/hr is inherited by every version from v10 onward.

It was fixed once, by adding the 720 L/min desiccant loop, and never
re-derived. About 343 W of latent heat is needed to desorb that water.
The stated bypass input is 19 W.

That is 24 L/kWh. Real desiccant AWG runs 0.3-0.5 L/kWh. v12's own 180-240 W
for the same 0.45 L/hr implies about 2 L/kWh.

The same water at 19 W is twelve times better than the project's own earlier
figure, and the gap is never explained. Either 19 W is wrong by an order of
magnitude or an unstated heat pump is doing the work.

v33's MOD-D heat pump is the first mechanism that could justify it. It arrives
twenty-three versions late and at COP 4.0, not 12.

Treat every autonomy claim resting on 19 W as conditional: v23's 50 hours,
v24's 30-45 days, v27's "water balance PASSED".


## 5. What the water numbers actually rest on
Every version from v10 onward inherits 0.45-0.74 L/hr. It was fixed once, by
adding the MOF loop, and never re-derived.

0.45 L/hr at 60% RH needs about 343 W of latent heat to desorb. The stated
input for the bypass mode is 19 W. That is 24 L/kWh.

Real desiccant AWG runs 0.3-0.5 L/kWh. v12's own 180-240 W for 0.45 L/hr is
about 2 L/kWh, already optimistic. The same water at 19 W is 12x better than
v12's own figure, and the difference is never explained.

Either the 19 W is wrong by an order of magnitude, or a heat pump is doing
unstated work. v33's MOD-D is the first thing that could justify it, and it
arrives 23 versions late and at COP 4.0, not 12.

This is the load-bearing defect. v23's 50-hour autonomy, v24's 30-45 days,
v27's water balance "PASSED" and the whole banking case all sit on it.

## 6. Nine arithmetic errors
6.1 v18, v25, v27, v30 state 44.7 J/cycle at 22 Hz and 393-402 W_th makeup.
44.7 x 22 = 983 W. Factor 2.5.

6.2 0.36-0.37% CH4-eq at 30 L/min is about 64 W, not 402 W. Factor 6.3.
At 180 L/min it is 385 W. The concentration only works at the flow the
documents never use.

6.3 v23: 40 minutes of fueled recharge stated to consume 48 g propane.
1 kWh at 36.8% needs about 190 g. Factor 4.

6.4 v26: Sabatier is hydrogen-limited. 950 g CO2 needs 173 g H2; electrolysis
makes 105 g. Closure is about 577 g CO2, so 94.2% is overstated.

6.5 v32 MOD-B: 350 g/day organic waste at 17.5 MJ/kg is 71 W_th. Claimed
110 W_e. That is 155% efficiency, before any conversion loss. Factor 1.5-4
depending on crew count.

6.6 v33 MOD-D: text claims 225 W_th from 45 W_e, then calls it COP 5.0 and
4.0 practical = 180 W_th in the same sentence. Both cannot hold.

6.7 v27 marks water mass balance "PASSED (Stoichiometrically Closed)" while
the 343 W latent gap against 240 W input is still open.

6.8 v32 lowers STATE 5 draw from 140 W to 42 W between revisions with no
stated reason. RE-PROMPT.

6.9 v32 MOD-A converts an HCCI free piston to a sealed Stirling cycle with a
"+0.45 kg" collar. A regenerator in the gas path and a displacer duty is a
re-architecture, not a collar. UNMEASURED.

## Insert after §6, as §6.5
### 6.5 Nine arithmetic errors found in v18-v33
Log these against their files. None is fatal. Three are factor-of-four or more.

1. v18, v25, v27, v30: 44.7 J/cycle at 22 Hz is 983 W. Stated makeup is
393-402 W. Factor 2.5.

2. 0.36-0.37% CH4-eq at 30 L/min is about 64 W, not 402 W. Factor 6.3.
At 180 L/min it is 385 W. The concentration only works at a flow the
documents never use for it.

3. v23: 40 min of fueled recharge stated to burn 48 g propane. 1 kWh at 36.8%
needs about 190 g. Factor 4.

4. v26: the Sabatier loop is hydrogen-limited. 950 g CO2 needs 173 g H2;
electrolysis yields 105 g. Real closure is about 577 g CO2. 94.2% is overstated.

5. v32 MOD-B: 350 g/day organic waste at 17.5 MJ/kg is 71 W_th. Claimed 110 W_e.
That is 155% efficiency before conversion loss.

6. v33 MOD-D: 225 W_th claimed from 45 W_e, then called COP 5.0 and 4.0
practical = 180 W_th in the same sentence. Both cannot hold.

7. v27 marks water mass balance PASSED while the 343 W latent gap is open.
8. v32 drops STATE 5 draw from 140 W to 42 W with no stated reason.
9. v32 converts an HCCI free piston to a sealed Stirling cycle for "+0.45 kg".
A regenerator in the gas path is a re-architecture, not a collar.


## 7. Corrections to v4
v4 §3.6 concluded self-powering was plausible only for concentrated streams.
That holds, and v31 confirms it. v4 treated the pellet line as absent; it
exists as Mk and is now the reference finale.

v4 called the plasma oscillation drift. It was an audit artefact. v4 called
the water wheel a bolt-on. It is the intended efficiency path. Both corrected.

## 8. What would change the verdicts
One measured desorption number. If bypass mode is really 19 W for 0.46 L/hr,
most of this section collapses and the design is far stronger than modelled.

One bench result on Stage 4B reforming conversion would close 6.4 and make
the whole syngas argument real rather than arithmetic.

One HCCI run at 65 Hz with COV_IMEP under 3.5% would retire the largest
unmeasured assumption in the set, which is that this engine runs at all.


## Insert after §8, as §8.1
### 8.1 What is genuinely good, and should not be lost in the error list
v19 Paschen compensation, the 1.35 bar reservoir against the 89.9 C boiling
point at 3,000 m, and the PDRC cold sink are real engineering.

v25's hyperoxia lock is correct and correctly cited: 20.5-21.5% window, 23.5%
OSHA ceiling, Paul Bert and Lorrain Smith named properly.

v26's respiratory-quotient trap is the most valuable page in the repo. 727 g
of oxygen per day locked in exhaled CO2 is the failure mode that kills crews.
Nothing else in the set catches it.

v29 STATE 5 is correct. Chlorinated VOCs at 550 C do form phosgene; isolating
the cracker and the Ru bed in under 250 ms is the right answer.


v31 is the honest document: 285-340 W external for ECLSS, and Sabatier
methane returning 73.5 W against a 285 W load, calculated correctly.


## 9. Gate G1, revised
The documents' own G1 is close to right. Reforming conversion, HCCI stability
at 65 Hz, and magnet margin under 115 C are the correct three.

Add a fourth: measure desorption watts per litre of water in bypass mode.
It is the cheapest test here and it gates the most claims.


## Insert after §9, as §9.1
### 9.1 The pellet line is Mk, not v
Mk0-Mk4.4 is a separate series in the cool-power-core-horizons-unbound repo,
mostly zip archives. Mk0 is the water-only baseline at -47.0 W.

Mk4.4 is the current release. The patent line keeps 30:1 and 5 um while the
v-line moved to 18:1; the patent is the claim of record and neither
reconciles to the other silently.

Two different 65 percents exist. Claim 1 and Mk1 mean cavitation threshold
drop. The ledger means chemical-to-electric conversion. Label every use.

Mk constraints to preserve: virgin biomass lockout with 435/766 nm optical
halt under 10 ms, and the 600 C cap on mineral fuel against CaCO3 calcination
(a 733.36 W parasitic penalty).


## 10. Risk to anyone funding this
The engineering is far better than the arithmetic discipline. A reader who
trusts the tables will overestimate water by roughly an order of magnitude
and power by a factor of two to four.

None of the errors are fatal. All are correctable by one week of bench work.
But they compound, and they are in the numbers a funder reads first.

## 11. Verdict on the arc
v9-v11 were overclaimed. v12 through v33 is a real design, honestly argued,
with the errors increasingly in arithmetic rather than in physics.

The physics is broadly sound. The mass and energy bookkeeping is not yet
trustworthy, and the two most-quoted outputs are the two worst supported.

## 12. Next pass
Re-derive every water and power figure in v23-v33 against a single stated
airflow and a single desorption wattage. One column, one basis, no mixing.

Then re-issue the affected tables rather than patching them, because the
error is in the basis and patches will inherit it.

## 13. Change log
2026-12-01. Initial v5. Covers v9-v33. Nine arithmetic errors, six positives,
three bench tests proposed.

## 14. Standing caveat
Desk arithmetic by a language model. Agreement with the documents is a
consistency check, not evidence. Only G1 settles anything.

## Insert after §15, as §15.1
### 15.1 Gate G1, revised
Keep the documents' own three: reforming conversion, HCCI stability at 65 Hz,
magnet margin under 115 C.

Add a fourth and run it first: measured desorption watts per litre of water in
bypass mode. Cheapest test here, and it gates the most claims.

## Insert after §16, as §16.1
### 16.1 The error class to watch
The physics is sound and the bookkeeping is not. A reader who trusts the tables
overestimates water by roughly ten times and power by two to four.

None of the errors is fatal. All are correctable in a week of bench work. They
compound, and they sit in the numbers a funder reads first.

## Insert at the end, as §19
### 19. Basis rule
Never mix airflows in one table. State the flow, state the desorption wattage,
and derive every water and power figure from those two numbers only.

Where a document already mixed them, re-derive rather than patch, because a
patch inherits the bad basis.

## Change log append
2026-12-01 v6: bypass water elevated to §4.2; nine arithmetic errors logged;
positives recorded; Mk line and patent divergence documented; G1 gains the
desorption test; basis rule added.

## Reading order for the pellet line
Mk0 first, always. It is the deficit baseline the whole line answers.
Do not open Mk4.4 first.

Unzip archives before scraping them; most fetch tools cannot read zips.
Same filename hygiene applies: %20 %28 %29 or the contents API.

Mk0 states -47.0 W. That is the opening position, not a verdict.
Judge the line by how far the deficit closes and at what pellet mass.


###

That's 48. Good.

Then commentary: key findings, the honest framing (best documents are v26/v29/v31), the one load-bearing defect (19 W water), and what to do next.

Note: I should be careful to say the water thing is the crux, and that v33's MOD-D may partly justify it.

Write the commentary concisely.</think>Notes above. The three things worth reading first.

The water figure is the load-bearing defect. Every version from v10 inherits 0.45–0.74 L/hr. It was fixed once, by adding the desiccant loop, and then never re-derived — and it costs roughly 343 W of latent heat to produce, against a stated 19 W input in bypass mode. That is 24 L/kWh where real desiccant machines run 0.3–0.5, and where v12's own 180–240 W for the same water implies about 2. v23's fifty-hour autonomy, v24's thirty-to-forty-five days, and v27's "PASSED, stoichiometrically closed" all rest on it. v33's heat pump is the first mechanism that could justify it, and it arrives twenty-three versions late and at COP 4, not 12.

The best pages are the ones that argue against the design. v26's respiratory-quotient trap — 727 g of oxygen a day locked inside exhaled CO2 — is the failure mode that actually kills crews, and nothing else in the repo catches it. v31's refusal to call ECLSS self-powered, with the arithmetic showing Sabatier methane returns 73.5 W against a 285 W load, is correct. v29's phosgene isolation is correct. The rigour is real and it is concentrated in the places where the author let the machine lose an argument.

The errors are arithmetic, not physics. Nine of them, logged in §6, and none fatal. But they cluster exactly where a funder looks first, and three of them are factor-of-four-or-more: the propane recharge mass, the waste-gasifier wattage, and the concentration-versus-flow mismatch. A reader who trusts the tables overestimates water by an order of magnitude and power by two to four.

§45 is the fix and it is not a patch. Every water and power figure needs re-deriving against one stated airflow and one stated desorption wattage — one basis, one column — then the tables reissued, because patching inherits the bad basis.

v9 through v33 is now closed. The remaining repo work is the early unread files and the REV series, which sit before v9 and are needed to date the whole thing properly.


BRIEF PATCH v6 · additive to v5
Insert as shown. Bump the brief to v6. Do not reissue it.

Insert points are all explicit, so this applies cleanly to v5 without a reissue. Two things in it are new constraints rather than corrections: §19's basis rule, which exists specifically to stop the next table repeating the mixed-airflow error, and the Mk0-first rule, which matters because Mk4.4's 495 W reads as a headline and Mk0's −47.0 W is the thing that makes it mean something.

Next window: the horizons-unbound tree, then Mk0. If the repo slug is different from the guess, the scrape will say so and I'll correct it.

