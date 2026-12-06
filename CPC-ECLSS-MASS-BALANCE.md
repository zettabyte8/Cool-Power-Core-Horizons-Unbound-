ECLSS BALANCE · four crew, Mode C, per day

Sizing rule: one pod per crew member plus one spare. Five pods.

## Supply

| | |
|---|---|
| Electrical, 5 × 11.88 kWh | 59.4 kWh |
| Water, 5 × 5.09 L | 25.5 L |
| Clean air | 600 m³/h |

## Demand

| | |
|---|---|
| Potable 4 × 3.5 L | 14.0 L |
| Electrolysis water for 3.36 kg O2 | 3.78 L |
| Electrolysis energy | 16.8 kWh |
| Zeolite CO2 regen, 4.0 kg at 1.5 kWh/kg | 6.0 kWh |
| Bosch, 4.0 kg at 1.2 kWh/kg | 4.8 kWh |
| Pumps, control, lighting | 8.0 kWh |
| **Total energy** | **35.6 kWh** |
| Energy surplus | 23.8 kWh |

## Closed loops

**Oxygen.** 3.36 kg/day at 99.5%. The machine supplies the water and 16.8 kWh to
make it. H2 co-product 0.42 kg/day, all of it consumed downstream.

**CO2.** 4.0 kg/day. Bosch: CO2 + 2H2 → C + 2H2O. Needs 0.364 kg H2, has 0.42.
Returns 3.27 kg water. Solid carbon 1.09 kg/day accumulates — 398 kg/yr, the
only true waste.

**Water.** 25.5 supply + 3.27 Bosch = 28.77 in; 3.78 electrolysis + 14 potable =
17.78 out. Surplus 10.99 L/day for hygiene. The loop closes without a urine
processor at baseline hygiene; above ~11 L/person/day it does not.

**O2 partial pressure.** Maintained by electrolysis rate against a metabolic
model, not by the air output. Clean air output holds total pressure and N2
diluent against leak; it does not hold ppO2.

## Mass

| Item | kg |
|---|---|
| 5 pods at 11.7 kg | 58.5 |
| Electrolyser | 22 |
| Bosch reactor | 18 |
| Zeolite beds | 14 |
| Dry cooler | 9 |
| Controls, cabling | 11 |
| **Dry mass** | **132.5** |

## Consumable — the problem

5 pods × 254.3 g/h × 24 h = 30.5 kg/day of P01. A 900-day surface mission needs
27.5 t. That is the ECLSS mass driver and it is not solvable by making the pod
lighter.

Three routes, in order of preference:

1. **Local pellet production.** Mk3.0 already describes on-the-fly pelletizing;
   on Mars the regolith route is P03 at 742 g/h. Local production removes the
   consumable entirely but raises the power requirement 2.9× per unit output.
2. **Reduced duty.** Run 3 pods at full load and 2 at 40% on a metabolic
   schedule. Cuts pellet ~30% and costs O2 margin.
3. **Carry it.** 27.5 t for 900 days is comparable to ISS consumables for the
   same crew-days, so it is survivable, not competitive.

## What this design does not do

- It does not make oxygen from air. It makes water and power, then oxygen.
- It does not close nitrogen. N2 is a consumable at leak rate.
- It does not regenerate its CO2 sorbent thermally without 6 kWh/day.
- It accumulates 398 kg/yr of carbon.

## Verification before Mode C is claimed

1. Bosch run length to fouling on a 30-day bench.
2. Electrolyser at 5.0 kWh/kg with the machine's own water quality.
3. ppO2 control authority against a 4-crew metabolic trace.
4. Pellet production rate on the P03 regolith route.

