# Delta — `GetApex` appliqué à UpperOntology (`4faef24`)

**Base précédente :** `2c46a28`.
**Écart :** 2 commits, dont `577e9ac` « Fixing GetApex ».
**Périmètre touché :** **UpperOntology uniquement** (15 fichiers, +86 / −71) ; SOF inchangé.

---

## 1. Sur UpperOntology, la régénération est purement cosmétique

Le recensement est **identique au bit près** à celui de `2c46a28` : mêmes 316 concepts, mêmes
classes d'effondrement, mêmes 646 témoins, mêmes 163 / 124. **Aucun corps, aucun type déclaré n'a
changé.**

```
concepts dont le corps ou le type déclaré a changé : 0
concepts ajoutés : 0      concepts supprimés : 0
```

Les 15 fichiers diffèrent par : réordonnancement des `open import`, réordonnancement des blocs de
témoins (l'aspect `⊏ₐₑ` passe avant le sous-typage `⊏ₑ`), et lignes vides.

```diff
-open import SysFEAT.UpperOntology.87d3062666e33965 public -- PropertyType
 open import SysFEAT.UpperOntology.23d5c5fc685142de public -- ElementaryBlock
+open import SysFEAT.UpperOntology.87d3062666e33965 public -- PropertyType
```

**Pourquoi :** UpperOntology satisfaisait déjà le nouveau `GetApex`. Distance en pas d'alias entre
le corps et le parent déclaré le plus proche :

| | UpperOntology | SOF |
|---|---|---|
| porteur = parent déclaré | **49** | 70 |
| porteur = ancêtre à 1 pas | **17** | 120 |
| à 2 pas | 0 | 6 |
| sans rapport | 2 | 9 |
| aspect seul | 4 | 10 |
| **total** | **72** | **215** |

68 % des concepts UO nommaient déjà leur parent déclaré. Le gros des écarts vivait, et vit encore,
en SOF.

---

## 2. ⚠ Correction du delta précédent

Le rapport sur `2c46a28` concluait que les cas « à un pas » étaient *inobservables, donc ni
défauts ni corrections*. **C'est trop faible, et à moitié faux.** La mesure montre que `GetApex`
**implémente désormais le critère d'ADR-2a**, et que « à un pas » est la **bonne** réponse.

La dichotomie, testée sur les 273 concepts portant un parent structurel déclaré :

| Le corps nomme… | Concepts | Condition observée |
|---|---|---|
| un **parent déclaré** | 119 | ce parent **change** le porteur |
| un **ancêtre sur la chaîne** d'un parent déclaré | 143 | tous les parents **partagent** le porteur de l'enfant |
| ni l'un ni l'autre | **11** | voir §3 |
| *(parents aspect `⊏ₐₑ` seuls)* | 14 | pas d'Apex à lire sur les témoins |

Autrement dit : **`GetApex` remonte jusqu'au plus proche ancêtre qui change le porteur, et nomme
celui-là.** C'est mot pour mot le critère candidat d'ADR-2a — *l'Apex est l'axe qui détermine le
porteur* — désormais implémenté dans l'outil.

Exemples :

```agda
-- le parent change le porteur → le corps nomme le parent
AgentType       : AgentMetaClass
AgentType       = OperatingAssetType          -- OperatingAssetType = ClassOfBoundedIndividual

-- le parent partage le porteur → le corps nomme l'ancêtre commun
AgentStateType  : BoundedIndividualMetaClass
AgentStateType  = ClassOfBoundedIndividual    -- AssetStateType = ClassOfBoundedIndividual aussi
```

**Et c'est exigé par l'option B, pas seulement toléré.** Si le corps nommait le parent immédiat, on
obtiendrait `Σ (Σ (Apex u) Char_parent) Char_enfant` — un Σ imbriqué, alors qu'ADR-2 a décidé que
**Σ n'a qu'un support**. L'Apex doit donc être partagé par toute la branche, et l'écart
parent / enfant est porté par `Char` via les mixins de 2b. Pointer le parent immédiat serait une
erreur.

La conclusion du delta précédent sur **l'ordre des travaux reste valide**, et pour une raison plus
nette : l'Apex est maintenant calculé correctement, mais le `Char` qui en fait une distinction
reste à écrire. `GetApex` n'a plus rien à corriger ; c'est `Char` qui manque.

---

## 3. Le résidu : 11 corps hors de toute chaîne de parent

Ce sont les seuls cas où le corps ne figure sur la chaîne d'aucun parent déclaré. Quatre familles :

### a. Décidé, à laisser tel quel — 1

| Concept | Corps | Parent déclaré |
|---|---|---|
| `ClassOfEntity` (UO) | `ClassOfElement u` | `Entity` (`= Element u`) |

Mot-clé structurel de la tour réflexive. ADR-1 lui conserve l'égalité définitionnelle, et il
traverse délibérément de la famille `Entity` à la famille `Element`. Hors périmètre de `GetApex`.

### b. Empoisonnés par le placeholder `Unknown` — 3

| Concept | Corps | Parent déclaré |
|---|---|---|
| `ConceptualizationLevel` | **`Unknown`** | `AbstractionCategory` (`= AssetCategory u`) |
| `ResourceLevel` | `AbstractionCategory` | `ConceptualizationLevel` (`= Unknown`) |
| `ConceptualLevel` | `AbstractionCategory` | `ConceptualizationLevel` (`= Unknown`) |

`Unknown` n'est défini nulle part. Corriger la référence non résolue règle les trois.

### c. Le porteur est une **relation**, pas une classe — 2

| Concept | Corps | Parent déclaré |
|---|---|---|
| `InitiativeSubject` | `holonymyRelation u` *(minuscule : une valeur de relation)* | `UnboundedMember` (`= AggregateMember u`) |
| `SubjectOperatingAsset` | `HolonymyRelation (lsuc² u)` | `InitiativeSubject` (`= holonymyRelation u`) |

Les deux sont chaînés. Un concept dont le porteur est une relation : à examiner côté outil.

### d. Corps franchement divergents — 5

| Concept | Corps | Parent déclaré |
|---|---|---|
| `Library` | `MixedOrderEntity` | `ModelPackage` (`= AbstractEntity`) |
| `ReferenceDictionary` | `MixedOrderEntity` | `ModelPackage` (`= AbstractEntity`) |
| `GovernancePropertyType` | `MixedOrderEntity` | `PropertyType` (`= SecondOrderClass`) |
| `OperatingAssetCategory` | `ConceptCategory` | `AssetCategory` (`= ModelCategorizationBlock (lsuc u)`) |
| `BoundedMember` (UO) | `AggregateMember u` | `AggregateBlock` (`= MixedOrderEntity u`) |

`GovernancePropertyType` est le plus net : `MixedOrderEntity` et `SecondOrderClass` sont séparés de
plusieurs crans d'univers, le porteur et le parent déclaré ne peuvent pas être la même chose.

---

## 4. État inchangé par ailleurs

- **Les deux bugs amont de UpperOntology sont intacts** : `cd90d8756ae17cc9:33` (sort déclaré en
  retard d'un cran) et `f69619236a0f8dcd:18` (identifiant de module erroné).
- Les deux placeholders `= Unknown` du SOF sont toujours là.
- Les 7 tests `MustFail` type-checkent toujours.
- Le critère d'ADR-2a reste **non falsifié** : 0 concept à plus d'un axe déterminant le porteur.
