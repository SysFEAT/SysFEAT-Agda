#!/usr/bin/env bash
# Type-check SysFEAT modules.
#
#   scripts/check.sh <file.agda>            check one file
#   scripts/check.sh --all                  check every domain aggregator, then MustFail
#   scripts/check.sh --all --scope=UpperOntology
#
# With no --scope, the perimeter comes from scripts/scope.txt.
#   scripts/check.sh --each --scope=UpperOntology   check every module individually
#   scripts/check.sh --must-fail            run only the negative suite
#
# --all answers "does the domain build?"; --each answers "how much of it builds?",
# which is what the migration baseline needs while aggregators are still broken.
#
# Exit code is non-zero if any positive check fails OR if any non-pending
# MustFail file type-checks successfully.

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

MUSTFAIL_DIR="$REPO_ROOT/SysFEAT/Test/MustFail"
SCOPES=()
MODE=""
TARGET=""
USE_EXCLUSIONS=1
SHOW_SKIPPED=0

for arg in "$@"; do
  case "$arg" in
    --all)        MODE="all" ;;
    --each)       MODE="each" ;;
    --must-fail)  MODE="mustfail" ;;
    --scope=*)    SCOPES+=("${arg#--scope=}") ;;
    --no-exclusions) USE_EXCLUSIONS=0 ;;
    --show-skipped)  SHOW_SKIPPED=1 ;;
    -h|--help)    sed -n '2,12p' "${BASH_SOURCE[0]}"; exit 0 ;;
    -*)           echo "unknown option: $arg" >&2; exit 2 ;;
    *)            MODE="${MODE:-one}"; TARGET="$arg" ;;
  esac
done

if [ -z "$MODE" ]; then
  sed -n '2,12p' "${BASH_SOURCE[0]}"; exit 2
fi

sysfeat_fix_encoding
AGDA_CMD="$(sysfeat_agda_cmd)"
cd "$REPO_ROOT"

pass=0; fail=0; pending=0; skipped=0
failed_files=()
skipped_reasons=()

if [ "$USE_EXCLUSIONS" -eq 1 ]; then
  sysfeat_load_exclusions
fi

# Returns 0 when the file must be skipped, recording why.
skip_file() {
  local path="$1" reason
  [ "$USE_EXCLUSIONS" -eq 1 ] || return 1
  if reason="$(sysfeat_excluded_reason "$path")"; then
    skipped=$((skipped + 1))
    skipped_reasons+=("$path -- $reason")
    if [ "$SHOW_SKIPPED" -eq 1 ]; then
      echo "  SKIP  $path"
      echo "        $reason"
    fi
    return 0
  fi
  return 1
}

# Type-check one file. Returns 0 on success, 1 on Agda error.
# Output is kept unless the caller asks for it, to keep --all readable.
# `_ac_out` must not collide with the caller's variable name: printf -v would
# otherwise write into this function's local copy and the caller would see "".
agda_check() {
  local file="$1" logvar="${2:-}"
  local _ac_out _ac_rc=0
  _ac_out="$($AGDA_CMD "$file" 2>&1)" || _ac_rc=$?
  [ -n "$logvar" ] && printf -v "$logvar" '%s' "$_ac_out"
  return $_ac_rc
}

rel() { printf '%s' "${1#$REPO_ROOT/}"; }

check_positive() {
  local file="$1" out=""
  if agda_check "$file" out; then
    echo "  PASS  $(rel "$file")"
    pass=$((pass + 1))
  else
    echo "  FAIL  $(rel "$file")"
    # Show only the error lines, not Agda's "Checking ..." progress.
    echo "$out" | grep -vE '^[[:space:]]*Checking ' | sed 's/^/        /'
    fail=$((fail + 1))
    failed_files+=("$(rel "$file")")
  fi
}

