# File churn protocol

Agents snapshot. Repos move. Treat every snapshot as stale.

## Rules

1. **Version goes in the filename**, not just the label. `openclaudia-power-core-v4.html`, never
   "power core" overwritten in place.
2. `(old)` suffix is for *your* archival copies — agents should never depend on it, because a file
   named `(old)` may still be the live one.
3. **Shared-name files get patch fragments, not rewrites.** `index.html` and `README.md` change too
   often to hand a full replacement to. Ship `portal-v5.html` and `README-addendum.md` instead.
4. Any agent output must carry a stamp so you can tell it apart from repo state:

```html
<meta name="oc-version" content="4.0.1">
<meta name="oc-built" content="2026-12-01T00:00:00Z">
<meta name="oc-template-sha" content="a1b2c3d4">