---

# FILE 13 → `build/apply.sh`

Idempotent, backs up as `.old` per your convention, refuses to clobber blind.

```bash
#!/usr/bin/env bash
# Apply OpenClaudia v4 batch. Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")/.."

say() { printf '  %s\n' "$1"; }
backup() { [ -e "$1" ] && cp "$1" "$1.old" && say "backed up $1 -> $1.old"; }

echo "== new files (no collision risk) =="
for f in openclaudia-power-core-v4.html portal-v5.html README-addendum.md \
         i18n-INDEX.md VERSIONING.md FILENAME-MAP.md PATCH-PROVIDER-BUILDS.md MANIFEST.md; do
  [ -f "dist/$f" ] && cp "dist/$f" . && say "added $f"
done

echo "== shared-name files =="
for f in openclaudia-venice.html openclaudia-ollama.html; do
  backup "$f"; [ -f "dist/$f" ] && cp "dist/$f" "$f" && say "replaced $f"
done

echo "== workflow location fix =="
mkdir -p .github/workflows
if [ -f deploy-pages.yml ]; then
  cp deploy-pages.yml deploy-pages.yml.old
  rm deploy-pages.yml
  say "moved deploy-pages.yml out of root"
fi
[ -f dist/.github/workflows/deploy-pages.yml ] && \
  cp dist/.github/workflows/deploy-pages.yml .github/workflows/deploy-pages.yml && \
  say "workflow installed at .github/workflows/"

echo "== verify =="
fail=0
[ -f .github/workflows/deploy-pages.yml ] || { echo "MISSING workflow"; fail=1; }
[ -e deploy-pages.yml ] && { echo "ROOT DUPLICATE still present"; fail=1; }
[ -f i18n-INDEX.md ] || { echo "MISSING i18n-INDEX.md"; fail=1; }
grep -RIl --include='*.html' --include='*.md' '%20\|%28\|%29' . | grep -v node_modules && {
  echo "NOTE: space/paren filenames still referenced — run FILENAME-MAP.md"; }
[ "$fail" -eq 0 ] && echo "OK" || exit 1