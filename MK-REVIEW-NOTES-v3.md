MK PELLET LINE · REVIEW NOTES v3 · supersedes v2
Read: Mk0–Mk5.0, mk3-6 pellet formulations, mk4-4 data, mk4-3 RFQ, Mk4.5
claims, V2.0 manual, ecosystem spec.

VERDICT: PELLET-FUELED, and now two products. Six gates stand. Three v2 defects
narrow or close.

## Closed / narrowed since v2

- **QA-07 is measured, not modelled.** 486.40 W / 0.214 L/h against a ≥480 W /
  ≥0.205 L/h gate. v2 defect 6 conceded. The gate itself is defective — see H13.
- **P05 can make 495 W on 40.4 g/h, with host exhaust.** 40.4 g/h × 23.4 MJ/kg
  = 945 W. Gross 580 W needs 61.4% conversion, so ~800 W must come from the host
  slipstream. That is what "boost/idle only" means. v2 defect 5 becomes: the
  host-exhaust input column is missing, so P05 reads as a 61% machine.
- **The LIBS question is real, not a conflation.** RFQ-04 buys a 200–850 nm
  spectrometer and the mk4-4 sheet runs QA-08 on ERR-P05 at 6.2 ms. There are
  two optical devices — the AS7341 photometer and the spectrometer. H5 narrows
  to: which one gates, unstated, and 100 Hz is the ECU loop rate not a spectral
  acquisition rate.
- **Mk4.4 has data.** The xlsx closes the archive gap.

## GATE — unchanged, plus G3 sharpened

G1. 383.84 W is counted as a "saving" and added to output while also being the
reservoir's duty. Relabel as recovered output and say the reservoir meets it.
Mk0's −47.0 W still excludes it.

G2. Duty bases: 7,200 h (Mk4.0 §4, Mk5.0 §3), 7,195 h (Mk5.0 §4), 8,760 h
(M-96), and the ROI sheet's per-row split.

G3. **Now sourced and worse.** The pellet table fixes feed at 254.3 / 247.3 /
742 / 303.8 / 40.4 g/h, each matched to 1,752 W thermal — that part is clean and
is the best work in the corpus. But two orphan rates survive: **279 g/h** (M-95,
Mk5.0 §3) and **0.3502 kg/h** (M-75, Mk4.0 §4, 1,580-pod scaling). Neither is a
formulation. 269.54 g/h also appears in M-33a/M-34 with no source. Replace all
three with 254.3 and the global model drops 35%.

G4. Electrical figures: 337.9 / 475 / 485 / 495 / 500. 485 and 495 are derived;
475 is P03's with a 25 W bearing budget. 337.9 and 500 are not.

G5. **Four capex figures, now separable.** RFQ COGS $985/pod · distributor
$1,650 (Mk5.0 §6) · MSRP $2,850 (M-76, Mk4.0 §4) · $3,497/pod (Mk4.2 M-60,
$262,250/75 — MSRP plus ~$48,500 of pilot overhead). Mk5.0's $82,500 container
is the distributor basis. Label each.

G6. M-05 uses ΔHf (285,830 J/mol) where M-02 correctly uses ΔHvap (41,200).
6.9× high; M-06 inherits.

## HIGH

H1. M-17 divides 104 mm by the loaded 33.6 kV. No-load is 67.2 kV; true margin
1.55×.

H2. M-94's 2.1% sulfur is tire crumb. P01 is <0.1%. P02 is the crumb pellet —
cite P02.

H3. 308 kg CaO and 748 kg gypsum per swap per array is a hopper, not a canister.

H4. 107.5 C junction derives from an 85 C chassis that is the box's own
temperature. Use external ambient; then check the surface against 58 C.

H6. Carbon double-credited: methane credit on the waste and grid credit on the
output, combustion CO2 never counted.

H7. 96 claimed, 24 printed, 76 in the manifest, 61 unevidenced.

