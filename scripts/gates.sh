#!/usr/bin/env bash
# The merge gates of docs/00-plan-option-B.md section 4, as one command.
#
#   scripts/gates.sh --scope UpperOntology
#   scripts/gates.sh                        # whole repo
#   scripts/gates.sh --scope UpperOntology --list   # also list every offending site
#
# Gate 5 (Antoine's review of manual modules) is human and only reported.
# Exit code is non-zero as long as any automatable gate is red.
#
# Most gates are RED today. That is their purpose: they are the targets T1-T5
# have to turn green, and the counts are the remaining workload.

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

SCOPES=()
LIST=0
while [ $# -gt 0 ]; do
  case "$1" in
    --scope) SCOPES+=("$2"); shift 2 ;;
    --scope=*) SCOPES+=("${1#--scope=}"); shift ;;
    --list) LIST=1; shift ;;
    -h|--help) sed -n '2,12p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

cd "$REPO_ROOT"
sysfeat_fix_encoding

SCOPE_ARGS=()
for s in "${SCOPES[@]}"; do SCOPE_ARGS+=("--scope=$s"); done
PY_SCOPE_ARGS=()
for s in "${SCOPES[@]}"; do PY_SCOPE_ARGS+=(--scope "$s"); done

scope_dirs() {
  if [ "${#SCOPES[@]}" -eq 0 ]; then echo "SysFEAT"; else
    for s in "${SCOPES[@]}"; do echo "SysFEAT/$s"; done
  fi
}

python_cmd() {
  if [ "$IS_WINDOWS" -eq 1 ] && command -v py >/dev/null 2>&1; then echo "py"; else echo "python3"; fi
}
PY="$(python_cmd)"

red=0
verdict() { # name, count, "unit"
  if [ "$2" -eq 0 ]; then
    printf '  PASS  %s\n' "$1"
  else
    printf '  FAIL  %s -- %s %s\n' "$1" "$2" "$3"
    red=$((red + 1))
  fi
}

echo "=== Merge gates${SCOPES:+ (scope: ${SCOPES[*]})} ==="
echo

# --- Gate 1: the scope type-checks -----------------------------------------
echo "Gate 1 - the scope type-checks"
g1_out="$(bash "$REPO_ROOT/scripts/check.sh" --each "${SCOPE_ARGS[@]}" 2>&1 || true)"
g1_fail=$(echo "$g1_out" | grep -oE 'failed: [0-9]+' | head -1 | grep -oE '[0-9]+' || echo 0)
echo "$g1_out" | grep -E '^-- passed:' | sed 's/^-- /        /'
verdict "type-check" "${g1_fail:-0}" "module(s) failing"
echo

