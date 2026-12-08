# P0.a — re-mesure sur `main` (`6161d65` → `0c5f00e` → `c085461`)

**Base précédente des rapports :** `6161d65` (merge PR #115)
**Base nouvelle :** `c085461` (merge PR #123), `origin/main` au 2026-12-08
**Outils :** `scripts/apex-census.py`, `scripts/apex-dichotomy.py`
**Périmètre :** `UpperOntology` + `SOF` pour la comparabilité ; une section dédiée ajoute `C-SOF`.

---

## 1. Vue d'ensemble, périmètre historique (UO + SOF)

| | `6161d65` | `0c5f00e` | `c085461` |
|---|---:|---:|---:|
| modules analysés | 239 | 249 | 249 |
| concepts | 316 | 326 | 326 |
| témoins | 646 | 670 | 670 |
| dont implémentés dégénérés | 417 | 431 | 431 |
| dont postulés | 188 | 198 | 198 |
| dont cible == porteur | 124 | 128 | 128 |
| concepts portant un témoin de sous-typage | 287 | 297 | 297 |

Le delta `6161d65 → 0c5f00e` est **purement additif** : 10 concepts ajoutés (le module Vocabulary
déplacé dans l'Upper Ontology — `CommunityVocabulary`, `Designation`, `Dictionary`, `Language`,
`Name`, `SpeechCommunity`, `Synonym`, `Term`, `Vocabulary`, `VocabularyBlock`), 24 témoins ajoutés,
**0 supprimé**, et **0 concept dont le type déclaré, le corps, le porteur ou le niveau ait changé**.

Par opérateur : `⊏ₑ` 220→229, `⊏⋆ᵣ` 177→187, `⊏ₐₑ` 65→69, `⊏⋆ₑ` 101→102 ; **aucun opérateur
d'instanciation n'a bougé**.

De `0c5f00e` à `c085461`, le périmètre UO+SOF est **strictement inchangé** : les PR #121 et #123 ne
touchent que `R-SOF` (33 fichiers) et `C-SOF` (16 fichiers).

## 2. Les deux invariants tiennent

### ADR-8d — l'instanciation est du powertyping

Des 59 témoins d'instanciation, 48 ont pour membre gauche un concept nommé, et **44 de ces 48 sont
des `∷ₚₑ`**. Les 4 exceptions sont celles de `6161d65`, à l'identique — le substrat réflexif :

```
∷    ClassOfElement  ClassOfElement
∷ₘ   ClassOfElement  ClassOfElement
∷ₘ   ClassOfEntity   MetaClass
∷ₚ   Element         ClassOfElement
```

### ADR-2a — héritage multiple

| | `6161d65` | `c085461` (UO+SOF) | `c085461` (+ C-SOF) |
|---|---:|---:|---:|
| concepts à ≥ 2 parents structurels | 42 | 42 | 57 |
| deux parents **définitionnellement égaux** | 30 | 30 | 43 |
| deux parents égaux après décalage de niveau | 12 | 12 | 13 |
| parents **réellement distincts** | 0 | 0 | 1 |

Le `1` de la colonne C-SOF est un **artefact**, pas une trouvaille : il s'agit de `Customer`, dont la
distinction ne tient qu'à ce que le porteur de son parent `Supplier` se résout en `Unknown` — c'est
le bug SOF non corrigé `ConceptualizationLevel = Unknown` (`SOF/5d5461906ae84234.agda:21`). Un
troisième parent déclaré de `Customer`, `BusinessOperatingAgent`, est par ailleurs **absent du
recensement**. Bug corrigé, ce cas retombe à 0.

## 3. Pourquoi l'héritage multiple est invisible dans les types

L'héritage multiple apparaît bien quand on décline les patterns dans les niveaux d'abstraction
inférieurs, comme le montre `ConceptualAgent` dans C-SOF, sous-type à la fois de `AgentType` (SOF)
et de `ConceptualOperatingAsset` (déclinaison conceptuelle de `OperatingAsset`) :

```
⊏ₑ  ConceptualAgent  AgentType
⊏ₑ  ConceptualAgent  ConceptualOperatingAsset
```

Mais voici les définitions, telles quelles dans le dépôt :

```agda
AgentType                : AgentMetaClass
AgentType                = OperatingAssetType

OperatingAssetType       : BoundedIndividualMetaClass
OperatingAssetType       = ClassOfBoundedIndividual

ConceptualOperatingAsset : BoundedIndividualMetaClass
ConceptualOperatingAsset = ClassOfBoundedIndividual

ConceptualAgent          : AgentMetaClass
ConceptualAgent          = AgentType
```

Par dépliage :

```
ConceptualAgent ≡ AgentType ≡ OperatingAssetType ≡ ConceptualOperatingAsset ≡ ClassOfBoundedIndividual
```

**Les deux parents déclarés sont un seul et même type, et le sous-type aussi.** Les deux témoins
`⊏ₑ` sont donc de la réflexivité déguisée — ce que le recensement signale déjà en les classant
dégénérés.

Ce n'est pas un défaut de ce concept-là. C'est la mesure centrale du recensement :

```
--- cellules porteur / caracteristique ---
  alias        385
  set            2
```

**385 concepts sur 387 sont des alias.** Aucun ne porte de caractéristique. La déclinaison d'un
pattern vers un niveau d'abstraction inférieur ne crée, dans les types, aucune différence : elle
renomme. Tant qu'il en est ainsi, aucun critère ne pourra distinguer deux parents, parce qu'il n'y a
rien à distinguer.

**Conséquence pour la feuille de route.** L'étape 1 (héritage multiple) ne demande pas un nouveau
critère : elle demande que les déclinaisons portent une caractéristique. C'est l'étape 2, et en
particulier 2.c (`isProp (Char c)`) : si `ConceptualOperatingAsset` était un `Refinement` de
`ClassOfBoundedIndividual` avec un `Char` non trivial, alors `AgentType` et
`ConceptualOperatingAsset` deviendraient des types réellement distincts et l'héritage multiple de
`ConceptualAgent` deviendrait un vrai héritage multiple, vérifiable. **L'étape 1 se résout par
l'étape 2, pas à côté d'elle.**

## 4. Outillage — correction d'un avertissement du rapport précédent

Le rapport sur `0c5f00e` indiquait que le type-check ne pouvait pas être rejoué faute d'Agda. **C'est
faux.** Agda 2.8.0 est installé (`C:\cabal\bin\agda.exe`), les bibliothèques `standard-library` et
`cubical` sont enregistrées dans `%APPDATA%\agda\libraries`, et `scripts/common.sh`
(`sysfeat_find_agda`) connaît déjà ce chemin. Seul un `agda` nu dans le `PATH` manquait. Invocation
vérifiée :

```
agda.exe --library-file=%APPDATA%\agda\libraries <fichier>.agda
```

## 5. Anomalies, inchangées (UO + SOF)

- 12 concepts définis dans plus d'un module (`ActiveParticipant`, `ClassOfElement`, `Element`, …)
- 7 porteurs renvoyant à un nom inconnu (`Unknown`, `Linkage`, `make_Relation`, …)
- 2 concepts dont le type déclaré est leur propre nom (`ActiveParticipant`, `AgentPart`)
- 169 concepts dont aucun sur-type déclaré ne nomme le porteur (était 163)
- « no concept has more than one carrier-determining axis » : toujours vrai
- les deux `= Unknown` du SOF sont toujours là (`ConceptualizationLevel`, `SystemicLevelFamily`)

Les quatre sites de bugs amont connus sont **octet pour octet identiques** à `6161d65`. Le commit
`6c19193` (« Fixing the generator powerting relation (wrong Id) ») renomme l'identifiant de 16
témoins `∷ₚₑ` sans toucher aux relations — d'où zéro delta mesuré, le recensement étant insensible
aux identifiants par construction. Ce n'est pas le bug `f69619236a0f8dcd:18`, qui reste ouvert.

## 6. Hors périmètre

`SysFEAT/R-SOF` (79 fichiers) et `SysFEAT/S-SOF`, `H-SOF`, `EA`, `SOPAS`, `Samples` restent hors
périmètre. `C-SOF` (42 fichiers) n'y entre que pour la section 2, où il est nommé comme tel.

Le correctif SOF « Temporal fixing of dependency loop between Process & Agent » est sur
`origin/SOF-Dev` (`ff967ec`, 41 fichiers, +207/−476) et **n'est pas encore fusionné dans `main`**.
Les chiffres ci-dessus portent donc sur le SOF de `main`, pas sur le SOF corrigé.

---

*Mesuré le 2026-12-08 sur `origin/main` = `c085461`, dans des worktrees détachés, hors de tout
répertoire de travail de l'utilisateur.*
