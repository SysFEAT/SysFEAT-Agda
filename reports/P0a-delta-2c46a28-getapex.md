# Delta — correction de `GetApex` et régénération (`2c46a28`)

**Base précédente :** `0e2e662` (rebaseline du 2026-11-26).
**Écart :** 4 commits, dont `a382372` « Fixing GetApex and resulting generated carrier ».
**Périmètre touché :** **SOF uniquement.** `git diff --stat 0e2e662..2c46a28 -- SysFEAT/UpperOntology`
est vide : UpperOntology n'a pas bougé, donc les 65/81 et les deux bugs amont de `cd90d8756ae17cc9`
et `f69619236a0f8dcd` sont inchangés, et les deux placeholders `= Unknown` du SOF sont toujours là.

---

## 1. Ce que la correction a produit

Elle fait ce qu'elle annonce : le corps pointe désormais sur le **parent déclaré** et non sur
l'ancêtre structurel.

```agda
-- SysFEAT/SOF/9e3837e46192fcad.agda
-IndividualAgent = IndividualAsset
+IndividualAgent = IndividualOperatingAsset     -- son parent ⊏ₑ déclaré

-AgentPart = AggregateHolonymy
+AgentPart = IndividualOperatingPart
```

**11 corps ont changé** sur 316 concepts :

| Concept | Avant | Après |
|---|---|---|
| `ActiveParticipant` | `AggregateHolonymy` | `IndividualParticipant` |
| `AgentType` | `ClassOfBoundedIndividual` | `OperatingAssetType` |
| `AssetCategory` | `ConceptCategory u` | `ModelCategorizationBlock (lsuc u)` |
| `AssetCategoryFamily` | `CategorizationFamily u` | `ModelCategorizationBlock (lsuc² u)` |
| `BehaviorType` | `ClassOfBoundedIndividual` | `OperatingAssetType` |
| `EnvironmentalProperty` | `ElementaryProperty` | `ConditionProperty` |
| `IndividualAgent` | `IndividualAsset` | `IndividualOperatingAsset` |
| `IndividualBehavior` | `IndividualAsset` | `IndividualOperatingAsset` |
| `IndividualBehaviorPart` | `AggregateHolonymy` | `IndividualOperatingPart` |
| `MeasureProperty` | `ElementaryProperty` | `ConditionProperty` |
| `SetOfConditionProperties` | `CompositeProperty` | `ConditionProperty` |

**6 concepts** gagnent un axe déterminant le porteur : `AgentPart`, `AgentType`, `BehaviorType`,
`IndividualAgent`, `IndividualBehavior`, `IndividualBehaviorPart`. Aucun n'en perd.

Le critère d'ADR-2a reste **non falsifié** : toujours 0 concept à plus d'un axe porteur.

| | Avant | Après |
|---|---|---|
| exactement 1 axe porteur | 118 | **124** |
| aucun | 169 | **163** |

---

## 2. Mais l'écart résiduel n'est pas un défaut

Distance, en pas d'alias, entre le corps généré et le parent déclaré le plus proche :

| | Avant (`0e2e662`) | Après (`2c46a28`) |
|---|---|---|
| porteur = parent déclaré | 113 | **119** |
| porteur = ancêtre à **1 pas** | **144** | **137** |
| porteur = ancêtre à 2 pas | 5 | 6 |
| sans rapport | 10 | 11 |
| aspect (`⊏ₐₑ`) seul | 15 | 14 |

Le motif dominant — **137 concepts à exactement un pas** — n'a quasiment pas bougé. Vérification de
ce qu'est ce « pas » :

| Concept | Type déclaré | Corps |
|---|---|---|
| `AgentStateType` | `BoundedIndividualMetaClass` | `ClassOfBoundedIndividual` |
| `AssetStateType` *(son parent déclaré)* | `BoundedIndividualMetaClass` | `ClassOfBoundedIndividual` |
| `Advise` | `ClassOfIndividual` | `Individual` |
| `Resolution` *(son parent déclaré)* | `ClassOfIndividual` | `Individual` |
| `AbstractionCategoryType` | `MetaClass` | `MetaClass u` |
| `AssetCategoryType` *(son parent déclaré)* | `MetaClass` | `MetaClass u` |

**L'enfant, son parent déclaré et l'Apex sont un seul et même type.** Puisque le parent est
lui-même un alias définitionnellement vide, `AgentStateType = AssetStateType` et
`AgentStateType = ClassOfBoundedIndividual` sont **la même déclaration**. Écrire l'un ou l'autre ne
change rien à ce qu'Agda vérifie.

---

## 3. Conséquence sur l'ordre des travaux

> **Le choix de l'Apex n'est pas observable tant qu'aucun concept ne porte de caractéristique.**

Aucune mesure sur le corpus actuel ne peut distinguer un bon `GetApex` d'un mauvais, parce que tout
s'effondre : `Σ` n'existe pas encore, donc `Σ P Char` et `Σ (porteur P) Char` ne peuvent pas être
comparés. Les 137 cas « à un pas » ne sont pas des défauts à corriger ; ce sont des cas où la
question ne se pose pas encore.

Cela **inverse la dépendance** que le rapport de rebaseline supposait :

- ~~corriger les Apex, puis migrer~~ ;
- **introduire `Char` sur un pilote, après quoi l'Apex devient testable.**

Et cela **annule l'intérêt de la liste nominative des 163 concepts** : ce serait une liste de
non-différences.

La correction de `GetApex` reste bonne — elle supprime 11 court-circuits réels et ne coûte rien —
mais elle ne peut pas être validée davantage avant que le raffinement existe. Le chemin critique
devient donc :

```
ADR-8 (forme générée)  →  P0.c pilote avec un Char réel  →  recensement en test d'acceptation
```

Le recensement sert alors de porte : après le pilote, la cellule « raffinement » du tableau à
quatre cases doit cesser d'être à zéro, et la classe d'effondrement de 166 membres doit se scinder.
