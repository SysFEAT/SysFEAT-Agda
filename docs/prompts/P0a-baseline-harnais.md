# Prompt P0.a — Baseline technique & harnais de vérification (Claude Code, worktree `p0a-harness`)

Tu travailles sur le dépôt SysFEAT-Agda (lis `CLAUDE.md`). Cette piste court en parallèle de toutes
les autres ; elle ne modifie AUCUN module ontologique.

## Objectif
Rendre la vérification reproductible et mesurable avant la migration Option B.

## Tâches
1. Ajouter `sysfeat.agda-lib` et un script `scripts/setup.sh` documentant Agda 2.8.0 et cubical épinglé
   (`af1f88a`). Ne pas vendoriser cubical.
2. `scripts/check.sh <fichier>` : type-check ; option `--all` qui vérifie chaque agrégateur
   `sysfeat-domain-*.agda` de UpperOntology et SOF, puis vérifie que chaque fichier de
   `SysFEAT/Test/MustFail/` échoue (sinon exit ≠ 0).
3. `scripts/inventory.sh` : compte par dossier `postulate` (et par étiquette `[CHAR|REFLECT|RELSUB|LEGACY]`),
   `polySubTypeOf-identity`, `trivial*`, `∷ₚₑ`, `⊏ₘₑ`, `⊏ₐₑ`, `⊏⋆ₑ`, `make_*` ; sortie CSV + résumé.
   Premier relevé de référence à committer dans `reports/inventory-baseline.csv`.
4. `scripts/import-cycles.py` : graphe des `open import` ; lister les cycles. Confirmer le cycle SOF
   `79368381561716a6 → 24ae31b55ed1c66d → 986cd4ec5ffca3ac → 79368381561716a6` et en chercher d'autres.
5. Tests négatifs initiaux dans `SysFEAT/Test/MustFail/` (ils doivent échouer APRÈS migration ;
   aujourd'hui ils passent — les marquer `pending` dans le script jusqu'à la fin de T2) :
   `IndividualState ≡ WholeLifeIndividual` par `refl`, etc.
6. Tests positifs de diagnostic (doivent passer aujourd'hui) dans `SysFEAT/Test/Collapse.agda`
   (effondrements extensionnel et relationnel, `selfAny`, niveaux des `⊏ₘₑ` descendants).

## Livrables / acceptation
Scripts exécutables sous Linux et Git Bash (Windows) ; baseline committée ; rapport de fin de session
(format `CLAUDE.md`) incluant la liste des cycles.
