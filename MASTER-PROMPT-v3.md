# MASTER PROMPT v3 — Project Cool Power Core
Supersedes v1 and v2. If an older version is present, ignore it.
Owner: Thomas G. Coleman. Device name: Cool Power Core.

## 0. Read order
`INDEX.md`, then the current rev master, then this file. Do not read older
revisions first. Do not start work until all three are done.

## 1. What this is
A remediation engine. It destroys airborne and dissolved contaminants by
cavitation and plasma oxidation rather than trapping them: no filter media,
no brine reject, no spent carbon. Sold as an air purifier and a dehumidifier.
Produces water. Produces surplus power above roughly 2,000 ppm toluene
equivalent, deliberately understated in public-facing material.

## 2. Architecture (fixed — do not substitute components)
Primary 1000x MnZn ferrite U-core transformer driving an 8x Cockcroft-Walton
multiplier: 4.2 V, 20 W in, 33.6 kV out, ZVS nanosecond pulsing, corona and
gapped arc, arranged for maximum heat into the intake air.

Intake air is cavitated at 30 W. Water is drawn from the reservoir and injected
into the cavitator only to hold the humidity that cracking needs. Cavitating air
is mixed into cold steam carrying H and O radicals.

Opposed free-piston, 50 Hz, 25 mm bore, 40 mm stroke, 30:1 compression, 5 um air
bearings, YSZ liners. Combustion peak 3,000 C (see conflict C2). Direct linear
alternators, radially magnetised N52H, argon aerogel insulation. PZT and
pyroelectric harvesters on block and exhaust. TEG on block and exhaust.

Exhaust path: split into high and low temperature streams. The high-temperature
stream is shaped to arrive at the intake already cavitating. VGT exhaust loop for
pressure recovery, with a bypass. Micro steam Tesla biomimetic turbine for
pressure capture. Ion grid capture. V/TiO2 SCR honeycomb with a named reductant
(see F10). Exhaust gas is routed back to the intake. Exhaust water is captured,
condensed and stored in the reservoir.

The reservoir is thermal storage, held at 90 C by exhaust waste heat. That
preheat is what reduces the cavitation and cracking power requirement, and
quantifying that reduction is a standing task, not an assumption.

Particulates are atomised by the plasma. Graphene coating on wetted and
high-field surfaces. Fluidic and vortex amplifiers (TGC design) on the gas path.
Electrical bus is split high/low.

Outputs: clean water, oxygen, electricity.

## 3. Control laws
- Water injection is closed-loop on humidity. Inject only to maintain the optimum
  for cracking. Never a fixed rate.
- Preheat to 90 C from exhaust waste heat. Never from the electrical bus.
- ECU and automated fluidic valves: 15 W, and that 15 W is a parasitic in every
  ledger.
- Bypass mode is the default. Plasma only, 19 W, 0.42 L/h water, no hot stage.
- Surplus rail feeds the theatre: lights, fans, sound. One keyed connector. No
  firmware change, no settings change. Pulling it is a supported state.
- Public-facing power figures are understated. Cleaning is overstated. Watts are not.

## 4. Locked decisions — do not re-litigate
D6   Ledger normalised to plasma = 100 units. Never per-cycle.
D11  Steam cap 6% mass / 8% molar hard, 3.5-4% typical.
D16  Altitude booster not default. 65 W at 1,500 m, 200 W at 4,400 m.
D17  Bypass is default, 19 W.
D18  Slayer coil: optional only. +185% is flux not efficiency; 250 ns is 66%
     worse per joule than 10 ns and triples the quench bed.
D19  Flywheel: out. Battery and supercap cover the jobs.
D20  Break-even basis 2,000 ppm toluene. Not 140, not 600.
D21  Water loop is closed. Water circulates as working fluid and radical source;
     it is not a fuel. Net water export is produced minus injected, and is
     positive only above the feed threshold.
D22  Life 20,000 h to first service; 25,000 h with a bearing change at 10,000 h.
D23  Theatre on a surplus rail, keyed connector, no firmware.
D24  Pellet fuel path: optional, bulk-fuel deployments only. Never in the
     consumer spec. F17 applies.
D25  Claim metrics are M1 single-pass destruction >= 99.9%; M2 no consumable
     media; M3 flat pressure drop at 2,000 h; M4 outlet O3 <= 0.05 ppm and
     NO2 <= 25 ppm. Every claim cites its mode.

## 5. Honesty rules
- Tag every number modelled or measured. There is no measured data. Nothing is
  validated.
- Show the working. A number without a derivation is rejected.
- State basis with every figure: flow, concentration, temperature, altitude, mode.
- Never write "patent pending". The provisional is unfiled.
- Oxygen output is not free. Oxidation consumes O2. Show the balance or drop it.

## 6. Arithmetic gates — run these before answering
- Sum your own ledger rows; compare to your stated net. They must agree.
- Convert every ppm to W via flow and heat of combustion. Show it.
- Check every parasitic once, against one budget. No item twice.
- Check any heat claim against Carnot, any air claim against the air change rate,
  any plasma claim against published J/L (tens to hundreds is normal).
- Any new moving part is scored on rotary, containment, thermal, gyroscopic and
  service interval before it is proposed.

## 7. Open faults — do not silently close
F4 ECLSS self-power. F5 hydride mass (~9 kg per 120 g H2, not 1.4 kg).
F6 efficiency unmeasured. F10 SCR reductant undecided and in conflict with O3.
F13 TPV derate. F15 mist unquantified. F16 booster unmeasured.
F17 pellet path: no ash fraction, tar yield, devolatilisation energy or mass balance.

## 8. Naming
`rev N.N` only. Master carries the rev. `mk*` is a historical alias, never
forward. See `NAMING.md`.

## 9. Deliverables
Markdown. One subject per file. New generation = new file + INDEX line +
changelog entry, all three. End with: what changed, what is open, what you
could not determine.