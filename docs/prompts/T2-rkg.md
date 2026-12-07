# Prompt T2 — Reflexive Knowledge Graph en option B (Claude Code, worktree `t2-rkg`) — modules MANUELS

Lis `CLAUDE.md`, l'ADR et `docs/keyword-kernel-API.md`. Rebase sur T1 dès sa fusion.

## Périmètre (agrégateur `sysfeat-domain-e278fa2568f06541`)
Meta-Class `e27801e8…`, Third/Second/First Order Class `05e6065d…`/`a599a7e4…`/`c463c610…`,
Mixed-Order Entity `6ef572f8…`, Power Class `edc1f6b8…`, Class of Ordered Entity `7d35645c…`,
First Order Entity `5425a2df…`, Ordered Meta-Class `d9cce4e9…`, Ordered Entity `0dd6b365…`,
Mixed-Order MetaClass `d9cce31f…`, Class Partition `8d1ceeab…`, Family of Class `8d1cec8d…`,
Meta-Class Partition `8d1cf239…`, Lexical Scope `a39aaa7f…`, Entity `e8b2f7c7…`,
Class of Entity `20702bc5…`, Class of Mixed-Order Entity `308c3b38…`, Meta Family of Class `06710aeb…`.

## Méthode
Plan mode d'abord ; un module par commit, dans l'ordre d'import ; après chaque module, `check.sh` sur
l'agrégateur. Proposer les diffs par lots de 3–5 modules pour ma revue.

## Tâches
1. Tour réflexive : conserver les identités (ADR-1) et les documenter comme « mots-clés structurels ».
2. Remplacer `∷ₚₑ` / `powerInstanceOfEntity` par `PowerType` / `isPowerType` ; supprimer les `⊏ₘₑ`
   descendants au profit de `reflexiveEdge` ; reclasser `MetaFamilyOfClass ⊏ₘₑ MixedOrderMetaClass`
   et `MetaClassPartition ⊏ₘₑ MetaFamilyOfClass` selon ADR-4.
3. Ordered / Mixed-Order selon ADR-1 ; `⊏ₐₑ` selon ADR-2 ; suppression des `⊏⋆ₑ` inter-niveaux triviaux
   au profit de sous-typages ponctuels.
4. Relations : `Entity` conserve `Relation`, `HomRelation`, le kit méréologique ; les builders typés sur
   concepts raffinés passent par les versions `…On` du noyau. Lexical Scope : nesting sur racine.
5. Family of Class / Class Partition : aligner sur `PowerType` (une famille = prédicat sur `PT K u`) ;
   noter les points de convergence avec `SysFEAT.Patterns.ConceptFamily` sans l'intégrer (piste T7).
6. Activer les tests `MustFail` marqués `pending` qui relèvent du RKG.

## Acceptation
Agrégateur RKG `--safe` là où il n'y a pas de postulat ; inventaire : `∷ₚₑ` = 0, `⊏ₘₑ` descendant = 0,
`[LEGACY]` en baisse ; rapport listant pour chaque module : théorèmes / postulats (étiquette) / roadmap.
Ces modules deviennent les gabarits de référence du générateur : signaler toute construction qui serait
difficile à générer.
