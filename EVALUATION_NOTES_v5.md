# Cool Power Core: Evaluation Notes (Claude)

**Version:** v5 (file: `EVALUATION_NOTES_v5.md`). Each new version gets a new file name so the repo keeps a complete history.
**Last updated:** November 29, 2026
**Status:** PRELIMINARY. Based on the original README (v3.1), the original prompt, the Rev 6.5 master, supporting documents uploaded to chat, and the V6 coin contract. Most files in the new repository have not been read yet.
**Nature of this document:** An AI-assisted desk review. It is not independent validation, not peer review, and not a substitute for measurement. Claude, Venice.ai, and Gemini are all language models; agreement between them is a consistency check, not evidence that the physics works.

---

## 1. What has and hasn't been reviewed

| Item | Status |
|---|---|
| Repository front page and README (v3.1, dated Nov 24, 2026) | Read |
| Names of roughly the first 100 files in the listing | Seen, not opened |
| Individual files, commit history, PDFs, spreadsheets, zips | Not read (the fetch tool refused those URLs) |
| Venice audit (`venice_ai_engineering_audit_v3.md`) | Not read |
| Original prompt (Gemini era), supplied by the designer in chat | Read (see section 3.5) |
| Oldest files / Gemini's first outputs / v1 to v8 | Not read |
| Rev 6.5 master, WHAT_IT_IS.md, to-do.md, funding.md | Read (uploaded; see sections 3.7 and 3.9) |
| V6.9 Surface3D and Foundry Suite zip (game HTML, fulfillment test, deploy script, guide) | Read (no main contracts inside) |
| `CoolPowerCoreReserveCoinV6.sol` (original repo, 239 lines) | Read (see section 3.8) |
| `CoolPowerCoreHardwareFulfillment.sol`, ReserveCoin V2 to V5 | Not read |
| New repo `Cool-Power-Core-Horizons-Unbound-` (7 commits) | Listing seen only: session archives mk4-1 to mk11-3, complete spec, regulatory blueprint, Series A binder, term sheet, game versions. Fetch was rate-limited; contents not yet read |
| Core files v9 to v34 | Not read |

## 2. Plan for the rest of the review

1. Read the **oldest files first** (original prompt, first README, changelogs) to understand the starting model and its assumptions.
2. Move forward through versions v9 to v34, tracking every parameter that changes (parasitic load, break-even VOC level, efficiencies, radical yields).
3. For each change, record **why** it changed: new physics or measured data, versus a re-prompted assumption.
4. Read the Venice audit and the master comparison last, and check them against the traced assumptions.
5. Produce a final assessment of validity and net impact.

## 3. Preliminary observations (README v3.1 and original prompt)

### 3.1 Energy balance does not obviously close (needs checking)

Using the README's own numbers:

- Swept volume 39.27 cm³ at 50 Hz = 1.96 L/s = 117.8 L/min intake air
- At about 25 °C and 1 atm (about 24.45 L/mol): about 0.080 mol/s of air
- VOC at 140.6 ppmv (toluene-equivalent): about 1.1 × 10⁻⁵ mol/s
- Toluene heat of combustion is roughly 3.7 to 3.9 MJ/mol, so the chemical energy flow is **about 42 to 44 W**
- Stated parasitic load is 28.5 W, so break-even would require **roughly 65% conversion of chemical energy to electricity**. That is above what small engines typically achieve.
- The README lists preheat heat flows of 40.79 W (sensible) + 342.38 W (latent). These match the thermodynamics for 0.15 g/s of water (heating 25 to 90 °C, plus latent heat of vaporization), so the arithmetic is fine.
- **How to read the 342 W matters.** If it is latent heat recirculated within the loop (evaporate, then condense and give the heat back), it is not a net energy source and does not change the balance above. If it is new heat that must come from the exhaust, it is about 9 times the chemical energy available at the break-even VOC level, and the balance does not close.

**Open questions:** Is the latent heat recirculated within the loop or drawn from an outside source? What is the net heat the exhaust must supply after recovery, and where does it come from in the standalone air-scrubbing case? If external waste heat is needed, break-even should be defined with that input stated explicitly. These calculations assume intake conditions and that the VOC is the only fuel; the author may define inputs differently.

