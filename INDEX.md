# INDEX — Project Cool Power Core

**Status:** live. Every generation listed, oldest to newest, both repositories.
**Rule:** one line per generation. Current at the top. New generations get a line before
the file is committed. If a file has no line, it is not part of the record.

## Current

| Generation | Repo | Files | What changed | Supersedes |
|---|---|---|---|---|
| rev 6.5 | original | master | Remediation reframe, four claim metrics, normalised ledger, 15–20,000 h life | rev 6.1–6.4 |

## Live generation map

| Old repo (v-series) | New repo (mk-series) | Subject |
|---|---|---|
| v9 | — | earliest traced baseline |
| v13–v17 | mk3-2 … mk3-5 | audit, remediation, mineral, industrial, commercial |
| v18–v21 | mk3-6 … mk3-8 | pellet, lifecycle, hardware, master assembly |
| v22 | mk3-9 | predictive ECU, release |
| v23–v26 | mk4-0 … mk4-9 | sim, deployment, patent portal, QA, fleet |
| v27 | mk5-0 … mk5-9 | master compendium, microgrid, disaster, WWTP, wildfire, ECLSS |
| v28–v31 | mk6-0 … mk6-9 | handbook, arctic, pharma, maritime, smelter, RAS, farm |
| v32–v33 | mk7-0 … mk7-9 | SAF, DAC, NH3, VPP, PV-wind, NdFeB, ZLD, DLE |
| v34 (absent) | mk8-0–mk9-7 | batched batch, pending |
| v35 (planned) | mk10-0–mk10-9 | derated public summary, compendium, audit, Series A |
| — | mk11-0–mk11-3 | suits, helmet/collar CAD, coherent suit |
| — | V6, V7 sol | reserve coin contracts |

**The map is a guess and must be corrected by you.** Fill in the cells you know and
delete the rows that are wrong. An imperfect index beats no index.

## Standing conventions

- Ledger normalised to plasma = 100 units (D6). Never per-cycle.
- Steam cap 6% mass / 8% molar hard, 3.5–4% typical (D11).
- Bypass is the default mode, 19 W, 0.42 L/h water (D17).
- Altitude booster is not default; 65 W at 1,500 m, 200 W at 4,400 m (D16).
- Break-even basis: 2,000 ppm toluene (v27).
- Life: 15,000–20,000 h, bearing-limited.

## File rules

1. One subject per file. No `.md` + `.pdf` + `.xlsx` + `schema.json` quadruples.
2. Zips go to `/archive`. Nothing else lives there.
3. Screenshots go to `/media`. Nothing else lives there.
4. Superseded files go to `/superseded`, never deleted.