---

## v4 batch (additive)

- **`openclaudia-power-core-v4.html`** — flagship. 20 skills, 10 providers, resizable panels,
  text scaling, buffered streaming, stop/retry, markdown view toggle. Supersedes v3.
- **`portal-v5.html`** — newer portal. Link it from the top of this README instead of editing
  the existing `index.html` if that file has moved on.
- **`openclaudia-venice.html` / `-ollama.html`** — rebuilt editions, generated from the shared
  template. Regenerate with `node build/build-providers.mjs`; never hand-edit.
- **`.github/workflows/deploy-pages.yml`** — Pages deploy. The old root-level `deploy-pages.yml`
  was never loaded by Actions; delete it.
- **`i18n-INDEX.md`** — the target the language badge points at, previously missing.
- **`FILENAME-MAP.md`** — renames the 11 files containing spaces and parentheses.
- **`VERSIONING.md`** — how to work against this repo without stale snapshots.

### One-line addition to the top of this README

```markdown
**[→ Portal v5](portal-v5.html)** · **[→ Power Core v4](openclaudia-power-core-v4.html)**