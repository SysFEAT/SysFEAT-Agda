# Delta — propriétés, qualification, tour *ordered* (`6161d65`)

**Base précédente :** `4faef24`.
**Écart :** 4 commits, dont `a48c110` « Fixing Property declaration (no more a building block) and quality
declaration » (UpperOntology) et `8af1190` « Fixng qualification relations and aggregate members » (SOF).
**Volume :** 22 fichiers, +222 / −221 — dont **26 lignes d'`open import`** réordonnées et une majorité de
blocs de témoins déplacés sans changer de contenu.

---

## 1. Le résultat principal : `instanceOf` n'est plus utilisé que comme powertype

C'est la conséquence la plus nette de la correction, et elle **valide par la mesure** la thèse d'ADR-8.

Dans `0dd6b365690d316b` et `7d35645c68f37329`, le générateur émettait pour la tour *ordered* deux
instanciations nues :

```diff
-08152bbd691731da : ∀ {u} → (OrderedEntity u) ∷ₑ (ClassOfOrderedEntity u)
-08152bbd691731da {u} = instanceOfEntity-fromCoercion (λ A → Lift _ A)
+8faeab0e6b12c428 : ∀ {u} → (OrderedEntity u) ⊏ₑ (OrderedElement u)
+8faeab0e6b12c428 {u} = polySubTypeOf-identity

-d9cce64E6937133b : ∀ {u} → (ClassOfOrderedEntity u) ∷ₑ (OrderedMetaClass u)
-d9cce64E6937133b {u} = instanceOfEntity-fromCoercion (λ A → Lift _ A)
+355561e06aef6d4a : ∀ {u} → (ClassOfOrderedEntity u) ⊏ₑ (ClassOfOrderedElement u)
+355561e06aef6d4a {u} = polySubTypeOf-identity
+8fae70896b12b591 : ∀ {u} → (ClassOfOrderedEntity u) ∷ₚₑ (OrderedMetaClass u)
+8fae70896b12b591 = powerInstanceOfEntity-fromCoercion (λ A → Lift _ A)
```

Autrement dit : là où le code affirmait « une entité est une *instance* de sa classe », il affirme
maintenant « une entité est un *sous-type* de son substrat » (`⊏ₑ` vers la famille `Element`), et
réserve l'instanciation au **cran de powertype** (`∷ₚₑ`). Les trois cibles existent bien
(`OrderedElement`, `ClassOfOrderedElement`, `OrderedMetaClass`) et `powerInstanceOfEntity-fromCoercion`
est déjà employé dans cinq autres modules.

**Mesure de l'effet, sur tout le corpus :**

| | `4faef24` | `6161d65` |
|---|---|---|
| témoins d'instanciation, total | 60 | 59 |
| dont le membre gauche est un concept **nommé** | 49 | 48 |
| … dont `∷ₚₑ` (powertype) | 43 | **44** |
| … dont **autre chose que** `∷ₚₑ` | 6 | **4** |

Et les quatre restants sont exactement les axiomes de réflexivité du substrat :

```
Element        ∷ₚ  ClassOfElement
ClassOfElement ∷   ClassOfElement
ClassOfElement ∷ₘ  ClassOfElement
ClassOfEntity  ∷ₘ  MetaClass
```

> **Aucun concept de domaine ne porte plus d'instanciation qui ne soit pas un powertype.**
> Les seules exceptions sont les trois racines de la tour réflexive — c'est-à-dire le `selfInstance`
> du noyau `Keyword`, pas du domaine.

C'est l'énoncé d'ADR-8d — « l'instanciation primitive est le powerTyping ; qualification et
catégorisation passent par les relations » — désormais **vrai par mesure** et non seulement plausible.
Les 32 usages de `make_instanceOf` (4 en UO, 28 en SOF) sont inchangés : ce sont les relations de
qualification et de catégorisation, qui restent routées par `⊏⋆ᵣ`.

---

## 2. `Property` n'est plus un bloc de construction, et la qualification s'y rattache

Un témoin d'aspect supprimé dans `746ac18368905aa2` :

```diff
-st-746ac18368905aa2-23d5a9ea68513ced : Property ⊏ₐₑ BuildingBlock (lsuc( lzero))
```

