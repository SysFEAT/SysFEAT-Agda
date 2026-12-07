# CLAUDE.md — SysFEAT-Agda (Option B migration)

## Sandbox rules (Option B migration)
- Everything stays LOCAL in the sandbox clone `E:\Github\Claude-SysFEAT`. No push, no PR, no change to `main`
  (local or remote). Pushing is disabled on purpose; never try to re-enable it.
- Integration branch: `optionB` (local). Each track works in its own worktree under `.worktrees/<track>`
  on a local branch `optionB-<track>` created FROM `optionB`.
- Before starting, check that `git merge-base --is-ancestor optionB HEAD` succeeds.
- Merging into `optionB` is done by Antoine only (`git merge --no-ff`). After a merge, rebase your branch on
  `optionB` when asked.
- Never modify `.git/`, `.git/info/exclude`, remotes or git config.

## Toolchain
- Agda 2.8.0; library `cubical` pinned to master commit `af1f88a` (v0.9 fails: explicit-level `Lift`).
- `sysfeat.agda-lib`: `name: sysfeat / include: . / depend: <cubical lib name>`.
- Windows workspace: `E:\Github\Claude-SysFEAT`; run `.sh` scripts from Git Bash.
- Type-check: `scripts/check.sh <domain-aggregator.agda>`; always re-check the whole domain you touch.
- Some files start with a UTF-8 BOM; if the lexer rejects it, strip it (`sed -i '1s/^\xEF\xBB\xBF//'`).

## Layering (import order, never import upward)
Substrate → Entity/ClassOfEntity core → `SysFEAT/Patterns/Keyword` → rest of Reflexive KG
→ Packaging / Compositionality → generated UO domains → SOF.

## Hand-edited vs generated
- HAND-EDITED (golden references for the generator): Predication Substrate, Reflexive Knowledge Graph,
  Compositionality (+ Packaging if the ADR says so). Changes are drafted by Claude, owned and reviewed by Antoine.
- GENERATED: all other UpperOntology domains and all SOF. Never hand-patch them except in a throwaway
  pilot branch whose diff is fed back into generator templates.

## Option B invariants
1. Identity (`= X`) is allowed only inside the reflexive tower (Element, ClassOfElement, Entity,
   ClassOfEntity, MetaClass, First/Second/Third Order Class). Every concept with a characteristic is
   `Σ (Apex u) Char` built with `refine`.
2. Subtyping witnesses are FAITHFUL coercions (projection to the Apex, composed coercions, mixin fields).
   `polySubTypeOf-identity` between distinct concepts is forbidden.
3. Relations between refined concepts use the root-based builders of the Keyword kernel; sub-relations
   use real extension maps.
4. Reflexive powertypes: only `reflexiveEdge` (upward, `PT u ⊏ K (lsuc u)`). No downward `⊏ₘₑ`.
5. `trivial*` witnesses live only in `SysFEAT/Model/` and are never imported by ontology modules.
6. Every postulate carries exactly one tag comment: `[CHAR]` characteristic, `[REFLECT]` reflection
   obligation, `[RELSUB]` non-derivable relation subtyping, `[LEGACY]` to be removed. Never add `[LEGACY]`.
7. Any logical strengthening/weakening vs the previous statement must be written in the commit message and in the end-of-session report.
8. Keep `--safe` on every module that has no postulate.

## Negative tests
`SysFEAT/Test/MustFail/*.agda` must FAIL to type-check (collapse regressions). `scripts/check.sh` verifies it.

## End-of-session report (always)
- Files changed; what is now machine-checked vs postulated (by tag) vs roadmap.
- Counts from `scripts/inventory.sh` before/after.
- Open questions for Antoine (numbered), and any deviation from the ADR.