H8. Mk4.2 M-63 ($39,454.65) vs §3 table ($37,198.26). $2,278 gap; payback flips
0.84 ↔ 0.85.

H9. M-61's 57,250 L is 56% of the fuel the savings line implies.

H10. 42.49 MWh grid credit is 13% of the fleet's own 325 MWh.

H11. Three array definitions (40 @ 495 / 50 @ 485 / 100,000).

H12. IPC-2221B cited for 33.6 kV; the 33.6 mm "requirement" is 1 mm/kV, derived.

**H13. QA-07's floor is below the design point.** Acceptance is ≥480 W; the pod
is rated 485 W and FAT-08 requires ≥485 W. A pod can pass QA-07 and fail its own
rating.

**H14. QA-01 and FAT-01 disagree by 10×.** QA-01 passes at ≤50 µA (1.0 GΩ);
FAT-01 requires ≤5.0 µA (10 GΩ). Same test, same 50 kV.

**H15. QA-03 cites a 60 V FET, Mk4.3 cites a 100 V FET.** 18.23 V is 3.29× on
60 V and 5.49× on 100 V.

**H16. FAT-05 tests 600 m³/h; M-07 displaces 7.07 m³/h.** 85× apart. Either the
collar slipstream or the core is mislabelled.

**H17. M-66's 75,840× is a packet ratio, not a byte ratio.** 6.553 GB/day ÷
92,160 B/day = 71,107×. The stated figure divides bytes/s by bytes/packet.

**H18. M-34's "0.856% of fuel HHV" uses P05's 23.4 MJ/kg, not the 269.54 g/h
feed's.** At 24.8 it is 0.808%.

## ROI sheet

Arithmetic clean — all five paybacks reproduce. Physics is not:

- **Fuel assumes 10 h/day, water assumes 20 h/day, in the same row.** Truck:
  1,548 L water = 0.212 × 20 h; 530 L fuel = 42% of the energy equivalent.
- **Ship and kiln claim 105–111% of energy equivalence.** 1,105 and 1,160 L/pod
  against 1,048 L/pod at 7,200 h. Displacing more diesel than the pod makes.
- **44,200 L/yr on a container ship is 0.1% of bunkers.** It is auxiliary
  diesel, not main-engine fuel. Say so or the ROI reads as main-engine savings.
- **The 50-pod kiln skid is $118,000 here, $150,000 in Mk5.0 §3, $82,500 net,
  $142,500 at MSRP.** Four prices, one skid.

## MEDIUM

M1. P01's 33% wood vs the zero-virgin-timber mandate — label it waste wood, and
stop counting the wood fraction as plastic in M-95.

M2. 247.50 kg embodied vs 248.10 t/yr abated. Check for a copy slip.

M3. Isolators at fn 8.5 Hz sit inside hull excitation.

M4. Three water streams, no mass balance; the 0.072 L/h retained in residue is
unstated.

## What holds — expanded

- The five formulations are thermally matched at 1,752 W. That is the strongest
  single artifact in the corpus.
- M-32 (0.3902 g) and M-33a/b reproduce exactly.
- M-04 is correct physics and correct arithmetic: raising the water to 90 C drops
  vapour pressure margin from 98.16 to 31.19 kPa, a real 68.23% relief.
- M-69 to M-72, M-64 to M-68 and the RFQ rollup all reproduce.
- QA-01 through QA-08 all passed with margin on the prototype.
- M-18's 6.2 ms inside 10.0 ms, M-20's 281.48 h, M-50's 65.0% headroom.
- Mk4.0 §4 and Mk4.2's NPV ladder are internally clean at their own bases.

## Bench tests

1. Feed reconciliation at the five formulation rates.
2. Hipot to breakdown, loaded and no-load (H1).
3. External surface at 40 C ambient (H4).
4. Sulfur on P01 and P02 (H2).
5. 600 m³/h vs core displacement on a flow bench (H16).