**Inputs supplied by the designer (not chosen by the AI):** the 90 °C preheat temperature and the original NTP energy step-up (later evaluated for replacement with a modified Slayer coil). Both directly set the modeled energy numbers.

### 3.2 Numbers are modeled, not measured

The README's headline figures (for example the 5.1× reduction in break-even VOC, from 722.4 ppmv to 140.6 ppmv, and the drop in parasitic draw from 49.0 W to 28.5 W) come from swapping a component in a model. No bench data is included. The bench test checklist exists, but results do not.

### 3.3 Plausible building blocks

Non-thermal plasma and cavitation for pollutant destruction, catalytic ozone quenching with MnO₂, waste-heat recovery, and free-piston linear alternators are all real technologies with literature behind them. The unproven part is the integrated, self-powering system.

### 3.4 Scope and dual-use

The file listing includes items outside air and water remediation (armor and an "Atmos Rifle," flight suits, a robot dog, game specifications, and cryptocurrency smart contracts). These need separate review for dual-use risk and for how they affect the credibility of the core claims. Any funding or token offering based on unmeasured performance claims carries risk for the people who put money in.

### 3.5 The original prompt (what was supplied vs. what was calculated)

**Specified by the designer in the prompt:** MnZn ferrite U-core transformer (1000x) with an 8-stage Cockcroft-Walton multiplier; 4.2 V / 20 W plasma input; 33.6 kV; 30 W cavitation; 90 °C preheat from exhaust; 50 Hz opposed free-piston; 25 mm bore, 40 mm stroke, 30:1 compression; 5 micron air bearings; YSZ liners; 0.54 L/hr of water; 15 W for the ECU and valves; and goals of "indefinite runtime," "minimum 25000 hours," and "increase efficiency." The prompt also asks the model to "math calculate output."

**Checks that pass:**
- 33.6 kV = 4.2 V x 1000 x 8. The voltage is arithmetic on the supplied inputs, not derived from breakdown physics. (If "8-stage" means 8 voltage-doubler stages, the ideal no-load gain would be 16x, not 8x. This should be clarified.)
- Two opposed 25 mm x 40 mm pistons give 39.27 cm3 swept volume and 1.96 L/s at 50 Hz, matching the README's 117.8 L/min.
- Adiabatic compression at 30:1 from 25 °C gives about 890 °C and about 117 bar (about 83 bar at a polytropic exponent of 1.3). The README's about 860 °C and about 90 bar are in the plausible range.
- Mean piston speed of 4 m/s is modest.

**Concerns:**
1. **The goal is built into the prompt.** "Indefinite runtime," electricity plus clean water output, and "increase efficiency" are stated as requirements, so a model asked to calculate the output is steered toward results that satisfy them. The README's self-powering break-even may reflect that steering, not an independent finding. Keep this separate from whether the physics is right.
2. **Fuel and water roles (clarified by the designer).** The prompt lists "0.54 liter of H2O an hour" under "fuel," but the design intent is that the **pollutants in the intake air and water are the fuel**, and water is an **accelerant** that supplies OH, H, and O radicals for cracking them. Read that way, water is not an energy source, which is consistent with the thermodynamics: splitting 0.15 g/s of water would take about 2.4 kW, and the radicals give that energy back as they recombine. The prompt wording should be updated so it matches the intent. The real question is whether the pollutant stream carries enough energy (section 3.6).
3. **Possible double counting of waste heat.** The TEG, pyroelectric, PZT, Tesla micro-turbine, and linear alternator all draw on the same limited heat and pressure sources. Each should be checked against a single energy budget and the Carnot limit. PZT and pyroelectric harvesters typically yield milliwatts.
4. **5 micron air-bearing gap versus thermal expansion.** A 25 mm YSZ liner expanding about 10.5 ppm/K over a 500 K swing grows about 130 microns, roughly 26 times the gap. Holding 5 microns across the temperature range is a major engineering risk even if the thermodynamics works.
5. **Value drift between versions.** The prompt says 33.6 kV; the README says 34.2 kV. Track where and why this changed.

**Still needed:** Gemini's first response to this prompt, to see what it calculated and assumed, then the version-by-version changes.

### 3.6 Is there enough pollutant "fuel"? (feed-concentration check)

Using the baseline airflow (117.8 L/min) and toluene-equivalent VOC at about 3.9 MJ/mol:

