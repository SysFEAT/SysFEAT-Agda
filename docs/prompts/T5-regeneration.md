# Prompt T5 — Régénération UO générée + SOF (Claude Code, session coordinatrice, worktree `t5-regen`)

Démarre après T4b. EA hors périmètre.

## Étape 1 — Pilote (séquentiel, dans cette session)
Domaine SOF contenant Individual Agent `9e3837e4…`, Agent Type `79368381…`, Individual Process
`a273b4f4…`, Responsible Human Entity `c7dad03f…`. Générer, type-checker, rompre le cycle d'imports,
comparer au `Keyword-SOF-Sample`. Me soumettre le diff et la liste des postulats par étiquette avant de
continuer.

## Étape 2 — Domaines UO générés
4D Composite KG `sysfeat-domain-fb342c56…`, Abstract KG `sysfeat-domain-3aca56b1…`
(et Packaging si ADR-7 = généré).

## Étape 3 — Fan-out SOF
Pour chacun des domaines SOF restants (`SOF/sysfeat-domain-*.agda`), lancer un sous-agent en isolation
worktree avec la consigne : générer le domaine, type-checker son agrégateur, produire l'inventaire et la
liste des échecs ; **ne jamais corriger un module généré à la main** : tout correctif remonte en ticket
gabarit. Respecter l'ordre topologique des domaines (un domaine ne démarre que si ses dépendances sont
vertes). Consolider les rapports.

## Acceptation
`check.sh --all` vert ; inventaire final comparé à la baseline ; `[LEGACY]` = 0 ; tous les `MustFail` actifs ;
liste des obligations `[REFLECT]` restantes (candidates à devenir théorèmes).
