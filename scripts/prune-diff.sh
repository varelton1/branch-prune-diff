#!/bin/sh
set -eu
before=$(mktemp); after=$(mktemp)
trap 'rm -f "$before" "$after"' EXIT
cutoff=$(TZ=UTC date -u -d '30 days ago' +%Y-%m-%dT%H:%M:%SZ)
while IFS=, read -r ref ts; do
  printf '%s,%s\n' "$ref" "$ts" >> "$before"
  [ "$ts" \> "$cutoff" ] && printf '%s,%s\n' "$ref" "$ts" >> "$after"
done
diff -u "$before" "$after" || true