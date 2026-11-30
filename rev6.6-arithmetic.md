# rev 6.6 — arithmetic behind corrections C2, C6, C5

## 1. Compression temperature (C2)
T2 = T1 * r^(gamma-1), T1 = 298.15 K, r = 30.

gamma 1.40: 30^0.40 = 3.898  -> 1162.2 K = 889.0 C
gamma 1.30: 30^0.30 = 2.774  ->  827.2 K = 554.1 C

To reach 3273 K: ratio 10.976, ln 2.3958, /3.4012 = 0.7044, gamma = 1.704.
With 90 C preheat (363.15 K): ratio 9.013, ln 2.1987, gamma = 1.646.

Conclusion: no physically available gamma reaches 3,000 C by compression at 30:1.
3,000 C is the plasma/combustion peak. Quoted compression exit: 889 C.

## 2. Multiplier voltage (C6)
Ideal CW no-load output = 2nV. n = 8, V = 4.2 V -> 67.2 V.
Transformer 1000x -> 67.2 kV no-load.

At 20 W and 33.6 kV, load current = 0.595 mA.
Droop dV = n*I/(f*C). For dV = 33.6 kV at n = 8, f = 2 MHz:
C = 8 * 0.595e-3 / (2e6 * 33.6e3) = 70.8 pF per stage.

So: 48-100 pF per stage, 67.2 kV no-load, 33.6 kV at 20 W, 50% droop.
Consistent. The original "8-stage" was right and my earlier 16x note was wrong.

Gap check: air breakdown ~30 kV/cm at 1 atm, so 67 kV needs ~22 mm.
At 0.58 atm the field drops further and the gap must open further.
Clamp gap across the output, set for the lowest pressure. See C10.

## 3. Water yield (C5)
C7H16 + 11 O2 -> 7 CO2 + 8 H2O, M = 100.2 g/mol.
61 g/h = 0.609 mol -> 4.87 mol H2O = 87.7 g/h = 0.0877 L/h.

For 0.54 L/h net you need 0.54 / 0.0877 = 6.16x, i.e. ~375 g/h fuel, or a
humid intake supplying the difference. At 2,000 ppm and 11 m3/h the fuel is
~24 g/h, so ambient humidity carries the rest and net export in dry air is
negative. State intake humidity with every water claim.