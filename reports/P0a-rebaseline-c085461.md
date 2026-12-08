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

Les quatre sites de bugs amont connus sont **octet pour octet identiques** à `6161d65`.

**Correction.** Une version antérieure de ce rapport décrivait `6c19193` (« Fixing the generator
powerting relation (wrong Id) ») comme 16 renommages d'identifiant sans effet sémantique. C'est
exact pour 13 de ses 16 fichiers, et **faux pour 3** : `d2b1093d6ab87cad`, `d2b109d66ab87e76` et
`d2b1d3fd6ab779a3` y changent `make_Relation` en `make_classOfRelation`. Voir la section 7 : c'est
une régression. Le recensement n'en voyait rien parce qu'il lit les types déclarés, qui sont
inchangés, et non les corps des relations. Le bug `f69619236a0f8dcd` reste par ailleurs ouvert
(`NotInScope`, ligne 24 et non 18).

## 6. Hors périmètre

`SysFEAT/R-SOF` (79 fichiers) et `SysFEAT/S-SOF`, `H-SOF`, `EA`, `SOPAS`, `Samples` restent hors
périmètre. `C-SOF` (42 fichiers) n'y entre que pour la section 2, où il est nommé comme tel.

Le correctif SOF « Temporal fixing of dependency loop between Process & Agent » est sur
`origin/SOF-Dev` (`ff967ec`, 41 fichiers, +207/−476) et **n'est pas encore fusionné dans `main`**.
Les chiffres ci-dessus portent donc sur le SOF de `main`, pas sur le SOF corrigé.

---

*Mesuré le 2026-12-08 sur `origin/main` = `c085461`, dans des worktrees détachés, hors de tout
répertoire de travail de l'utilisateur.*

---

# Addendum — type-check, cycles d'import, et une régression

*Ajouté le 2026-12-08, après installation vérifiée d'Agda 2.8.0.*

## 7. Type-check

Agda étant disponible, le type-check a été rejoué. Les chiffres portent sur une **fusion d'essai,
locale et non poussée**, de `origin/SOF-Dev` (`ff967ec`, « Temporal fixing of dependency loop
between Process & Agent ») dans `origin/main` (`c085461`) — la fusion est propre, sans conflit.

```
scripts/check.sh --each --scope=UpperOntology --scope=SOF
-- passed: 175   failed: 61   pending: 0   skipped: 28
```

Échecs : 54 dans `SOF`, 7 dans `UpperOntology`. Par type d'erreur : 30 `UnequalTerms`,
14 `UnsolvedMetaVariables`, 5 `NotInScope`, 3 `UnsolvedConstraints`, 3 `UnequalSorts`,
3 `CyclicModuleDependency`, 3 `ClashingDefinition`.

Les 7 échecs de l'Upper Ontology se réduisent à trois causes :

| cause | modules | statut |
|---|---|---|
| `cd90d8756ae17cc9:33` `UnequalSorts` (`ConceptClassPartition`) | 3 | bug amont connu, ouvert |
| `f69619236a0f8dcd:24` `NotInScope` | 1 | bug amont connu, ouvert |
| `make_classOfRelation` `UnsolvedConstraints` | 3 | **régression, voir §8** |

## 8. Régression introduite par `6c19193`

Trois modules passaient le type-check à `99642d4` et échouent depuis `6c19193` :
`d2b1093d6ab87cad` (`namedElement`), `d2b109d66ab87e76` (`synonym`), `d2b1d3fd6ab779a3`
(`designatingTerm`, `designation`). Vérifié par type-check direct aux deux commits, et reproduit sur
`main` seul — ce n'est pas un effet de la fusion d'essai.

Le commit remplace `make_Relation` par `make_classOfRelation`. Les deux constructeurs ne visent pas
la même famille :

```agda
make_Relation        : ∀ {u v} (label fwdRole : String) → Linkage (Entity u)        (Entity v)
make_classOfRelation : ∀ {u v} (label fwdRole : String) → Linkage (ClassOfEntity u) (ClassOfEntity v)
```

avec `Entity u = Element u` et `ClassOfEntity u = ClassOfElement u`. Or les relations concernées
sont déclarées sur `Element` :

