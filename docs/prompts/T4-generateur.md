# Prompt T4 — Générateur : spécification (T4a) puis gabarits et golden tests (T4b)
# (Claude Code, worktree `t4-generator`, dans le dépôt du générateur ; lecture seule sur SysFEAT-Agda)

Lis `CLAUDE.md`, l'ADR, `docs/keyword-kernel-API.md`. T4a démarre dès le gel de l'API (après P0.c) ;
T4b après fusion de T2, étendu après T3.

## T4a — Spécification (`docs/generator-spec-option-B.md`)
Pour chaque construction, la règle de génération à partir des arêtes de la base de connaissance :
1. Classification d'un concept : mot-clé (a un powertype réflexif déclaré) vs concept ordinaire.
2. Calcul de l'Apex : premier sur-type mot-clé ; règle de départage ; détection des écarts actuels
   (ex. `Stakeholder ⊏ IndividualState`, `TimeboundInitiative ⊏ WholeLifeIndividual` générés `= BoundedIndividual`).
3. Mot-clé → `refine apex r reflect-…` avec postulats `[CHAR]` et `[REFLECT]` nommés par l'id de l'arête ;
   concept ordinaire → forme ADR-8.
4. Parents secondaires et aspects → champs mixin de `Char` ; relations → builders `…On` + extension maps ;
   motif Aggregate Member → forme canonique de T3 ; sous-relations → `[RELSUB]` seulement si non dérivable.
5. Ordre d'import : tri topologique ; **échec de génération en cas de cycle** (cycle SOF connu
   `79368381… → 24ae31b5… → 986cd4ec… → 79368381…`) avec diagnostic, et stratégie de rupture (extraction des
   relations dans un module aval).

## T4b — Gabarits et golden tests
1. Gabarits conformes à la spec.
2. **Golden test** : regénérer les modules manuels du RKG et de Compositionality à partir de la base et
   comparer aux fichiers écrits à la main (normalisation : commentaires, espaces, ordre des déclarations).
   Toute divergence est soit un bug de gabarit, soit une question pour Antoine (jamais une correction
   silencieuse du module manuel).
3. Sortie : rapport de divergences, gabarits, tests automatisés.

## Acceptation
Golden tests verts sur RKG puis Compositionality ; génération d'un domaine SOF pilote (Agent) sans cycle.
