# Prompt T1 — Nettoyage du Predication Substrate (Claude Code, worktree `t1-substrate`) — module MANUEL

Lis `CLAUDE.md`, l'ADR (sections ADR-4, ADR-5) et `docs/keyword-kernel-API.md`.

## Périmètre autorisé
`UpperOntology/23d5249e68510ff9` (Element), `20702b2568e9694d` (Class of Element),
`0eb93b276855b2c1` (Linkage — doublon), `526b679569de63eb` (Mixed-Order Element),
`526b6bd869de64e4` (Ordered Element), `sysfeat-mathfunctions`, `sysfeat-domain-ae26f9c25acd52d4`,
nouveau dossier `SysFEAT/Model/`.

## Tâches
1. Résoudre le doublon `0eb93b276855b2c1` (qui redéfinit Element, ClassOfElement, Linkage) selon l'ADR :
   une seule définition ; l'autre module devient une réexportation documentée ou disparaît.
2. Déplacer `liftLinkage`, `trivialPolyInstanceOf`, `trivialPolySubTypeOf`, `trivialSubTypeOf`,
   `trivialMetaSubTypeOf`, `trivialMetaInstanceOf` dans `SysFEAT/Model/Trivial.agda`
   (modèle de satisfiabilité). Lister les usages restants dans RKG / SOF : ils seront traités par T2 / T5,
   ne pas les corriger ici ; fournir un shim temporaire marqué `[LEGACY]` si nécessaire pour garder le
   dépôt compilable.
3. Appliquer la décision ADR-5 sur `∷ₘ` / `metaInstanceOf` / `ClassOfElement-isInstanceOf-itself` /
   `⊏ₘ`. Si conservé, documenter le caractère dégénéré (le lemme `selfAny : T ∷ₘ T` est prouvable pour
   toute classe) ; le contenu réflexif fidèle reste `ClassOfElement-isInstanceOf-ClassOfElementAbove`.
4. `OrderedElement` / `MixedOrderElement` : remplacer postulat et témoin trivial selon ADR-1.
5. Garder `--safe` sur tout le substrat ; mettre à jour les en-têtes de documentation.

## Hors périmètre
Tout module du RKG, de Compositionality, du SOF (sauf shims `[LEGACY]` strictement nécessaires).

## Acceptation
`check.sh --all` passe ; inventaire : `trivial*` = 0 hors `Model/` et shims ; message de commit décrivant chaque
suppression et tout renforcement/affaiblissement logique. Fusion AVANT T2.
