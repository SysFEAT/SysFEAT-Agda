#!/usr/bin/env bash
# Document and VERIFY the toolchain the SysFEAT harness expects.
# Read-only: it installs nothing and never vendors cubical.
#
#   scripts/setup.sh          # report; exit 1 if a hard requirement is missing
#   scripts/setup.sh --quiet  # only report problems
#
# Reference toolchain (CLAUDE.md):
#   - Agda 2.8.0
#   - library `cubical` pinned to master commit af1f88a  (v0.9 fails: explicit-level Lift)
#   - agda-stdlib, required by two UpperOntology modules
#
# cubical and agda-stdlib must be installed out-of-tree and registered in the
# Agda libraries file:
#   git clone https://github.com/agda/cubical.git && git -C cubical checkout af1f88a
#   echo "<abs path>/cubical.agda-lib" >> "$AGDA_DIR/libraries"

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

EXPECTED_AGDA="2.8.0"
EXPECTED_CUBICAL_COMMIT="af1f88a"

QUIET=0
[ "${1:-}" = "--quiet" ] && QUIET=1

problems=0
warnings=0

say()  { [ "$QUIET" -eq 1 ] || echo "$@"; }
ok()   { say "  ok    $*"; }
warn() { echo "  WARN  $*"; warnings=$((warnings + 1)); }
bad()  { echo "  FAIL  $*"; problems=$((problems + 1)); }

sysfeat_fix_encoding

say "== Agda =="
if agda_bin="$(sysfeat_find_agda)"; then
  ok "binary: $agda_bin"
  version="$("$agda_bin" --version 2>&1 | head -1 | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -1 || true)"
  if [ "$version" = "$EXPECTED_AGDA" ]; then
    ok "version: $version"
  else
    warn "version: ${version:-unknown} (CLAUDE.md pins $EXPECTED_AGDA)"
  fi
else
  bad "agda not found on PATH, in \$AGDA, or at C:/cabal/bin/agda.exe"
fi

say
say "== Agda libraries file =="
if libfile="$(sysfeat_library_file)"; then
  ok "libraries: $libfile"
  for lib in cubical standard-library; do
    if grep -qi "$lib" "$libfile"; then
      ok "$lib registered"
    else
      bad "$lib is NOT registered in $libfile"
    fi
  done
else
  bad "no Agda libraries file found (set AGDA_DIR or AGDA_LIBRARY_FILE)"
fi

say
say "== cubical pin =="
# Resolve the cubical checkout from its .agda-lib path in the libraries file.
cubical_lib=""
if [ -n "${libfile:-}" ]; then
  cubical_lib="$(grep -i 'cubical.agda-lib' "$libfile" | head -1 | tr -d '\r' || true)"
fi
if [ -n "$cubical_lib" ]; then
  # Windows paths in the libraries file need converting for the shell.
  cubical_dir="$(dirname "$cubical_lib")"
  case "$cubical_dir" in
    [A-Za-z]:*) cubical_dir="/$(echo "${cubical_dir:0:1}" | tr 'A-Z' 'a-z')${cubical_dir:2}" ;;
  esac
  cubical_dir="${cubical_dir//\\//}"
  if [ -d "$cubical_dir/.git" ]; then
    actual="$(git -C "$cubical_dir" rev-parse --short HEAD 2>/dev/null || echo '?')"
    libname="$(grep -i '^name:' "$cubical_dir/cubical.agda-lib" 2>/dev/null | awk '{print $2}' || true)"
    ok "checkout: $cubical_dir  (lib name: ${libname:-?})"
    if [ "$actual" = "$EXPECTED_CUBICAL_COMMIT" ]; then
      ok "commit: $actual (matches the pin)"
    elif git -C "$cubical_dir" cat-file -t "$EXPECTED_CUBICAL_COMMIT" >/dev/null 2>&1; then
      warn "commit: $actual, but CLAUDE.md pins $EXPECTED_CUBICAL_COMMIT"
      warn "  fix:  git -C '$cubical_dir' checkout $EXPECTED_CUBICAL_COMMIT"
    else
      warn "commit: $actual; the pinned $EXPECTED_CUBICAL_COMMIT is UNKNOWN in this clone"
      warn "  the pin recorded in CLAUDE.md does not exist upstream - see open question"
    fi
  else
    warn "cubical is registered but $cubical_dir is not a git checkout; cannot verify the pin"
  fi
else
  say "  (skipped: cubical not listed in the libraries file)"
fi

say
say "== project library =="
if [ -f "$REPO_ROOT/sysfeat.agda-lib" ]; then
  ok "sysfeat.agda-lib present"
else
  bad "sysfeat.agda-lib missing at the repo root"
fi

say
say "== python (import-cycles.py) =="
# python3 on Linux; on Windows the `py` launcher, because the bare `python3`
# name is a Microsoft Store alias stub that is not a real interpreter.
if [ "$IS_WINDOWS" -eq 1 ] && command -v py >/dev/null 2>&1; then
  ok "py -> $(py --version 2>&1)"
elif command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1; then
  ok "python3 -> $(python3 --version 2>&1)"
else
  warn "no usable python found; scripts/import-cycles.py will not run"
fi

say
echo "-- problems: $problems   warnings: $warnings"
[ "$problems" -eq 0 ]
