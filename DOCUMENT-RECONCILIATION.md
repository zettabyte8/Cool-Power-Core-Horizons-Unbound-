RECONCILIATION REGISTER · which document governs

The corpus now contains two products and four price points for one skid. Until
this register is filled in, no external reader can tell what is being sold.

## Product definition

| | Air-only (V2.0 manual) | Pellet (Mk line) |
|---|---|---|
| Fuel | ambient VOCs only | CPC-P01–P05 pellets |
| Electrical export | 0.0 W, dissipated internally | 485–495 W DC per pod |
| HV | 14–18 kV DBD | 33.6 kV CW |
| Bus | 12–18 kV / 24–48 V / 3.3–12 V | 24 / 48 / 400 V |
| Compression | 18:1–24:1 | 30:1 |
| Tier 4 / container | 4.2–5.8 kW, 1,400–2,200 L/day | 24.25 kW, 92,856 L/yr |

**Decision needed:** are these one product line with a fuel option, or two? The
documents read as two and the numbering (2.0 vs Mk5.0) implies the manual is
either much older or much newer. Neither is stated.

## Price for one 50-pod container

| Figure | Source | Basis |
|---|---|---|
| $82,500 | Mk5.0 §3, §6 | $1,650/pod, distributor, after 45% grant |
| $118,000 | Fleet_Industrial_ROI, kiln row | $2,360/pod |
| $142,500 | 50 × $2,850 | MSRP |
| $150,000 | Mk5.0 §3 | gross turnkey, pre-grant |

RFQ COGS is $985/pod at 500 units and $1,237.50 at 10. Every payback in the
corpus divides a different one of these by the same savings stream.

## Feed rate

| Rate | Source | Status |
|---|---|---|
| 254.3 g/h | P01 | **authoritative** — 1,752 W thermal |
| 247.3 | P02 | authoritative |
| 742 | P03 | authoritative |
| 303.8 | P04 | authoritative |
| 40.4 | P05 | authoritative, needs host-exhaust column |
| 269.54 | M-33a, M-34 | orphan |
| 279 | M-95, Mk5.0 §3 | orphan |
| 0.3502 kg/h | M-75, Mk4.0 §4 | orphan |

## Electrical output

| Figure | Source | Status |
|---|---|---|
| 495 | M-10, exhaust-coupled | derived |
| 485 | M-09, pellet mode | derived |
| 475 | P03 row | derived, 25 W bearings |
| 500 | Mk4.2 lineage row | orphan |
| 337.9 | ecosystem spec | orphan, implies 157.1 W parasitic |

## Duty

7,200 h · 7,195 h · 8,760 h · 10 h/day fuel · 20 h/day water. Five bases.

## Equations

96 claimed · 76 in the Mk4.5 manifest · 24 printed · 61 unevidenced. The manual's
M-04 is the only overlap between the two documents and it is used correctly.

## Resolution order proposed

1. Product split: one page, air-only vs pellet, export 0 W vs 485 W.
2. Feed: strike the three orphans, keep the five formulations.
3. Electrical: strike 337.9 and 500 until derived.
4. Price: COGS / distributor / MSRP / pilot-overhead, four labelled columns.
5. Duty: per-class, from the 6,000 / 7,600 / 8,760 column, and 7,200 labelled a
   mean.

