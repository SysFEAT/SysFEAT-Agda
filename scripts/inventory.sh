#!/usr/bin/env bash
# Count the constructs the Option B migration is meant to eliminate.
#
#   scripts/inventory.sh                      # all domains, summary + CSV to stdout
#   scripts/inventory.sh --scope UpperOntology
#   scripts/inventory.sh --csv reports/inventory-baseline.csv
#
# Counts are taken on comment-stripped sources: the generated modules carry
# large {- -} banners whose prose would otherwise pollute every metric.

source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

SCOPES=()
CSV_OUT=""
while [ $# -gt 0 ]; do
  case "$1" in
    --scope) SCOPES+=("$2"); shift 2 ;;
    --scope=*) SCOPES+=("${1#--scope=}"); shift ;;
    --csv) CSV_OUT="$2"; shift 2 ;;
    --csv=*) CSV_OUT="${1#--csv=}"; shift ;;
    -h|--help) sed -n '2,10p' "${BASH_SOURCE[0]}"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

cd "$REPO_ROOT"

if [ "${#SCOPES[@]}" -eq 0 ]; then
  # Every immediate subdirectory of SysFEAT/ that holds .agda files.
  while IFS= read -r d; do SCOPES+=("$d"); done < <(
    find SysFEAT -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | sort
  )
fi

# Concatenate the comment-stripped sources of one scope.
# The stripper itself lives in common.sh, shared with scripts/gates.sh.
stripped_scope() {
  local scope="$1" f
  while IFS= read -r f; do
    sysfeat_strip_file "$f"
  done < <(find "SysFEAT/$scope" -name '*.agda' | sort)
}

# Count occurrences of an extended regex in a stream.
# grep exits 1 when there is no match, which pipefail would turn into a fatal
# error; a zero count is a legitimate result here.
count_re() { grep -oE "$1" 2>/dev/null | wc -l | tr -d ' ' || true; }

HEADER="directory,files,postulate_blocks,tag_CHAR,tag_REFLECT,tag_RELSUB,tag_LEGACY,untagged_postulates,polySubTypeOf_identity,other_identity_witnesses,trivial_star,instanceOf_pe,metaSubType_me,aggregate_ae,polySubTypeOf_star_e,make_star"

rows=()
for scope in "${SCOPES[@]}"; do
  [ -d "SysFEAT/$scope" ] || continue

  files=$(find "SysFEAT/$scope" -name '*.agda' | wc -l | tr -d ' ')
  [ "$files" -eq 0 ] && continue

  # One pass over the stripped text per metric keeps the script readable;
  # the corpus is small enough (< 1k files) that this stays fast.
  src="$(stripped_scope "$scope")"

  postulates=$(printf '%s' "$src" | count_re '(^|[^A-Za-z])postulate([^A-Za-z]|$)')
  # Tags live in comments, so they must be read from the RAW sources.
  raw_tags() { grep -rhoE "\[$1\]" "SysFEAT/$scope" --include='*.agda' 2>/dev/null | wc -l | tr -d ' ' || true; }
  t_char=$(raw_tags CHAR)
  t_refl=$(raw_tags REFLECT)
  t_rsub=$(raw_tags RELSUB)
  t_leg=$(raw_tags LEGACY)
  tagged=$((t_char + t_refl + t_rsub + t_leg))
  untagged=$((postulates - tagged))
  [ "$untagged" -lt 0 ] && untagged=0

  poly_id=$(printf '%s' "$src" | count_re 'polySubTypeOf-identity')
  # All *-identity subtyping witnesses; "other" is everything that is not the
  # bare polySubTypeOf-identity of invariant 2 (subTypeOfEntity-identity, ...).
  all_id=$(printf '%s' "$src" | count_re '[A-Za-z]+[Ss]ubTypeOf[A-Za-z]*-identity')
  other_id=$((all_id - poly_id))
  [ "$other_id" -lt 0 ] && other_id=0
  trivial=$(printf '%s' "$src" | count_re '\btrivial[A-Za-z]*')
  pe=$(printf '%s' "$src" | count_re '∷ₚₑ')
  me=$(printf '%s' "$src" | count_re '⊏ₘₑ')
  ae=$(printf '%s' "$src" | count_re '⊏ₐₑ')
  star_e=$(printf '%s' "$src" | count_re '⊏⋆ₑ')
  makes=$(printf '%s' "$src" | count_re '\bmake_[A-Za-z0-9_]*')

  rows+=("$scope,$files,$postulates,$t_char,$t_refl,$t_rsub,$t_leg,$untagged,$poly_id,$other_id,$trivial,$pe,$me,$ae,$star_e,$makes")
done

emit_csv() { printf '%s\n' "$HEADER"; printf '%s\n' "${rows[@]}"; }

if [ -n "$CSV_OUT" ]; then
  mkdir -p "$(dirname "$CSV_OUT")"
  emit_csv > "$CSV_OUT"
  echo "CSV written to $CSV_OUT"
  echo
fi

# Human-readable summary. Column labels stay ASCII: printf pads by bytes, so
# the Unicode operator names would break the alignment.
printf '%-16s %6s %7s %9s %8s %8s %8s %6s %6s %6s %6s %7s\n' \
  DIR FILES POSTUL UNTAGGED POLY-ID OTHER-ID TRIVIAL 'in-pe' 'sub-me' 'agg-ae' 'sub*e' 'make_*'
for r in "${rows[@]}"; do
  IFS=, read -r d f p tc tr trs tl ut pid oid tv pe me ae se mk <<< "$r"
  printf '%-16s %6s %7s %9s %8s %8s %8s %6s %6s %6s %6s %7s\n' \
    "$d" "$f" "$p" "$ut" "$pid" "$oid" "$tv" "$pe" "$me" "$ae" "$se" "$mk"
done
echo "  (in-pe = ∷ₚₑ   sub-me = ⊏ₘₑ   agg-ae = ⊏ₐₑ   sub*e = ⊏⋆ₑ)"

if [ -z "$CSV_OUT" ]; then
  echo
  echo "--- CSV ---"
  emit_csv
fi
