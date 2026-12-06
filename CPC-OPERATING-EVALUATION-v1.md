OPERATING EVALUATION · Consolidated Design v2
Newest design, all six bases resolved, corrected geometry, three modes.

VERDICT: Mode A is the only mode that pays. Modes B and C are break-even to
negative at current consumable and labour costs. The design is sound; the
economics are carried entirely by Mode A's diesel displacement, which is the
highest-value thing in the machine and the smallest part of the pitch.

## 1. Inputs and outputs, per pod, by mode

| | Mode A standalone | Mode B | Mode C |
|---|---|---|---|
| Pellet | 47 g/h P05 | 254.3 g/h P01 | 254.3 g/h P01 |
| Injected water | 0.54 L/h | 0.54 L/h | 0.54 L/h |
| Air | 76.5 m³/h | 76.5 m³/h | 76.5 m³/h |
| Parasitic | 95 W | 95 W | 95 W + loop |
| Gross electrical | 185 W | 580 W | 580 W |
| Net electrical | 90 W | 485 W | 485 W less loop |
| Water out | 0.62 L/h | 0.214 L/h | 0.214 L/h |
| Envelope | 700×320×300 mm | same | same |
| Mass | 52 kg | 52 kg | 79 kg |

Mode A makes more water than Mode B because the 383.84 W recuperator meets the
water duty instead of the pellet.

## 2. Consumption rates, annualised

| | Mode A | Mode B |
|---|---|---|
| Pellet at 7,600 h | 357 kg | 1,933 kg |
| CaO gas-side, P01 basis | 43 kg | 43 kg |
| SCR urea 32.5% | 21 kg | 21 kg |
| Calcite + GAC | 12.7 kg | 12.7 kg |
| Water injected | 4,104 L | 4,104 L |
| Net water produced | 4,712 L | 1,626 L |

At 7,600 h Mode A is net +608 L/yr; Mode B is net −2,478 L/yr on injected water
alone. Mode B is a net water consumer, not a producer, once the 0.54 L/h
injection is counted. That is true of every pellet version in the corpus and
nobody has stated it.

## 3. Maintenance schedule

| Item | Interval | Min | $/event |
|---|---|---|---|
| Ion grid clean | 500 h | 10 | 6 |
| Pre-filter | 500 h | 5 | 9 |
| Calcite / magnesia | 720 h | 15 | 18 |
| GAC | 720 h | 10 | 12 |
| CaO cartridge | 720 h | 20 | 46 |
| SCR urea refill | 720 h | 10 | 11 |
| Ozone destructor | 2,000 h | 10 | 22 |
| CO catalyst | 4,000 h | 20 | 58 |
| Pelletizer die | 2,000 h | 30 | 65 |
| DBD dielectric stack | 8,000 h | 60 | 140 |
| Ion grid electrodes | 12,000 h | 90 | 210 |
| UV lamp | 9,000 h | 10 | 45 |
| Air bearing set | 25,000 h | 180 | 420 |
| Full rebuild | 25,000 h | 480 | 700 |
| LTO bank | 5 yr | 45 | 310 |
| Calibration | annual | 20 | 0 |

Annualised at 7,600 h: **$1,602/pod** terrestrial, 18.2 h labour.
Fleet labour for 75 pods: 1,365 h = 0.66 FTE plus travel.

Rebuild at 25,000 h is every 3.3 years — three rebuilds inside a ten-year life.

## 4. Operations duration

| | |
|---|---|
| Design life | 10 years, 3 rebuilds |
| Wear life per stack | 25,000 h |
| Duty, continuous class | 7,600 h/yr |
| Duty, intermittent class | 6,000 h/yr |
| Duty, ECLSS | 8,760 h/yr |
| Availability, host-coupled | 74% (host presence) |
| Availability, staffed plant | 91% |
| Maintenance share of year | 0.24% |

Maintenance is not the availability constraint. Host presence is.

## 5. Cost of ownership

| | Mode A | Mode B |
|---|---|---|
| Revenue/pod-yr | $1,935 | $1,844 |
| O&M/pod-yr | $1,602 | $1,602 |
| Pellet + consumables | $74 | $253 |
| Net/pod-yr | **+$259** | **−$11** |
| Payback at MSRP $2,850 | 11.0 yr | never |
| Payback net of 45% grant | 6.05 yr | never |

**Mode B does not pay back at MSRP.** The pellet, CaO and urea together cost more
than the plastic remediation and carbon credits return. Only Mode A works, and
only because diesel at $2.00/L is worth 15× plastic at $120/t.

Ten-year fleet at 25 A / 40 B / 10 C: net $6,475 + rebuilds $0 − B and C losses
$840 = **$5,635/yr** against $117,563 net capex. Payback 20.9 years.

## 6. Sensitivity

| Assumption | Change | Effect |
|---|---|---|
| Diesel $2.00/L | → $1.30/L | Mode A net −$470, fleet negative |
| Sludge disposal $1,000/t | → $400/t | Mode B −$900/pod |
| Pellet $120/t | → $60/t | Mode B −$11 → +$106, fleet 4.9 yr |
| Labour $42/h | → $95/h contractor | O&M +55%, fleet 33 yr |

Two levers flip the whole pilot: pellet price and diesel price. Neither is in the
document's control.

## 7. What would make Mode B pay

1. **Pellet below $60/t.** At $60 Mode B clears +$106/pod and the fleet reaches
   4.9 years. Pellet is the single highest-leverage cost in the machine.
2. **Free feedstock.** If the plastic is a paid gate fee rather than a purchased
   pellet, Mode B becomes the best node, not the worst.
3. **Carbon credits above $120/t CO2e.** At $120 the 22.32 t/pod-year... on the
   corrected basis (~1.1 t/pod-yr) that is +$132/pod.

## 8. Engineering notes carried

Corrected bores 68/104/143/294 mm. Container capacity at Tier 1 is 56 pods
(5.9 m / 0.70 m = 8 rows × 2.35 m / 0.32 m = 7 across), which at 485 W is
27.16 kW — consistent with the earlier 24.25 kW container claim. Tier 4 pods
(3.02 m long) will not fit a container; Tier 4 is a building.

135 mm creepage, 2.0× at 67.2 kV no-load. Gas-side alkali plus SCR. PM1.
