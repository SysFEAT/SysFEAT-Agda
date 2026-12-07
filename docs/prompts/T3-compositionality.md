# Prompt T3 — Compositionality (et Packaging si manuel) en option B (Claude Code, worktree `t3-comp`)

Démarre après fusion de T2 (dépend des mots-clés Mixed-Order et des builders `…On`).

## Périmètre
Agrégateur `sysfeat-domain-36166b8c6157b6b4` : Aggregate Block `23d5c5ce…`, Aggregate Entity Block
`23d56d98…`, Unbounded Aggregate `8cfa942f…`, Bounded Aggregate `8cfa941b…`, Ordering Connection
`23d5eaba…`, Elementary Block `23d5c5fc…`. Si ADR-7 le dit manuel : Packaging `sysfeat-domain-f0fd779f…`
(Block Lexical Scope, Container, Container Package, Block Collection, Building Block).

## Tâches
1. Building Block, Block Collection, Aggregate Block, Aggregate Member… comme mots-clés mixed-order
   (familles) selon ADR-1 ; sous-typages ponctuels fidèles à la place des 66 `trivialPolySubTypeOfEntity`.
2. Motif « Aggregate Member » (membership par `HomUpwardNesting` + aggregation) typé sur supports raffinés :
   c'est le motif le plus répété du SOF (78 `make_upwardNestingRelation`) ; en produire une forme
   canonique paramétrée, pensée pour le générateur (un seul appel par membre).
3. Aspects `BoundedAggregate` utilisés par BoundedIndividual / ClassOfBoundedIndividual : vérifier que le
   mixin ADR-2 couvre le cas inter-niveaux (`lzero` et `lsuc lzero`).
4. Optionnel si simple : énoncer `AggregateMember-isPartition` (cf. `claude_family-partition-design.md` §5)
   comme obligation `[RELSUB]` ou théorème.

## Acceptation
Comme T2 ; plus un exemple complet « Agent Part » (membre agrégé d'un IndividualAgent) dans
`SysFEAT/Patterns/Keyword-SOF-Sample.agda` utilisant la forme canonique.