`Property` ne conserve que `⊏ₑ ClassOfAbstractEntity` et son `∷ₚₑ PropertyType` (postulé). Le compte
d'aspects passe de 66 à 65.

Et trois concepts de qualification se raccrochent désormais à `Property` au lieu de
`ClassOfAbstractEntity` :

| Concept | Avant | Après |
|---|---|---|
| `AggregateQualification` (UO) | `: AbstractEntityMetaClass = ClassOfAbstractEntity` | `: PropertyType = Property` |
| `PolicyConformance` (SOF) | idem | `: PropertyType = Property` |
| `RuleEnforcement` (SOF) | idem | `: PropertyType = Property` |

Les deux concepts SOF déclarent `⊏ₑ AggregateQualification` ; leur corps nomme donc l'ancêtre partagé
`Property`, ce qui est exactement le comportement attendu de `GetApex` sous ADR-2a. Et
`AggregateQualification` est maintenant déclaré dans **le même espace que `Property`** (`PropertyType`),
donc comme un frère d'espace — le créneau « powertype de domaine » d'ADR-8b.

---

## 3. Deux corps de la branche *category* reviennent en arrière — et c'est une correction

```diff
-AssetCategory u = ModelCategorizationBlock (lsuc  u)
+AssetCategory u = ConceptCategory u
-AssetCategoryFamily u = ModelCategorizationBlock (lsuc (lsuc  u))
+AssetCategoryFamily u = CategorizationFamily u
```

Ce sont deux des 11 corps que la correction de `GetApex` (`2c46a28`) avait changés. Ils retrouvent leur
valeur antérieure. **Ce n'est pas une régression :** les deux parents déclarés sont définitionnellement
le même type.

```
ModelCategorizationBlock (lsuc u) = MixedOrderEntity (lsuc u) = Entity (lsuc u) = Set (lsuc u)
ConceptCategory u                 = ClassOfEntity u           = ClassOfElement u = Set (lsuc u)
```

Les deux témoins `⊏⋆ₑ` de `AssetCategory` sont intacts : le concept déclare toujours les deux parents.
Seul le choix du générateur a changé — et il a changé pour le meilleur, car il **résout un cas de
résidu** : `OperatingAssetCategory`, dont le corps est `ConceptCategory`, était hors de toute chaîne de
parent tant que `AssetCategory` pointait sur `ModelCategorizationBlock`. Toute la branche de
catégorisation est maintenant sur une seule chaîne d'alias.

---

## 4. Ce que cela révèle sur le critère d'ADR-2a : il est sous-déterminé pour l'héritage multiple

Le point précédent n'est pas un accident local. Mesure, sur les concepts qui déclarent **plusieurs**
parents structurels (`⊏ₑ`, `⊏⋆ₑ`, `⊏`, `⊏⋆`) :

| | `4faef24` | `6161d65` |
|---|---|---|
| concepts à ≥ 2 parents structurels déclarés | 40 | **42** |
| dont deux parents **définitionnellement égaux** (même racine, même niveau) | 28 | **30** |
| dont deux parents égaux **après un décalage de niveau** | 12 | 12 |
| dont les parents sont des types **réellement distincts** | **0** | **0** |

> **Aucun des 42 concepts à héritage multiple n'a deux parents que le typeur puisse distinguer.**

Exemples : `MeasureProperty` et `EnvironmentalProperty` déclarent `ConditionProperty` **et**
`ElementaryProperty`, qui sont le même type ; `Capability` et `Directive` déclarent `CompositeProperty`
**et** `AssetProperty`, même type ; `OrderedEntity` déclare désormais `OrderedElement` **et** `Entity`,
même type.

Conséquence pour ADR-2a : le critère candidat — *l'Apex est l'axe qui détermine le porteur* — ne peut
pas, **aujourd'hui**, départager les parents d'un concept à héritage multiple, puisqu'ils déterminent
tous le même porteur. Le choix d'Apex pour ces 42 concepts est une **décision ontologique**, pas un
calcul ; `GetApex` tranche, et rien dans Agda ne peut dire s'il a bien tranché. C'est une seconde
forme de sous-détermination, distincte de celle déjà consignée (169 concepts dont aucun sur-type
déclaré ne coïncide avec le porteur) : ici il y a bien des sur-types qui coïncident, mais **plusieurs**.

