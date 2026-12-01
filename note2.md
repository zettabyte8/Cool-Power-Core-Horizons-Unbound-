`node build/build.mjs` stitches them into the single file. Generated file gets a banner:
`<!-- GENERATED — edit build/parts/, not this file -->`

## What to claim

| Part | Contains | Who touches it |
| :-- | :-- | :-- |
| `10-styles.html` | CSS only | layout work |
| `30-setup.html` | provider cards, key steps | onboarding work |
| `40-logic.html` | JS | behaviour work |

If a change spans parts, claim all of them and say so in the claim line. Never claim all three
casually — that is the same as no coordination.

## Check before you start

```bash
grep -n "^## CLAIM" WORK-LOG.md | tail -20      # active claims
grep -n "^## HANDOFF\|^## DROPPED" WORK-LOG.md  # abandoned work to pick up
node build/check-leases.mjs                     # fails on double-claim or expired lease