```agda
namedElement : ∀ {u} →  Linkage Name (Element u)
namedElement = make_classOfRelation "Named Element" "Named Element"
```

`ClassOfElement ?v` ne s'unifie pas avec `Element u` : ce sont deux familles distinctes. D'où la
contrainte de niveau insoluble que rapporte Agda :

```
lsuc (lsuc _v_32) = lsuc (lsuc lzero)
```

**Deux corrections possibles, à trancher sur le sens visé** — soit la déclaration devient
`Linkage Name (ClassOfElement u)` si la relation porte bien sur des classes, soit ces trois
relations conservent `make_Relation` si elles portent sur des individus. Les quatre relations en
cause (`namedElement`, `synonym`, `designatingTerm`, `designation`) appartiennent toutes au module
Vocabulary, et trois d'entre elles ciblent `Element u` tandis que `designatingTerm` cible `Term` ;
la seconde lecture paraît la bonne, mais c'est au générateur de le dire.

## 9. Cycles d'import

`scripts/import-cycles.py --scope UpperOntology --scope SOF` :

| | `c085461` | `c085461` + SOF-Dev |
|---|---:|---:|
| cycles | 3 | 2 |
| modules en cycle | 9 / 5 / 2 | 9 / 2 |

**Le cycle à 5 modules disparaît.** C'est le bouclage Process/Agent, nommément :

```
AgentType → ServiceInterface → BehaviorType → ActionProcessType → InteractionProcessType → AgentType
```

Le correctif coupe trois arêtes : `InteractionProcessType`, `BehaviorType` et `ActionProcessType`
cessent d'importer `AgentType` et importent `OperatingAssetType`. Or :

```agda
AgentType = OperatingAssetType
```

**Les deux sont le même type.** Le contournement remplace donc l'import d'un alias par celui de son
propre corps, qui ne reboucle pas. Le graphe de modules devient acyclique sans qu'aucun type change.

C'est une observation de fond, pas un détail d'implémentation : **le cycle n'est cassable que parce
que tout est alias** — la propriété même qui rend l'héritage multiple invisible (§3). Et le
corollaire contraint la feuille de route : **si l'étape 2.c donne un `Char` réel aux déclinaisons,
ce contournement cesse de fonctionner.** `AgentType` ne serait plus `OperatingAssetType`, la
substitution d'import changerait le sens, et le cycle reviendrait. Les deux chantiers ne sont pas
indépendants.

C'est précisément la situation que décrit Sowa (`jfsowa.com/ontology/agents.htm`) : la dépendance
cyclique de *doing* sur *agent* est inhérente, et les concepts fondamentaux ne se définissent
qu'implicitement, par les axiomes qui expriment leur schéma de relations — jamais en forme close.
Traduit ici : la sortie durable passe par des **relations postulées** entre `Process` et `Agent`,
non par une chaîne de dépliages. Le corpus en compte déjà 198 sur 670.

### Les deux cycles restants

- **9 modules**, agrégateurs de domaine. L'arête critique est
  `UO.sysfeat-domain-e278fa2568f06541 → SOF.sysfeat-domain-0c450d696a031e95` : **l'Upper Ontology
  importe un domaine du SOF.** Violation de couche ; toutes les autres arêtes vont du SOF vers l'UO.
  Cette seule arête coupée, les neuf modules se résolvent. C'est la raison pour laquelle les 15
  agrégateurs du SOF échouent tous, et pourquoi `scripts/exclusions.txt` les écarte depuis septembre.
- **2 modules**, `InformationDomainGroup ↔ InformationDomainFamily`
  (`00330ec96ae27ee9` ↔ `003315fd6ae286f1`). Même forme que Process/Agent, à une autre place : un
  groupe et sa famille se référencent mutuellement.

## 10. Deux bugs amont fermés

Les deux `= Unknown` du SOF ont disparu dans la fusion d'essai : `855a946b6ae392c1.agda`
(`SystemicLevelFamily`) est supprimé, `5d5461906ae84234.agda` (`ConceptualizationLevel`) corrigé.
Cela ferme un des trois bugs de l'étape 5.d, et avec lui l'artefact `Customer` du §2 — la colonne
« parents réellement distincts » retombera à 0 sur tout le périmètre.