# A MustFail file is expected NOT to type-check. Until the T2 migration lands,
# some of them still succeed: those carry a `-- PENDING` marker and are
# reported without failing the run.
check_negative() {
  local file="$1" out=""
  local is_pending=0
  grep -qE '^[[:space:]]*--[[:space:]]*PENDING' "$file" && is_pending=1

  if agda_check "$file" out; then
    if [ "$is_pending" -eq 1 ]; then
      echo "  PENDING  $(rel "$file")  (still type-checks; expected until end of T2)"
      pending=$((pending + 1))
    else
      echo "  FAIL     $(rel "$file")  (type-checked, but MUST fail)"
      fail=$((fail + 1))
      failed_files+=("$(rel "$file") [must-fail regression]")
    fi
  else
    # A negative test only proves something if it fails IN ITSELF. While the
    # ontology has upstream breakage, the error may come from an imported
    # module, in which case the test tells us nothing.
    local base; base="$(basename "$file")"
    if echo "$out" | grep -m1 'error:' | grep -q "$base"; then
      if [ "$is_pending" -eq 1 ]; then
        echo "  PASS     $(rel "$file")  (now fails as required - drop the PENDING marker)"
      else
        echo "  PASS     $(rel "$file")  (fails as required)"
      fi
      pass=$((pass + 1))
    else
      local where; where="$(echo "$out" | grep -m1 'error:' | sed 's/:.*//' || true)"
      echo "  INCONCLUSIVE  $(rel "$file")  (error is upstream, in $(basename "${where:-?}"))"
      pending=$((pending + 1))
    fi
  fi
}

run_mustfail() {
  echo "== Negative suite (SysFEAT/Test/MustFail) =="
  if [ ! -d "$MUSTFAIL_DIR" ]; then
    echo "  (no MustFail directory)"
    return
  fi
  local found=0 f
  while IFS= read -r f; do
    found=1
    check_negative "$f"
  done < <(find "$MUSTFAIL_DIR" -name '*.agda' | sort)
  # `[ x ] && echo` as the last command would make this function return 1 and,
  # under `set -e`, abort the whole run before the summary is printed.
  if [ "$found" -eq 0 ]; then echo "  (no MustFail files)"; fi
}

case "$MODE" in
  one)
    [ -f "$TARGET" ] || { echo "no such file: $TARGET" >&2; exit 2; }
    if sysfeat_has_bom "$TARGET"; then echo "  note: $(rel "$TARGET") starts with a UTF-8 BOM"; fi
    check_positive "$TARGET"
    ;;
  mustfail)
    run_mustfail
    ;;
  each)
    scopes_to_scan=("${SCOPES[@]}")
    if [ "${#scopes_to_scan[@]}" -eq 0 ]; then
      mapfile -t scopes_to_scan < <(sysfeat_default_scopes)
    fi
    echo "== Every module (scope: ${scopes_to_scan[*]}) =="
    for s in "${scopes_to_scan[@]}"; do
      while IFS= read -r f; do
        [ -n "$f" ] || continue
        if skip_file "$(rel "$f")"; then continue; fi
        out=""
        if agda_check "$f" out; then
          pass=$((pass + 1))
        else
          fail=$((fail + 1))
          # One line per broken module: the first real error is enough to
          # group modules by root cause.
          first=$(echo "$out" | grep -vE '^[[:space:]]*Checking ' | grep -m1 'error:' || true)
          echo "  FAIL  $(rel "$f")"
          echo "        ${first:-<no error line>}"
          failed_files+=("$(rel "$f")")
        fi
      done < <(find "$REPO_ROOT/SysFEAT/$s" -name '*.agda' | sort)
    done
    ;;
  all)
    echo "== Domain aggregators${SCOPES:+ (scope: ${SCOPES[*]})} =="
    agg_count=0
    while IFS= read -r f; do
      [ -n "$f" ] || continue
      if skip_file "$(rel "$f")"; then continue; fi
      agg_count=$((agg_count + 1))
      check_positive "$f"
    done < <(sysfeat_aggregators "${SCOPES[@]}")
    if [ "$agg_count" -eq 0 ]; then echo "  (no aggregators found)"; fi
    echo
    run_mustfail
    ;;
esac

echo
echo "-- passed: $pass   failed: $fail   pending: $pending   skipped: $skipped"
if [ "${#failed_files[@]}" -gt 0 ]; then
  echo "-- failures:"
  printf '     %s\n' "${failed_files[@]}"
fi
# Always name what was skipped and why: an exclusion list that hides its own
# effect is how a "green" harness stops meaning anything.
if [ "$skipped" -gt 0 ] && [ "$SHOW_SKIPPED" -eq 0 ]; then
  echo "-- skipped (scripts/exclusions.txt):"
  printf '     %s\n' "${skipped_reasons[@]}"
fi
[ "$fail" -eq 0 ]
