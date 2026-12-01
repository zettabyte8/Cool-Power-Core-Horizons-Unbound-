---

# FILE 21 → `WORK-LOG.md`

```markdown
# Work log — append only, newest last

## CLAIM 2026-12-01T00:00Z agent:deepseek scope:foundation parts:all ttl:closed
Delivered evaluation + v4 + v5 + portal + deploy workflow + rename map.
See MANIFEST.md. No open work from this entry.

## HANDOFF 2026-12-01T00:00Z agent:deepseek part:build/parts/*
state: v5 exists as one file, not yet split into parts
next: run `node build/split.mjs openclaudia-power-core-v5.html` to create build/parts/*,
      then `node build/build.mjs` and confirm byte-identical output before any further edit
note: the generator in FILE 15 of the v4 batch targets openclaudia-venice.html and needs the
      /*@PROVIDER@*/ refactor first. v5 already has that object — retarget the generator at v5.

## CLAIM 2026-12-01T00:00Z agent:deepseek scope:todo-ingest parts:none ttl:open
Todo received. Items affecting this app are queued below. Nothing claimed yet.

### Queued from to-do.md — Claudia Web Interface section
1. ✅ v2 layout restored (sidebar + pills + cards + tabs) — done in v5
2. ✅ Panel resizing + scrolling — done in v5
3. ✅ v3/v4 provider breadth — done in v5 (13 providers)
4. ✅ Non-technical API setup — done in v5 (guided 4-step wizard, plain-English failures)
5. ⬜ Model **output variance** comparison doc (listed under Prompts to run)
6. ⬜ "Who would have thought" sponsorship doc — separate, not this app