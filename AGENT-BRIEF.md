# Brief for the next agent

You are picking up a half-finished refactor. Read this before opening any file.
Working from a snapshot? Assume it is stale. `git fetch && git diff origin/main` first.

## Do exactly one task

**Split `openclaudia-power-core-v5.html` into `build/parts/` and prove the rebuild is identical.**

Nothing else. Do not add features. Do not "improve" while you're in there. A narrow change
that completes is worth more than a broad one that hits a limit mid-file.

### Steps

1. Create `build/parts.json` with slots and order:
   `00-head`, `10-styles`, `20-shell`, `30-setup`, `40-logic`, `90-tail`.
2. Create `build/split.mjs` — reads the single file, cuts on the markers listed in `COORDINATION.md`,
   writes each part. Print byte counts.
3. Create `build/build.mjs` — concatenates parts in order, writes the single file.
4. Verify: `node build/build.mjs` then `diff <(git show HEAD:openclaudia-power-core-v5.html) openclaudia-power-core-v5.html`
   → must be empty. If not empty, the split is wrong. Fix it before anything else.
5. Add the generated-file banner to the output: `<!-- GENERATED from build/parts/ — do not edit directly -->`
6. Log it: `## DONE <claim-id>` in `WORK-LOG.md`, move the claim to `closed` in `status.json`.

If you run out of room, `## HANDOFF` the part you were on with exact state. Never leave a
half-written part unlabelled.

## What exists

| File | State |
| :-- | :-- |
| `openclaudia-power-core-v5.html` | current flagship, v2 layout, 13 providers, setup wizard |
| `openclaudia-power-core-v4.html` | previous, simpler shell |
| `portal-v5.html` | additive portal, does not replace `index.html` |
| `openclaudia-venice.html`, `-ollama.html` | provider editions, generated |
| `build/build-providers.mjs` | generator, currently targets the Venice template |
| `COORDINATION.md`, `WORK-LOG.md`, `status.json` | the protocol — read all three |

## Do not touch

- `README.md`, `index.html` — shared-name files, live edits in flight, patch fragments only
- `deploy-pages.yml` at repo root — obsolete, delete only if `.github/workflows/deploy-pages.yml` exists
- anything under `build/parts/` you have not claimed

## House rules

- Version in the filename. Never overwrite in place.
- Generated files are regenerated, not hand-edited.
- Append to `WORK-LOG.md`, never rewrite it.
- Claim before edit. One part, one owner.
- Escape all interpolated user data with the existing `esc()` before it hits `innerHTML`.
- Every panel scrolls and every splitter is draggable. Don't regress either.