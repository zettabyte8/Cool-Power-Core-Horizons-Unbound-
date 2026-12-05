MK PELLET LINE · REVIEW NOTES v1
Chronological desk review, Mk0 through Mk4.1 read; Mk4.4 partially read.

VERDICT: PELLET-FUELED throughout. The line is a pellet-fed variant of the
air-only v-line, not a continuation of it. Two defects gate every table.

Gating defects — fix before any table leaves the repo
1. Mk0's −47.0 W baseline excludes 383.84 W of external heat.
A 65 W machine cannot source 383.84 W from itself. The −47.0 W is the net of
internal balance only; external heat is carried outside the figure. As written
the baseline reads as a net-power machine, which it is not. Every Mk0-relative

delta inherits the error.

2. Flat 7,200 h duty against a column showing 6,000 / 7,600 / 8,760.
7,200 is the arithmetic mean of three duty classes and has been applied to all
three. Found by dividing the cohort totals. It flattens annualised energy,
water and consumable figures. Per-class duty must be used, or 7,200 must be
labelled as a mean with the class spread shown.

Defects 3–10
3. M-72 mixes bases in one equation. Mass and molar quantities are
combined without conversion. Numerically close by accident at the stated
conditions, which is why it has survived.

4. Three feed rates in circulation: 254.3, 279 and 330 g/h. No document
says which is the design point. 254.3 is the only one the energy chain
reconciles against; 279 and 330 appear in downstream tables without a stated
basis change.

5. P05 cannot make 495 W on 40.4 g/h. 40.4 g/h × 24.8 MJ/kg = 278 W
thermal, 77 W electrical at 27.7%. 495 W needs ~259 g/h. The 495 W figure is
carried into the retrofit ROI document as if standalone, so the ROI is built
on a number the feed cannot support.

6. QA-07 is model-consistent, not measured. It agrees with the model
because it was derived from the model. Nothing in the file shows an
independent measurement. Relabel as predicted, or produce the bench record.

7. M-48 uses a drooped value inside an ideal formula. A derated, sagged
measured value is substituted into an ideal-mix relation, so the result is
neither ideal nor measured. Pick one basis.

8. FAT-01 sits below working stress. The factory acceptance pressure is
lower than the operating stress it is supposed to prove. Passing FAT-01 does
not establish the working condition.

9. The 100 Hz OES rate is misattributed. 100 Hz is carried as the optical
emission sampling rate; the cited sensor does not run at that rate.

10. 85 C chassis and 107.5 C junction are conflated. Two different nodes
are used interchangeably in the derating discussion. A chassis reading of
85 C does not bound a junction at 107.5 C, and vice versa.

What holds

The energy chain reconciles: P01 254.3 g/h × 24.8 MJ/kg = 1,752 W thermal,
× 27.7% = 485 W electrical. Feed mass to output, self-consistent.
Water is combustion-derived at 0.214 L/h — honest, and better founded than
the v-line's 0.45–0.74 L/h at a stated 19 W, which fails on inspection.
Composition is stated and fixed: 65% plastic, 33% wood.
The cold-start sequence in Mk3.1 is ordered correctly and the clamp gap sits
on the right side of the Paschen minimum.
Mk3.3's rock pellet is matched to the thermal input rather than asserted.
The Cockcroft-Walton string is internally consistent: 8 stages, 67.2 kV
no-load, 33.6 kV at 20 W, 70.8 pF per stage.
Proposed bench tests
Feed-rate reconciliation. Run P01 at 254.3, 279 and 330 g/h and record
output at each. Establishes which figure is the design point.
P05 at design feed. Feed 259 g/h and confirm 495 W is reachable at all.
QA-07 independent. Measure the QA-07 quantity off-model and publish the
delta against the predicted value.

Basis rule applied to this line
Every figure above is mass basis, wet, gross, chassis unless stated. Where a
document departs from that, it is named as a defect.

Still to read
Mk4.4 in full, then Mk5 through Mk11.3.

