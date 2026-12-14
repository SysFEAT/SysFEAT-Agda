# P0.a — Baseline technique & harnais de vérification — rapport de fin de session

Branche `optionB-p0a` (worktree `.worktrees/p0a-harness`), créée depuis `optionB` (`e7d734e`).
Précondition `git merge-base --is-ancestor optionB HEAD` : **OK**.
Périmètre de ce premier passage : **UpperOntology**. Les scripts couvrent SOF et EA, et les
relevés globaux sont fournis, mais l'analyse porte sur UpperOntology.

Aucun module ontologique n'a été modifié.

---

## 1. Fichiers ajoutés

| Fichier | Rôle |
|---|---|
| `sysfeat.agda-lib` | Bibliothèque projet : `name: sysfeat`, `include: .`, `depend: standard-library cubical` |
| `scripts/common.sh` | Socle partagé : localisation d'Agda et du fichier `libraries`, encodage, exclusions, découverte des agrégateurs |
| `scripts/setup.sh` | Vérifie (sans rien installer) Agda 2.8.0, l'enregistrement de cubical/stdlib, le pin cubical, python |
| `scripts/check.sh` | Type-check : `<fichier>`, `--all`, `--each`, `--must-fail`, `--scope=`, `--no-exclusions`, `--show-skipped` |
| `scripts/exclusions.txt` | Liste déclarative de ce que le harnais ignore, **avec une raison par entrée** |
| `scripts/inventory.sh` | Comptage des constructions visées par la migration ; sortie CSV + résumé |
| `scripts/import-cycles.py` | Graphe des `open import`, détection de cycles (Tarjan), `--path`, `--dot` |
| `SysFEAT/Test/MustFail/*.agda` | 5 tests négatifs (doivent échouer après T2) |
| `reports/*` | Relevés de référence et ce rapport |

Un seul fichier **suivi** a été modifié, et il n'est pas ontologique : `.gitattributes`. Le dépôt
appliquait `* text=auto`, ce qui distribue des copies de travail en CRLF sous Windows — shebang non
exécutable sous Linux, et `\r` parasite dans les variables et les comparaisons de chaînes sous Git
Bash. Deux lignes (`*.sh text eol=lf`, `*.py text eol=lf`) rétablissent le critère d'acceptation.
Vérifié après `checkout` : 0 octet CR, 180 LF dans `check.sh`.

`scripts/*.sh` tournent sous Git Bash (Windows) et Linux. `import-cycles.py` nécessite Python 3 :
sous Windows via le lanceur `py`, car `python3` y est un alias Microsoft Store non fonctionnel.

---

## 2. Périmètre : ce que le harnais ignore

`scripts/exclusions.txt` pilote les exclusions. Elles portent sur ce que l'on **compile**, pas sur
ce que l'on **mesure** : `inventory.sh` continue délibérément de compter tout le corpus, pour que
la baseline reste comparable dans le temps. `check.sh --no-exclusions` redonne l'état brut, et le
résumé **liste toujours** les fichiers ignorés avec leur raison — une exclusion qui masque son
propre effet est le meilleur moyen de rendre un harnais « vert » dépourvu de sens.

| Exclusion | Fichiers | Raison |
|---|---|---|
| `sysfeat-domain-*` | 7 en UO | Hors périmètre des travaux de cette branche |
| `b85efd0868df48b1` (Property Value) | 1 | Bug connu (`Individual` hors portée), explicitement ignoré |
| `085717d25ed13f02`, `085717e35ed13f34`, `085717ea5ed13f63` | 3 | Past / Today / Future : concepts non finalisés |

