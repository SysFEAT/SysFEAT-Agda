# Prompt P0.c — Noyau Keyword (Claude Code, worktree `p0c-kernel`) — après validation de l'ADR

Lis `CLAUDE.md` et `docs/ADR-001-option-B.md`. Point de départ : `SysFEAT/Patterns/Keyword.agda` et
`SysFEAT/Patterns/Keyword-SOF-Sample.agda` (déjà vérifiés `--safe`).

## Objectif
Livrer l'API du noyau que T1–T5 consommeront ; à la fin, l'API est GELÉE (toute modification ultérieure
passe par un amendement d'ADR).

## Prérequis (ajouté après l'ADR — à traiter AVANT les tâches 1 à 6)

0. **`Refinement` doit porter sur un porteur, pas sur un `Keyword`.** Aujourd'hui
   `record Refinement (apex : Keyword)` exige un mot-clé comme apex, donc un raffinement non promu
   ne peut pas être raffiné à son tour. La chaîne `AgentType → HumanAgent → Person` est de ce fait
   **inexprimable** : `HumanAgent` n'est pas un mot-clé (on ne déclare jamais « un HumanAgent »),
   seules ses partitions `Person` et `SocialGroup` le sont. Or pouvoir raffiner sans promouvoir est
   la condition d'existence des DSL.

   Généraliser `Refinement` pour qu'il prenne un porteur `(u : Level) → ClassOfEntity u`. La
   promotion en `Keyword` — l'ajout de `reflect` et donc de la tour — devient alors **orthogonale**
   au raffinement : on raffine librement, on promeut là où le DSL autorise une déclaration directe.

   Critère associé, issu d'ADR-2a : *un concept est un mot-clé si et seulement si le DSL permet d'y
   déclarer directement*, c'est-à-dire s'il possède un espace de déclaration (`PT`).

## Tâches (commencer en plan mode, me soumettre le plan avant d'écrire)
1. Vue fibrée : ajouter à `Keyword` `Fib : ∀ {u} → Entity u → Set u` et l'équivalence
   `K u ≃ Σ (Entity u) Fib` ; en dériver `root : K u → Entity u` et `root⊏ : K u ⊏ Entity u`.
   `refine` doit construire ces champs par récurrence sur l'Apex.
2. Mixins (ADR-2) : combinateur `secondary⊏ : (k' : Keyword) → (∀ {u} (x : K u) → Fib k' (root x)) → K u ⊏ K k' u`
   et sa version aspect vers une famille mixed-order.
3. Relations (ADR-3) : `make_RelationOn`, `make_nestingRelationOn`, `make_upwardNestingRelationOn`,
   `make_holonymyRelationOn` paramétrés par des keywords (évidence sur `root`), et `extMap-along` qui
   fabrique l'extension map vers la relation racine. Référence qui type-checke déjà :
   `polySubTypeOfRel-fromExtensionMap {subRel = …} {superRel = …} (λ (x , (y , h)) → (root x , (root y , h)))`
   (les implicites doivent être fournis explicitement).
4. Notation `∣_∣` pour le support d'une déclaration ; `declared-isInstance` conservé.
5. Réécrire l'exemple SOF avec ces outils : IndividualAgent avec parent secondaire
   IndividualOperatingAsset, un aspect, et la relation `agentPart` avec son sous-typage vers la relation racine.
6. Tests négatifs : non-effondrement IndividualAgent / IndividualProcess ; impossibilité de typer une
   relation racine directement sur un concept raffiné.

## Contraintes
`--safe` partout dans `SysFEAT/Patterns/`. Aucune modification des modules existants du dépôt.

## Acceptation
`scripts/check.sh --all` passe ; un fichier `docs/keyword-kernel-API.md` liste les signatures gelées
avec, pour chacune, son statut (théorème / champ fourni par le mot-clé).
