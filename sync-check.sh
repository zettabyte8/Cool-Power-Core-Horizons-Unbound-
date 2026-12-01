---

# FILE 25 → `sync-check.sh`

```bash
#!/usr/bin/env bash
# Detect drift, unlogged edits and collisions. Read-only.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"

base="${1:-main}"
changed=$(git diff --name-only "$base"...HEAD 2>/dev/null || true)
[ -z "$changed" ] && { echo "CLEAN — no changes against $base"; exit 0; }

verdict="CLEAN"
echo "== changed files =="
printf '%s\n' "$changed"

echo
echo "== log coverage =="
while IFS= read -r f; do
  [ -z "$f" ] && continue
  if grep -qF "$(basename "$f")" WORK-LOG.md 2>/dev/null; then
    echo "  logged    $f"
  else
    echo "  UNLOGGED  $f"; verdict="UNLOGGED"
  fi
done <<< "$changed"

echo
echo "== claims =="
if [ -f status.json ]; then
  dupes=$(grep -o '"parts": \[[^]]*\]' status.json | grep -o '"[0-9][^"]*"' | sort | uniq -d || true)
  if [ -n "$dupes" ]; then
    echo "  COLLISION on:"; printf '    %s\n' $dupes; verdict="COLLISION"
  else
    echo "  no overlapping claims"
  fi
  open=$(grep -c '"state": "open"' status.json || true)
  echo "  open claims: $open"
fi

echo
echo "== generated files hand-edited? =="
if [ -f build/parts.json ]; then
  for g in $(git diff --name-only "$base"...HEAD 2>/dev/null | grep -E 'openclaudia-.*\.html$' || true); do
    if head -3 "$g" 2>/dev/null | grep -q "GENERATED"; then
      parts=$(git diff --name-only "$base"...HEAD | grep 'build/parts/' || true)
      [ -z "$parts" ] && echo "  $g regenerated with no part change — suspicious"
    fi
  done
else
  echo "  parts split not done yet — everything is a hand edit"
fi

echo
echo "VERDICT: $verdict"