# --- Gate 2: no trivial* outside SysFEAT/Model/ ----------------------------
# T1 moves these witnesses into SysFEAT/Model/Trivial.agda. Shims explicitly
# tagged [LEGACY] are tolerated, per the T1 prompt.
echo "Gate 2 - no trivial* outside SysFEAT/Model/"
trivial_sites=0
trivial_list=""
while IFS= read -r f; do
  case "$f" in SysFEAT/Model/*) continue ;; esac
  while IFS= read -r hit; do
    lineno="${hit%%:*}"
    raw="$(sed -n "${lineno}p" "$f")"
    # A [LEGACY]-tagged shim is allowed to keep the repo compiling.
    case "$raw" in *'[LEGACY]'*) continue ;; esac
    trivial_sites=$((trivial_sites + 1))
    trivial_list+="        $f:$lineno"$'\n'
  done < <(sysfeat_strip_file "$f" | grep -nE '\btrivial[A-Za-z]' || true)
done < <(find $(scope_dirs) -name '*.agda' | sed 's#^\./##' | sort)
verdict "trivial* quarantine" "$trivial_sites" "site(s) outside SysFEAT/Model/"
if [ "$LIST" -eq 1 ] && [ -n "$trivial_list" ]; then printf '%s' "$trivial_list" | head -40; fi
echo

# --- Gate 3: the negative suite behaves ------------------------------------
# Only PASS counts. PENDING means the collapse is still there (expected until
# the end of T2) and is reported separately, not as a pass.
echo "Gate 3 - negative collapse tests"
g3_out="$(bash "$REPO_ROOT/scripts/check.sh" --must-fail 2>&1 || true)"
g3_pass=$(echo "$g3_out" | grep -oE 'passed: [0-9]+' | head -1 | grep -oE '[0-9]+' || echo 0)
g3_pend=$(echo "$g3_out" | grep -oE 'pending: [0-9]+' | head -1 | grep -oE '[0-9]+' || echo 0)
g3_fail=$(echo "$g3_out" | grep -oE 'failed: [0-9]+' | head -1 | grep -oE '[0-9]+' || echo 0)
echo "        rejected as required: ${g3_pass:-0}   still type-checking: ${g3_pend:-0}"
verdict "negative suite" "$(( ${g3_fail:-0} + ${g3_pend:-0} ))" "test(s) not yet rejected"
echo

# --- Gate 4a: every postulate carries a tag --------------------------------
echo "Gate 4a - every postulate carries one [CHAR|REFLECT|RELSUB|LEGACY] tag"
untagged=0
untagged_list=""
while IFS= read -r f; do
  while IFS= read -r hit; do
    lineno="${hit%%:*}"
    # The tag is a comment, so it must be read from the RAW source: on the
    # postulate line itself or on the next non-blank line.
    ctx="$(sed -n "${lineno},$((lineno + 1))p" "$f")"
    case "$ctx" in *'[CHAR]'*|*'[REFLECT]'*|*'[RELSUB]'*|*'[LEGACY]'*) continue ;; esac
    untagged=$((untagged + 1))
    untagged_list+="        $f:$lineno"$'\n'
  done < <(sysfeat_strip_file "$f" | grep -nE '(^|[^A-Za-z])postulate([^A-Za-z]|$)' || true)
done < <(find $(scope_dirs) -name '*.agda' | sed 's#^\./##' | sort)
verdict "postulate tagging" "$untagged" "untagged postulate block(s)"
if [ "$LIST" -eq 1 ] && [ -n "$untagged_list" ]; then printf '%s' "$untagged_list" | head -40; fi
echo

# --- Gate 4b: [LEGACY] never grows -----------------------------------------
echo "Gate 4b - the [LEGACY] count never grows"
LEGACY_BASELINE_FILE="$REPO_ROOT/reports/legacy-baseline.txt"
legacy_now=$(grep -rhoE '\[LEGACY\]' $(scope_dirs) --include='*.agda' 2>/dev/null | wc -l | tr -d ' ' || true)
legacy_base=0
if [ -f "$LEGACY_BASELINE_FILE" ]; then
  legacy_base=$(grep -oE '^[0-9]+' "$LEGACY_BASELINE_FILE" | head -1 || echo 0)
fi
echo "        baseline: ${legacy_base:-0}   now: ${legacy_now:-0}"
growth=$(( ${legacy_now:-0} - ${legacy_base:-0} ))
[ "$growth" -lt 0 ] && growth=0
verdict "[LEGACY] budget" "$growth" "tag(s) above the baseline"
echo

# --- Invariant 8: --safe where it is achievable ----------------------------
echo "Invariant 8 - --safe on every module whose closure has no postulate"
g8_out="$("$PY" "$REPO_ROOT/scripts/safe-audit.py" "${PY_SCOPE_ARGS[@]}" --quiet 2>&1 || true)"
echo "$g8_out" | grep -E 'already|blocked|VIOLATIONS' | sed 's/^ */        /'
g8_viol=$(echo "$g8_out" | grep -oE 'VIOLATIONS \(fixable now\): +[0-9]+' | grep -oE '[0-9]+$' || echo 0)
verdict "--safe coverage" "${g8_viol:-0}" "module(s) that could be --safe today"
echo

# --- Gate 5: human ----------------------------------------------------------
echo "Gate 5 - Antoine's review of the manual modules: MANUAL, not checked here"
echo

echo "=== $red automatable gate(s) red ==="
[ "$red" -eq 0 ]
