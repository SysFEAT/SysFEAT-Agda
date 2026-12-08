#!/usr/bin/env bash
# Shared helpers for the SysFEAT verification harness.
# Sourced by check.sh / setup.sh / inventory.sh. Not meant to be run directly.

set -euo pipefail

# --- repo root -------------------------------------------------------------
# Every script is invoked from anywhere; all paths below are repo-relative.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# --- platform --------------------------------------------------------------
IS_WINDOWS=0
case "$(uname -s 2>/dev/null || echo unknown)" in
  MINGW*|MSYS*|CYGWIN*) IS_WINDOWS=1 ;;
esac

# Agda writes UTF-8; the default Windows console code page cannot encode the
# operators used throughout SysFEAT, which turns any real error into
# "commitBuffer: invalid argument". Switching to 65001 makes errors readable.
sysfeat_fix_encoding() {
  if [ "$IS_WINDOWS" -eq 1 ] && command -v chcp.com >/dev/null 2>&1; then
    chcp.com 65001 >/dev/null 2>&1 || true
  fi
  export LC_ALL="${LC_ALL:-C.UTF-8}"
}

# --- agda location ---------------------------------------------------------
# Agda is not necessarily on PATH (it is not on the reference Windows box).
# Order: $AGDA, then PATH, then the known cabal install location.
sysfeat_find_agda() {
  if [ -n "${AGDA:-}" ] && [ -x "${AGDA}" ]; then
    echo "${AGDA}"; return 0
  fi
  if command -v agda >/dev/null 2>&1; then
    command -v agda; return 0
  fi
  local candidates=(
    "/c/cabal/bin/agda.exe"
    "C:/cabal/bin/agda.exe"
    "$HOME/.cabal/bin/agda"
    "$HOME/.local/bin/agda"
  )
  local c
  for c in "${candidates[@]}"; do
    if [ -x "$c" ]; then echo "$c"; return 0; fi
  done
  return 1
}

# --- agda library file -----------------------------------------------------
# Agda resolves `depend:` through the user's libraries file. Locating it
# explicitly keeps the harness working when AGDA_DIR is unset.
sysfeat_library_file() {
  if [ -n "${AGDA_LIBRARY_FILE:-}" ] && [ -f "${AGDA_LIBRARY_FILE}" ]; then
    echo "${AGDA_LIBRARY_FILE}"; return 0
  fi
  local candidates=(
    "${AGDA_DIR:-}/libraries"
    "${APPDATA:-}/agda/libraries"
    "$HOME/AppData/Roaming/agda/libraries"
    "$HOME/.agda/libraries"
    "${XDG_CONFIG_HOME:-$HOME/.config}/agda/libraries"
  )
  local c
  for c in "${candidates[@]}"; do
    if [ -n "$c" ] && [ -f "$c" ]; then echo "$c"; return 0; fi
  done
  return 1
}

# Echo the agda invocation prefix (binary + library file flag if found).
sysfeat_agda_cmd() {
  local agda libfile
  agda="$(sysfeat_find_agda)" || {
    echo "ERROR: agda not found. Set AGDA=/path/to/agda.exe" >&2
    return 1
  }
  printf '%s' "$agda"
  if libfile="$(sysfeat_library_file)"; then
    printf ' --library-file=%s' "$libfile"
  fi
}

# --- BOM -------------------------------------------------------------------
# Several generated modules start with a UTF-8 BOM. Agda 2.8.0 accepts it, but
# the check is cheap and the failure mode is otherwise cryptic.
sysfeat_has_bom() {
  [ "$(head -c 3 "$1" | od -An -tx1 | tr -d ' \n')" = "efbbbf" ]
}

# --- comment stripping -----------------------------------------------------
# Removes nested {- -} blocks and -- line comments, emitting ONE OUTPUT LINE
# PER INPUT LINE so that line numbers survive and `grep -n` stays accurate.
# Byte-wise, which is safe because '{' and '-' never occur inside a UTF-8
# continuation byte.
SYSFEAT_STRIP_AWK='
BEGIN { depth = 0 }
{
  line = $0; out = ""; i = 1; n = length(line)
  while (i <= n) {
    two = substr(line, i, 2)
    if (depth > 0) {
      if (two == "{-") { depth++; i += 2; continue }
      if (two == "-}") { depth--; i += 2; continue }
      i++; continue
    }
    if (two == "{-") { depth++; i += 2; continue }
    if (two == "--") { break }
    out = out substr(line, i, 1); i++
  }
  print out
}'

sysfeat_strip_file() { awk "$SYSFEAT_STRIP_AWK" "$1"; }

# --- exclusions ------------------------------------------------------------
# scripts/exclusions.txt lists what the type-check harness skips, with a
# reason per entry. Parallel arrays keep pattern and reason together.
SYSFEAT_EXCL_PATTERNS=()
SYSFEAT_EXCL_REASONS=()

sysfeat_load_exclusions() {
  local file="${1:-$REPO_ROOT/scripts/exclusions.txt}"
  SYSFEAT_EXCL_PATTERNS=()
  SYSFEAT_EXCL_REASONS=()
  [ -f "$file" ] || return 0
  local line pattern reason
  while IFS= read -r line || [ -n "$line" ]; do
    line="${line%$'\r'}"
    # Skip blank lines and full-line comments.
    case "$line" in ''|'#'*) continue ;; esac
    pattern="${line%%#*}"
    reason="${line#*#}"
    # Trim surrounding whitespace.
    pattern="$(printf '%s' "$pattern" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
    reason="$(printf '%s' "$reason" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
    [ -n "$pattern" ] || continue
    SYSFEAT_EXCL_PATTERNS+=("$pattern")
    SYSFEAT_EXCL_REASONS+=("$reason")
  done < "$file"
}

# sysfeat_excluded_reason <repo-relative path>
# Echoes the reason and returns 0 when the path is excluded, else returns 1.
sysfeat_excluded_reason() {
  local path="$1" i
  for i in "${!SYSFEAT_EXCL_PATTERNS[@]}"; do
    # shellcheck disable=SC2053  -- glob matching is intended here
    if [[ "$path" == ${SYSFEAT_EXCL_PATTERNS[$i]} ]]; then
      printf '%s' "${SYSFEAT_EXCL_REASONS[$i]}"
      return 0
    fi
  done
  return 1
}

# --- perimeter -------------------------------------------------------------
# The one definition of what we measure and type-check, shared with the Python
# entry points. See scripts/scope.txt.
sysfeat_default_scopes() {
  local f="$REPO_ROOT/scripts/scope.txt"
  if [ -f "$f" ]; then
    sed -e 's/#.*$//' -e 's/[[:space:]]//g' "$f" | grep -v '^$'
  else
    printf '%s
' UpperOntology SOF
  fi
}

# --- domain discovery ------------------------------------------------------
# Aggregators are the per-domain entry points; checking them pulls in the
# whole domain closure.
# Usage: sysfeat_aggregators [scope ...]   (default: scripts/scope.txt)
sysfeat_aggregators() {
  local scopes=("$@")
  if [ "${#scopes[@]}" -eq 0 ]; then
    mapfile -t scopes < <(sysfeat_default_scopes)
  fi
  local s
  for s in "${scopes[@]}"; do
    find "$REPO_ROOT/SysFEAT/$s" -maxdepth 1 -name 'sysfeat-domain-*.agda' 2>/dev/null | sort
  done
}
