#!/usr/bin/env bash
# validate-repo.sh (Task 5) - checks required files, balanced code fences,
# relative links and script syntax; reports missing evidence. Never creates
# evidence itself. Usage: ./validate-repo.sh
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1
fail=0
ok()   { printf '  [ OK ] %s\n' "$1"; }
bad()  { printf '  [FAIL] %s\n' "$1"; fail=1; }
warn() { printf '  [TODO] %s\n' "$1"; }

echo "== Required documentation =="
for f in README.md project-planning/plan.md implementation/implementation.md \
         incident-response/ir-simulation.md reports/Capstone-Report.md \
         reports/Post-Incident-Report.md reports/requirements-matrix.md \
         reports/submission-checklist.md evidence/EVIDENCE-CHECKLIST.md \
         video/video-script.md scripts/detect-bruteforce.sh scripts/contain-attacker.sh \
         scripts/ir-report-helper.sh scripts/validate-repo.sh; do
  [ -f "$f" ] && ok "$f" || bad "missing: $f"
done

echo; echo "== Code fences balanced =="
ok_f=1
while IFS= read -r f; do
  n=$(grep -c '^```' "$f" || true)
  [ $((n % 2)) -ne 0 ] && { bad "$f odd fence count ($n)"; ok_f=0; }
done < <(find . -name '*.md')
[ $ok_f -eq 1 ] && ok "all Markdown balanced"

echo; echo "== Relative links resolve =="
tmp="$(mktemp)"
while IFS= read -r f; do
  dir="$(dirname "$f")"
  grep -oE '\]\([^)]+\)' "$f" | sed -E 's/^\]\(//; s/\)$//' | while IFS= read -r link; do
    case "$link" in http*|mailto:*|\#*) continue ;; esac
    p="${link%%#*}"; [ -z "$p" ] && continue
    [ -e "$dir/$p" ] || { echo "  [FAIL] $f -> $link"; echo x >> "$tmp"; }
  done
done < <(find . -name '*.md')
[ -s "$tmp" ] && fail=1 || ok "no broken relative links"
rm -f "$tmp"

echo; echo "== Script syntax =="
for s in scripts/*.sh; do bash -n "$s" && ok "$s" || bad "$s"; done

echo; echo "== Evidence (must come from MY lab) =="
missing=0
for e in T5-01-implementation-summary T5-02-ir-detection T5-03-ir-containment \
         T5-04-ir-eradication T5-05-ir-recovery; do
  if ls evidence/"$e".* >/dev/null 2>&1; then ok "evidence/$e.*"; else warn "evidence/$e.png not captured yet"; missing=$((missing+1)); fi
done
grep -q '____' reports/Capstone-Report.md && { warn "Capstone report still has ____ fields"; missing=$((missing+1)); } || ok "Capstone report filled"
grep -q '____' reports/Post-Incident-Report.md && { warn "Post-incident report still has ____ fields"; missing=$((missing+1)); } || ok "Post-incident report filled"
grep -q 'PASTE-VIDEO-LINK-HERE' video/video-script.md && { warn "video link placeholder not replaced"; missing=$((missing+1)); } || ok "video link replaced"

echo; echo "== Dependency check: do Tasks 2-4 exist and validate? =="
for t in Task-2 Task-3 Task-4; do
  if [ -x "../$t/scripts/validate-repo.sh" ]; then
    (cd ".." && bash "$t/scripts/validate-repo.sh" >/tmp/t5dep_$t.log 2>&1)
    if grep -q 'documentation checks passed' /tmp/t5dep_$t.log; then ok "$t validates"; else bad "$t has documentation problems - fix before finalizing the capstone"; fi
    rm -f /tmp/t5dep_$t.log
  else
    bad "../$t/scripts/validate-repo.sh not found - is $t present?"
  fi
done

echo
[ $fail -ne 0 ] && { echo "RESULT: documentation problems found."; exit 1; }
echo "RESULT: documentation checks passed. Items still pending from my lab: $missing."
