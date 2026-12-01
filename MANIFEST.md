# Apply order

Run from the repo root. Do this on a branch.

| # | Action | Path |
| :-- | :-- | :-- |
| 1 | Add | `openclaudia-power-core-v4.html` |
| 2 | Add | `openclaudia-venice.html` (replaces existing) |
| 3 | Add | `openclaudia-ollama.html` (replaces existing) |
| 4 | Replace | `index.html` |
| 5 | Add | `.github/workflows/deploy-pages.yml` |
| 6 | **Delete** | `deploy-pages.yml` (root — the duplicate) |
| 7 | Add | `i18n-INDEX.md` |
| 8 | Replace | `README.md` |
| 9 | Run | rename script in `FILENAME-MAP.md` |
| 10 | Commit + push | |

## Pre-push check

```bash
grep -RIn --include='*.html' --include='*.md' '%20\|%28\|%29' . | grep -v node_modules
test -f .github/workflows/deploy-pages.yml && echo "workflow in place"
test ! -f deploy-pages.yml && echo "root duplicate removed"
test -f i18n-INDEX.md && echo "badge target exists"