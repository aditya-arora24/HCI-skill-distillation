#!/usr/bin/env bash
# Checks that the final evidence record and the skill state the same paper version
# and contain no ACM-style page numbers (410-422). History files are not checked.
cd "$(dirname "$0")/.."
FILES="evidence/schemmer2023_checked.md skills/appropriate-reliance-protocol/SKILL.md skills/appropriate-reliance-protocol/references/evidence.md"
fail=0
for f in $FILES; do
  grep -q "arXiv v3" "$f" || { echo "MISSING version statement: $f"; fail=1; }
  if grep -nE "pp?\. ?4(1[0-9]|2[0-2])\b" "$f"; then echo "ACM page number found in $f"; fail=1; fi
  if grep -niE "not yet checked|unchecked" "$f"; then echo "Unchecked-status text found in $f"; fail=1; fi
done
[ $fail -eq 0 ] && echo "OK: all final files state arXiv v3 and contain no ACM page numbers."
exit $fail