| Feed | Chemical energy flow |
|---|---|
| 0.1 ppmv VOC (typical polluted urban air, order of magnitude) | about 0.03 W |
| 1 ppmv | about 0.3 W |
| 100 ppmv | about 31 W |
| 140.6 ppmv (README break-even) | about 44 W |
| 50 ug/m3 of carbon particulates (heavy urban PM2.5) | about 3 mW |

- Break-even at 28.5 W of parasitic load needs roughly 90 ppmv at 100% conversion to electricity, or about 300 ppmv at 30% conversion. That is **hundreds to thousands of times richer than ambient urban air.**
- Water side: the README's high-COD case (115,000 mg/L at 0.54 L/hr) carries about 240 W of chemical energy. Its stated net export of +284 to +520 W per core is more than that, so it depends on the stated 110 °C waste heat input. Dilute contaminants such as PFAS (ng/L to ug/L) carry essentially no fuel value.
- NOx and SOx are already oxidized and are not fuels; removing them costs energy or needs a reductant.

**Interpretation:** the self-powered claim looks plausible, at best, for concentrated streams (industrial solvent vapor, some exhausts, high-COD wastewater) and not for ambient urban air. For dilute streams the system would be a net energy consumer. That does not make it useless, since remediation can cost energy, but the honest metric there is **energy per unit of pollutant destroyed** (kWh per m3 of air, or J per liter), not self-sustaining operation. The README's baseline plasma draw of 9.8 W works out to about **5 J per liter** of intake air. As far as I know, published plasma VOC-removal work commonly reports tens to hundreds of J/L, so this figure needs measurement and comparison with the literature.

### 3.7 Rev 6.5 master (the refined version): reviewed

**Improvements:** it states "modelled, unmeasured," lists limitations, says the device "is a load in clean air," and positions engine mode as worthwhile only above about 2,000 ppm toluene. This resolves most of the energy-balance concern in section 3.1 and the feed-concentration concern in section 3.6.

**Checks run:**
- The 220 W engine-mode draw matches the residual heat loss of an 88% recuperator heating 3 L/s of air to 480 to 650 C (about 195 to 270 W).
- Net-output table versus my rough estimate (180 L/min, toluene at about 3.9 MJ/mol, 25.4% efficiency, minus 220 W): about +23, +424, and +1,263 W at 2,000, 5,300, and 12,200 ppm, against the table's -1, +338, and +1,046 W. The table is more conservative, which is the right direction.

**Open questions:**
1. **Throughput.** 180 L/min is about 11 m3/h, or about 0.36 air changes per hour in a 30 m3 room. Compare clean-air delivery rate against HEPA purifiers before claiming "better on every axis."
2. **Which mode meets M1?** The 19 W bypass mode cannot run the hot oxidizer stage (that needs roughly 200 W or more). If bypass is plasma-only, M1 (at least 99.9% destruction) should state the mode it applies to.
3. Water path claims (zero liquid discharge, PFAS destruction) are unmeasured; gates G1, FT-19, and M1 to M4 remain unrun.

### 3.8 CPC coin: `CoolPowerCoreReserveCoinV6.sol` review (original repo version)

**Critical**
- **Decimals mismatch.** Raw token amounts are multiplied by oracle prices with no decimals adjustment (this assumes the oracle returns decimal-adjusted prices; nothing says it does). Simulation: a 10,000 USDC deposit mints 1e-8 CPC, a 1 WETH deposit mints 3,200 CPC, and burning 1e-8 CPC then withdraws all 10,000 USDC. Any basket mixing 6-decimal and 18-decimal assets is drainable.
- **Does not compile.** The inventor address literal is all lowercase and fails the EIP-55 checksum. Correct form: `0x1419734ee0d1E213F4496d6BF088cc3b480ccEDF`.
- **Not a usable ERC-20.** No `approve`, `transferFrom`, or `Transfer`/`Approval` events, so it cannot trade on Aerodrome and the fulfillment contract cannot pull payment.