Elle se résorbera de la même façon : quand les `Char` existeront, deux parents de même porteur auront
des caractéristiques différentes, et le choix deviendra observable.

**Table de dichotomie, à méthode constante** (`scripts/apex-dichotomy.py`, 304 noms distincts) :

| Le corps nomme… | `4faef24` | `6161d65` |
|---|---|---|
| un **parent déclaré** (ce parent change le porteur) | 124 | 124 |
| un **ancêtre partagé** par tous les parents | 145 | **146** |
| ni l'un ni l'autre (résidu) | 8 | **7** |

---

## 5. Résidu : 7 corps hors de toute chaîne de parent

`OperatingAssetCategory` est résolu (§3). Aucun nouveau cas. Il reste :

| Concept | Corps | Parent(s) déclaré(s) | Famille |
|---|---|---|---|
| `BoundedMember` | `AggregateMember` | `AggregateBlock` | divergent |
| `GovernancePropertyType` | `MixedOrderEntity` | `PropertyType` | divergent |
| `Library` | `MixedOrderEntity` | `ModelPackage` | divergent |
| `ReferenceDictionary` | `MixedOrderEntity` | `ModelPackage` | divergent |
| `PolicyCategory` | `PropertyType` | `AssetPropertyType`, `ConceptCategory` | divergent |
| `InitiativeSubject` | `holonymyRelation` | `UnboundedMember` | porteur = relation |
| `SubjectOperatingAsset` | `HolonymyRelation` | `InitiativeSubject` | porteur = relation |

`ClassOfEntity` et les trois cas empoisonnés par `Unknown` ne figurent plus dans cette liste parce que
`scripts/apex-dichotomy.py` indexe par nom Agda (304 noms pour 316 définitions) ; ils restent tels
quels dans le corpus.

---

## 6. Inchangé

- **Forme des concepts :** 316 concepts, 239 modules, **314 alias / 2 `set`**. Toujours **aucun
  raffinement, aucun `Σ`, aucune caractéristique.** Les classes d'effondrement sont identiques, la plus
  grosse comptant toujours **166 concepts** définitionnellement égaux à `Element lzero`.
- **Témoins :** 646 au total, 417 dégénérés, 188 postulés, 124 `== porteur`. Les quatre mouvements du
  §1 et du §2 se compensent exactement.
- **Les trois bugs amont sont intacts :**
  - `cd90d8756ae17cc9:33` — `ConceptClassPartition : ∀ (u : Level) → Set (lsuc³ u)` alors que
    `EnumeratedFamily u` habite `Set (lsuc⁴ u)` ;
  - `f69619236a0f8dcd:18` — `open import …220d23706ad71311 public -- CategorizationFamily`, alors que
    ce module déclare `CategorizationSchema` ;
  - `SysFEAT/SOF/5d5461906ae84234.agda:21` et `855a946b6ae392c1.agda:21` — `= Unknown`, nom défini
    nulle part.
- **Anomalies :** 12 concepts définis dans deux modules, 2 concepts dont le type déclaré porte leur
  propre nom (`ActiveParticipant`, `AgentPart`).

---

## 7. Type-check : aucune régression

`scripts/check.sh --each --scope=UpperOntology` sur `6161d65` :

```
-- passed: 65   failed: 4   pending: 0   skipped: 12
```

Chiffres **identiques** à la base `0e2e662`, et les 4 échecs se réduisent aux deux bugs amont déjà
connus, à aucun autre :

| Module en échec | Cause racine |
|---|---|
| `cd90d8756ae17cc9` | `cd90d8756ae17cc9.agda:33` — `[UnequalSorts]` |
| `37a0462f6aea4c24` | idem, par import |
| `7d356ce368f37746` | idem, par import |
| `f69619236a0f8dcd` | `f69619236a0f8dcd.agda:24` — `[NotInScope]`, conséquence de l'import erroné ligne 18 |

**Les corrections de `6161d65` n'introduisent aucune erreur de typage.** Les trois nouveaux témoins de
la tour *ordered* type-checkent : `OrderedElement`, `ClassOfOrderedElement` et `OrderedMetaClass` sont
bien déclarés (`526b6bd869de64e4`, `62a273946ace10c3`, `d9cce4e96937128c`), et
`powerInstanceOfEntity-fromCoercion` était déjà employé dans cinq autres modules.
