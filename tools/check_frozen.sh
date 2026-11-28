#!/usr/bin/env bash
# Checks that the taxonomy and skill files match the SHA-256 hashes recorded in taxonomy/FROZEN.md
# when the taxonomy was frozen (before the holdout papers were opened).
# Usage: ./tools/check_frozen.sh
cd "$(dirname "$0")/.." || exit 1
hashes=$(sed -n '/^```$/,/^```$/p' taxonomy/FROZEN.md | grep -E '^[0-9a-f]{64}  ')
[ -n "$hashes" ] || { echo "No hashes found in taxonomy/FROZEN.md"; exit 1; }
if command -v shasum >/dev/null; then sum="shasum -a 256"; else sum="sha256sum"; fi
if echo "$hashes" | $sum -c --quiet -; then
  echo "OK: all $(echo "$hashes" | wc -l | tr -d ' ') files match the frozen hashes."
else
  echo "Some files differ from the frozen version (listed above)."; exit 1
fi
