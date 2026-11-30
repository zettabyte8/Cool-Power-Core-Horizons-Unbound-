# Drift log

The prompt is deliberately under-determined to capture design drift for
comparison across agents. This file records where each agent forked, so the
forks can be compared instead of averaged.

| Fork point | Readings taken | Agents | Resolved by |
|---|---|---|---|
| "outputs oxygen water electric" | 3 outputs / oxygenated water + power | ? | C8: O2 is consumed |
| "fuel 0.54 L H2O an hour" | water as fuel / water as product | all | D21: closed loop |
| "3000C" | compression exit / combustion peak | all | C2: combustion peak |
| "8-stage CW" | 8x total / 16x ideal | all | C6: 16x ideal, 33.6 kV loaded |
| "minimum 25000 hours" | flat floor / service interval | all | D22: split |
| "indefinite runtime" | any air / concentrated feed | all | D20 basis |
| "Vanadium/TiO2 SCR" | catalyst alone / catalyst + reductant | all | C7: reductant required |

Rule: a new fork point gets a row before it gets a decision. Do not resolve a
fork in the prompt text alone — the comparison is the product.