**Serious**
- Dividend claims pay from the contract's whole token balance (which also holds depositors' reserves) without matching accounting, so reserves can be consumed.
- Yield and dividend pushes can be front-run (deposit before, redeem after) to capture them.
- No minimum-output parameters on deposit or redeem (sandwiching, or burning for zero).
- USDT incompatible (token calls expect a boolean return); use SafeERC20.
- The oracle controls NAV; no staleness or deviation checks; tokenized ETFs have stale prices outside market hours.
- Redemption only works in an asset whose buffer is large enough, so "redeem at any time for any currency" is not guaranteed.
- Constructor is `(oracle, dividendToken)`, but the deploy script passes the Safe and inventor addresses, and the two test files target other signatures. Deploying as written would break the contract.

**No yield mechanism in the code.** `deployedStrategyValueUSD18` is never written and the 15/35/25/25 allocation constants are unused. Nothing can send funds to Lido, Beefy, Aerodrome, or ETFs. Any "yield" is whatever the Safe deposits itself, which is trust-based and unverifiable on-chain. Documents and game text that say "85% yield-routed" describe something not implemented.

**Positives:** the Safe has no function to withdraw deposits; direct token transfers cannot inflate NAV; `redeem` burns before paying out.

**Recommendation:** do not deploy with real funds. Fix decimals, add a full ERC-20 interface, add minimum-output checks, separate dividend accounting, use SafeERC20, add oracle safeguards, test on a testnet, and get a professional audit.

### 3.9 Legal and IP flags (not legal advice; confirm with attorneys)

1. **Investment via the Gnosis Safe.** The to-do plan (deposits count as investments, ROI after profit, bonus ROI for earlier investors) looks like an offering of securities in most jurisdictions. Exemptions exist but have requirements. Deposits to a Safe do not create enforceable rights without a legal entity and documents. Consult a securities attorney before accepting money this way.
2. **"Patent pending" versus an unfiled provisional.** The original README says "Provisional Patent Pending"; Rev 6.5 says the provisional is unfiled. Use the phrase only after filing. Public disclosure on GitHub may already affect patent rights, especially outside the US.
3. **License conflict.** CERN-OHL-S-2.0 (open hardware, share-alike, includes a patent license, as I understand it) conflicts with "all rights reserved" and with licensing-fee plans. Rev 6.5 notes the LICENSE text is absent.
4. **Hardware pre-orders** for products that do not yet exist raise consumer-protection issues, and escrow protects buyers only until the Safe settles an order.
5. **Coin and game claims.** Remove "real gains" and "stabilize the global economy." Label simulated dividends and stock tickers in the game as simulation. A payment-stablecoin regime (GENIUS Act; the OCC final rule takes effect January 18, 2027) bars yield on payment stablecoins, so a coin promising gains is an awkward fit.

## 4. Recommended first bench test (when funding allows)

Test **one subsystem** with independent instrumentation, for example the plasma stage:

- Measure electrical input power directly (calibrated power meter, not a model)
- Measure inlet and outlet pollutant concentrations (for example toluene by PID or GC)
- Report destruction efficiency per joule, ozone at the outlet, and uncertainty

A single measured result from a university lab or independent testing partner will support funding applications far more than additional modeled documents.

## 5. How to continue in a new chat

Paste or upload this file, then say which files from the review plan (section 2) to do next. Re-upload files as needed, because earlier chats' file contents do not carry over. Add new findings to section 3 and update the status table in section 1. Save each revision as the next version (`EVALUATION_NOTES_v6.md`, and so on) and add an entry to the change log.

## 6. Change log

- **v1** (2026-11-29): Initial notes from README-only review (`EVALUATION_NOTES.md`). Superseded by v2.
- **v2** (2026-11-29): Corrected the preheat comparison, since the 342 W latent heat may be recirculated within the loop rather than a net energy source. Added the designer-supplied inputs (90 °C preheat, original NTP energy step-up). Added version numbering.
- **v3** (2026-11-29): Added the original prompt analysis (section 3.5): supplied vs. calculated values, passing checks, and five concerns. Updated the review status.
- **v4** (2026-11-29): Clarified the roles of water (accelerant) and pollutants (fuel) per the designer. Revised concern 2 in section 3.5. Added section 3.6 (feed-concentration check): self-powering looks plausible only for concentrated streams; dilute streams make the system a net energy consumer.
- **v5** (2026-11-30): Added review of the Rev 6.5 master (3.7), the V6 coin contract (3.8, including a decimals-mismatch drain simulation), and legal and IP flags (3.9). Updated the review status for the new repository.