Liste **élaguée** après le merge `4bb69d4` (« Merge branch 'main' into optionB-p0a », qui apporte la
PR #50 « Fix top level manual modules ») : *Linkage*, *Ordered Element* et *Mixed-Order Element*
sont corrigés en amont et compilent désormais — ils sont sortis de la liste.

⚠️ Depuis ce merge, **6 des 7 agrégateurs UpperOntology compilent**. Seul
`sysfeat-domain-fb342c5665561f29` échoue, et uniquement par propagation de *Property Value*. Les
exclure reste un choix de périmètre assumé, ce n'est plus un contournement.

---

## 3. État de compilation (UpperOntology)

```
-- passed: 56   failed: 0   pending: 0   skipped: 11
```

**Le périmètre retenu compile intégralement : 56 modules sur 56, 11 exclus** (67 au total).
`check.sh --each --scope=UpperOntology` sort en 0 — c'est la référence verte contre laquelle T1 et
T2 seront mesurés.

Sans aucune exclusion (`--no-exclusions`), l'état brut est **62 / 67** : seuls Past, Today, Future,
Property Value et l'agrégateur qui en dépend échouent.

Note sur Past / Today / Future : leur erreur est un import manquant de `308c3b3868e9141e` pour
`ClassOfMixedOrderEntity`, nom qui existe bel et bien. Ce n'est pas un nom absent, et
`import-cycles.py` confirme qu'ajouter l'import ne créerait aucun cycle — à reprendre quand les
concepts seront finalisés.

**Modules hors ontologie, tous verts :** `SysFEAT/Patterns/Keyword.agda`,
`Keyword-SOF-Sample.agda`, `SysFEAT/Test/Collapse.agda`, `SysFEAT/Test/RelAlong.agda`.

**Postulats par étiquette :** aucune étiquette `[CHAR|REFLECT|RELSUB|LEGACY]` n'existe encore dans
le dépôt. Les **802 blocs `postulate`** (dont 51 en UpperOntology) sont donc tous non étiquetés.
L'invariant 6 est à ce jour entièrement en feuille de route.

---

## 4. Cycles d'imports

**14 cycles, tous dans EA (11) et SOF (3). Aucun dans UpperOntology** (67 modules, 176 arêtes).

Le cycle SOF annoncé dans le prompt P0.a est **confirmé** — et il est **plus large qu'annoncé** :

```
79368381561716a6 → 24ae31b55ed1c66d → 986cd4ec5ffca3ac → 79368381561716a6
```

est en réalité une composante fortement connexe de **5 modules**, incluant aussi
`333f35ee5dde0c8c` et `d682ef5e56144e77`.

| Taille | Répertoire | Remarque |
|---|---|---|
| 22 | EA | Entre agrégateurs `sysfeat-domain-*` — le plus gros du dépôt |
| 6, 5, 5, 4, 3, 3, 3, 2×5 | EA | 11 cycles au total |
| 5 | SOF | Le cycle annoncé par P0.a |
| 4 | SOF | Entre agrégateurs `sysfeat-domain-*` |

Liste complète : `reports/import-cycles-baseline.txt`.

---

## 5. Tests négatifs (`SysFEAT/Test/MustFail/`)

Les 5 tests **type-checkent aujourd'hui**, donc les 5 effondrements sont confirmés
expérimentalement. Ils sont marqués `-- PENDING` et ne font pas échouer le harnais jusqu'à la fin
de T2, conformément au prompt.

| Fichier | Ce qu'il prouve aujourd'hui | Invariant visé |
|---|---|---|
| `ExtensionalCollapse.agda` | `IndividualState ≡ WholeLifeIndividual` par `refl` | 1 |
| `ConceptIsBareSet.agda` | `BoundedIndividual ≡ Set`, `ClassOfBoundedIndividual ≡ Set₁` | 1 |
| `SelfMetaInstance.agda` | toute classe est méta-instance d'elle-même | 2 |
| `RelationalCollapse.agda` | `(c ⊏⋆ₑ d) ≡ (c ⊏ₘₑ d)` par `refl` | 4 |
| `TrivialSubType.agda` | `trivialPolySubTypeOfEntity` relie deux concepts quelconques | 2, 5 |

`check.sh` distingue trois issues pour un test négatif : `PASS` (il échoue, et l'erreur est **dans
le fichier lui-même**), `PENDING` (il passe encore), et `INCONCLUSIVE` (il échoue mais l'erreur
vient d'un module importé — le test ne prouve alors rien).

Les tests positifs de diagnostic demandés par la tâche 6 existaient déjà dans
`SysFEAT/Test/Collapse.agda` et couvrent les 5 points du prompt ; il type-checke. Il n'a pas été
réécrit.

---

## 6. Relevé de référence (`scripts/inventory.sh`)

Aucun « avant/après » : P0.a ne modifie aucun module ontologique. Baseline figée dans
`reports/inventory-baseline.csv`, sur les trois domaines (décision actée).

Relevé pris **après** le merge `4bb69d4`.

| Répertoire | Fichiers | `postulate` | non étiquetés | `polySubTypeOf-identity` | `trivial*` | `∷ₚₑ` | `⊏ₘₑ` | `⊏ₐₑ` | `⊏⋆ₑ` | `make_*` |
|---|---|---|---|---|---|---|---|---|---|---|
| UpperOntology | 67 | 50 | 50 | 63 | 54 | 17 | 17 | 17 | 31 | 113 |
| SOF | 159 | 125 | 125 | 271 | 44 | 4 | 6 | 61 | 49 | 246 |
| EA | 494 | 180 | 180 | 1171 | 25 | 0 | 4 | 52 | 63 | 1002 |
| Samples | 2 | 16 | 16 | 0 | 0 | 0 | 0 | 2 | 6 | 6 |
| Patterns | 2 | 0 | 0 | 0 | 0 | 0 | 2 | 0 | 0 | 0 |
| Test | 7 | 0 | 0 | 0 | 1 | 0 | 4 | 0 | 3 | 2 |

Chiffre saillant : **1505 occurrences de `polySubTypeOf-identity`** dans l'ontologie
(63 + 271 + 1171), la construction que l'invariant 2 interdit. C'est la mesure principale du chemin
restant à parcourir. Le merge a fortement déplacé SOF et EA (le comptage précédent, sur l'ancien
`optionB`, donnait 755) ; **UpperOntology est resté stable** (64 → 63).

### Recoupement avec `docs/00-plan-option-B.md`

Le plan chiffre ses conséquences structurelles sur UpperOntology + SOF. Après le merge, l'inventaire
mesuré par le harnais recoupe ces chiffres de près — ce qui valide à la fois la méthode de comptage
et le fait que le plan a été écrit contre `main` :

| Plan | Annoncé | Mesuré (UO + SOF) |
|---|---|---|
| C2 — appels `make_*` | ≈ 360 | **359** (113 + 246) |
| C3 — témoins d'identité | 336 | **334** (63 + 271) |
| C4 — `⊏ₐₑ` | 79 | **78** (17 + 61) |
| C5 — `∷ₚₑ` | 24 | **21** (17 + 4) |

Les écarts résiduels (1 à 3 unités) s'expliquent par le retrait des commentaires et par un commit
de référence légèrement différent.

Les comptages sont faits sur des sources **débarrassées des commentaires** (les bandeaux `{- -}`
des modules générés contiennent de la prose qui fausserait tout comptage naïf).

---

## 7. Pin de cubical — résolu

`CLAUDE.md` épingle `af1f88a`, qui **n'existe pas** dans `agda/cubical` (clone complet local,
2272 commits, `git cat-file -t af1f88a` → *Not a valid object name*). L'installation réelle est
`5c1bccf5` (« LEM and Diaconescu's theorem », #1301), nom de bibliothèque `cubical-0.9`.

La note « v0.9 fails: explicit-level `Lift` » est le vrai critère, et elle est **vérifiable** :

- le cubical installé définit `record Lift ℓ' (A : Type ℓ)` — premier niveau **explicite**
  (`Cubical/Foundations/Prelude.agda:644`) ;
- SysFEAT appelle `Lift` à 12 endroits **avec un niveau explicite** : `Lift (lsuc u) A`,
  `Lift w T`, `Lift _ A` ;
- `sysfeat-mathfunctions.agda` réexporte `Lift` depuis `Cubical.Foundations.Prelude` ;
- les modules concernés (dont `23d5249e68510ff9`, le substrat `Element`) compilent.

Donc `5c1bccf5` fournit exactement le `Lift` dont le code a besoin, et c'est empiriquement
validé par les 53 modules qui compilent.

En revanche, le pragma `{-# OPTIONS --cubical --guardedness #-}` **ne permet pas** de choisir le
commit : il porte sur nos propres modules et est orthogonal à la version de cubical. Le seul
discriminant est la signature de `Lift`.

Recommandation : remplacer le pin par `5c1bccf5` dans `CLAUDE.md`, en conservant le *critère*
(« cubical master, `Lift` à niveau explicite ») à côté du hash — c'est le critère qui survit au
prochain changement de commit.

---

## 8. Autre écart par rapport à `CLAUDE.md`

**`Claude-SysFEAT` n'est pas un clone.** `CLAUDE.md` parle d'un « sandbox clone
`E:\Github\Claude-SysFEAT` ». C'est en réalité une **worktree** du dépôt principal
(`gitdir: E:/Github/SysFEAT-Agda/.git/worktrees/Claude-SysFEAT`) : base d'objets, branches et
remotes partagés. L'isolation repose uniquement sur `origin` dont le push est `DISABLED` — ce qui
tient, mais la formulation décrit mal le dispositif.

**`--safe` (invariant 8)** n'est pas instrumenté dans ce lot : les modules sans postulat ne sont
pas vérifiés comme portant `--safe`. À ajouter à `check.sh` en même temps que l'étiquetage des
postulats (invariant 6), les deux allant de pair.

---

## 9. Questions ouvertes

Aucune. Les points soulevés en cours de session ont été tranchés :

- pin cubical → `5c1bccf5` recommandé, avec le critère `Lift` à niveau explicite (§7) ;
- vestiges, agrégateurs de domaine, Property Value, Past/Today/Future → exclus, §2 ;
- baseline figée sur les trois domaines ;
- `.worktrees/` non suivi → accepté en l'état.

Reste en dette, à traiter avec l'invariant 6 : la vérification de `--safe` sur les modules sans
postulat (§8).
