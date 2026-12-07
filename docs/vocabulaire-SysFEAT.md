# Table de vocabulaire SysFEAT

Réconcilie le noyau `Patterns/Keyword.agda`, le substrat d'UpperOntology et les décisions ADR-1 à 7.

**Deux statuts, à ne pas confondre :**

- **ACTÉ** — découle d'une décision ADR validée.
- **PROPOSÉ** — ma proposition, en attente de validation. Rien n'est figé.

Référence : `docs/ADR-001-option-B.md`. Mesures reproductibles par `scripts/gates.sh`,
`scripts/inventory.sh`, `scripts/safe-audit.py`.

---

## 1. Règles générales

| Règle | Statut | Détail |
|---|---|---|
| **Concepts en majuscule** | ACTÉ (usage du corpus, régulier) | `Entity`, `ClassOfEntity`, `MetaClass`, `Individual`, `Category` |
| **Linkages et relations en minuscule** | ACTÉ (usage du corpus, régulier) | `polyInstanceOf`, `aspectOfEntity`, `orderedRelation`, `referenceRelation` |
| **Opérateurs symboliques** pour les prédicats | ACTÉ | `⊏ₑ`, `∷ₚₑ`, … ; seuls les *helpers* sont symbol-free |
| **Témoins symbol-free** | ACTÉ (convention du 2026-08-20) | `<LinkageName>[-identity\|-transitive\|-fromCoercion\|-fromExtensionMap]` |
| Préfixe `degenerate…` | ACTÉ | témoin `liftLinkage`, habité pour n'importe quels points extrêmes |

---

## 2. Le basculement Apex / Keyword — **ACTÉ**

C'est le changement le plus structurant de cette table.

> `Apex —instanceOfKeyword→ Keyword` : un **Keyword** est l'*ApexType*, pas le porteur.

Le record que le noyau nomme aujourd'hui `Keyword` porte en réalité `K` et `reflect`, donc **le côté
Apex**. Il doit céder le nom.

| Aujourd'hui | Après | Rôle |
|---|---|---|
| `record Keyword` | **`record Apex`** | le porteur et sa réflexion |
| champ `K` | **`carrier`** *(PROPOSÉ)* | la famille `(u : Level) → ClassOfEntity u` |
| dérivé `PT` | **`Keyword`** | l'ApexType : le vocabulaire réservé du DSL |

Motif : « Apex » a déjà un emploi structural précis (`Refinement apex`, `toApex` — *l'Apex est le
porteur*). Libérer `Keyword` pour l'ApexType sépare les deux rôles et aligne SysFEAT sur l'usage
KerML, où *keyword* désigne le vocabulaire réservé du langage.

**Critère d'appartenance** — ACTÉ (ADR-2a) : *un concept est un Keyword si et seulement si le DSL
permet d'y déclarer directement*, c'est-à-dire s'il possède un espace de déclaration.
`Person` et `SocialGroup` sont des Keywords ; `HumanAgent` ne l'est pas — on ne déclare jamais
« un HumanAgent ».

**Piste ouverte** *(HYPOTHÈSE, non testée)* : un Keyword serait un classifieur qui **fournit un
principe d'identité**. Cohérent avec UFO (où `HumanAgent`, agrégeant `Person` et `SocialGroup` qui
ont des identités distinctes, est exactement une *Category* non-sortale) mais vérifié sur ce seul
exemple. Falsifiable : un Keyword sans identité, ou un non-Keyword en fournissant une, la brise.

---

## 3. La tour réflexive — **ACTÉ (ADR-1)**

Les huit mots-clés structurels gardent l'égalité définitionnelle `=`.

| Concept | Module | Signature |
|---|---|---|
| `Element` | `23d5249e68510ff9:28` | `(u : Level) → Set (lsuc u)` |
| `ClassOfElement` | `23d5249e68510ff9:33` | `(u : Level) → Element (lsuc (lsuc u))` |
| `Entity` | `e8b2f7c7673d36d1:24` | `(u : Level) → Set (lsuc u)` |
| `ClassOfEntity` | `20702bc568e969f4:25` | `(u : Level) → Set (lsuc (lsuc u))` |
| `MetaClass` | `e27801e868f17024:29` | `(u : Level) → Set (lsuc (lsuc (lsuc u)))` |
| `FirstOrderClass` | `c463c6106aa23c35:23` | `SecondOrderClass` |
| `SecondOrderClass` | `a599a7e46aa370fb:35` | `ThirdOrderClass` |
| `ThirdOrderClass` | `05e6065d6aa42f5f:25` | `Set (lsuc (lsuc (lsuc (lsuc lzero))))` |

Propriété vérifiée par `refl` : `ClassOfElement u ≡ Element (lsuc u)` et
`ClassOfEntity u ≡ Entity (lsuc u)`. La tour du substrat **est** un pur décalage de niveau — c'est ce
qui la rend réflexive, et c'est voulu.

**Discipline de niveau** — ACTÉ (ADR-1, second amendement) :

| Terme | Sens | Signature typique |
|---|---|---|
| **Ordered** | **préserve** le niveau | `∀ {u} → … u … u` |
| **Mixed-Order** | **traverse** les niveaux | `∀ {u v} → … u … v` |

À ne pas confondre avec l'axe **ancré / quantifié** (ADR-8), qui oppose la tour terminale d'ordre
fixe à la famille générative. Les deux axes sont indépendants.

---

## 4. Sous-typage — **ACTÉ (ADR-4)**

| Opérateur | Rôle | Sites UO | Linkage |
|---|---|---|---|
| `⊏ₑ` | entre classes de **même type**, même univers — indexé par le Keyword racine (ADR-2c) | — | `subTypeOfEntity` |
| `⊏ₐₑ` | **aspect** : ordered → mixed-order | 17 | `aspectOfEntity` |
| `⊏⋆ₑ` | franchit la frontière Mixed-Order → tour réflexive | 10 | `polySubTypeOfEntity` |
| `⊏ₘₑ` | **réaffecté** : entre mixed-order entities | 14 | *(à nommer)* |
| `⊏↑ₑ` | **nouveau** : powertype réflexif, **montant uniquement** | 8 | *(à nommer)* |
| `⊏ₘ` | niveau Element — conservé au substrat (ADR-5c) | 8 | `metaSubTypeOf` |

**Notation A** — `ₘ` dénote *mixed-order* ; `↑` inscrit l'orientation dans le symbole. `ᵣ` est écarté :
il désigne déjà le *domaine relation* dans `⊏⋆ᵣ`.

⚠️ **Deux LinkageNames restent à fixer**, puisque `metaSubTypeOfEntity` se libère et que l'arête
réflexive en demande un. *(PROPOSÉ)* : `mixedOrderSubTypeOfEntity` pour `⊏ₘₑ`,
`reflexiveSubTypeOfEntity` pour `⊏↑ₑ`. Ces noms commandent ceux des témoins
(`…-fromCoercion`, `…-transitive`).

---

## 5. Instanciation — la grille

**Partition 1 — ACTÉ** : `directInstanceOf` (déclaratif) / `indirectInstanceOf` (dérivé par
composition).

**Partition 2, sur les directs — ACTÉ** : `instanceOfPowerType` / `instanceOfType`.

**Partition Keyword, sur les directs — ACTÉ** : `instanceOfKeyword` / `instanceOfNonKeyword`.

Le croisement donne quatre cellules :

| | Keyword | non-Keyword |
|---|---|---|
| **powerType** | `instanceOfKeywordPowerType` | `instanceOfNonKeywordPowerType` |
| **type** | `instanceOfKeywordType` | `instanceOfCategory` |

plus une restriction : `instanceOfReflexivePowerType ⊏ instanceOfKeywordPowerType`. La réflexivité
qualifie la **cible**, elle n'est pas une cellule : tout powertype réflexif est un Keyword, l'inverse
est faux (8 arêtes réflexives pour 10 powertypes mesurés).

**`instanceOfCategory`** — ACTÉ. Irrégulier au regard du schéma (`instanceOfNonKeywordType` serait
le pendant mécanique) mais retenu parce que *Category* est un terme reçu dans ce sens. **La
définition doit être celle de SysFEAT** — « classifieur hors vocabulaire du langage » — en citant
UFO comme parenté, non comme source : UFO définit *Category* par l'**identité** (non-sortal),
SysFEAT par la **déclarabilité**. Les deux corrèlent sans coïncider.

### Opérateurs existants

| Opérateur | Signature | Discipline |
|---|---|---|
| `∷⋆` | `∀ {u v} (e : Element u) (c : ClassOfElement v)` | mixed-order — la racine abstraite |
| `∷` | `∀ {u} (e : Element u) (c : ClassOfElement u)` | ordered |
| `∷ₚ` | `(c : ClassOfElement u) (p : ClassOfElement (lsuc u))` | **exactement +1** |
| `∷ₑ`, `∷ₚₑ` | idem au niveau Entity | |
| `∷ᵣ`, `∷ᵣ⋆`, `∷ᵣₚ` | relations | |

### Lois de composition — pour `indirectInstanceOf`

| Loi | État |
|---|---|
| `powertype-closure` : `c ∷ₚ p → s ⊏ c → s ∷ p` | **existe, prouvée, fidèle** (`20702b2568e9694d:204`) |
| `x ∷ c → c ⊏ d → x ∷ d` | **manquante** — dérivable, à écrire comme théorème |

Vérification des niveaux : côté sous-typage tout reste en `u` ; côté powertype la conclusion vit en
`lsuc u`, sans saut au-delà du `+1` que le powertype porte déjà. **La composition n'est jamais plus
traversante que ses composants.**

---

## 6. Relations — **ACTÉ (ADR-3)**

| Nom | Axe | Porteur |
|---|---|---|
| `referenceRelation` | structurel | `Linkage (Entity u) (Entity v)` |
| `nestingRelation` | structurel — **porte l'Apex** | `Linkage (LexicalScope u) (Entity v)` |
| `holonymyRelation`, `meronymyRelation` | sémantique — **mixins** | `Linkage FirstOrderEntity FirstOrderEntity` |
| `orderedRelation` | niveau — préserve | `∀ {u} → Linkage (OrderedEntity u) (OrderedEntity u)` |
| `mixedOrderRelation` | niveau — traverse | `∀ {u v} → Linkage (Entity u) (Entity v)` |

Critère d'Apex *(CANDIDAT, à éprouver en T3/T5)* : l'axe qui **détermine le porteur** fournit
l'Apex ; ceux qui le laissent inchangé sont des mixins. ⚠️ Prospectif : aujourd'hui
`LexicalScope u = MixedOrderEntity u = Entity u`, donc les deux porteurs sont **le même type**. Le
critère ne devient testable qu'après ADR-1.

---

## 7. Champs de records du noyau

| Aujourd'hui | Proposé | Motif |
|---|---|---|
| `record Keyword` | `record Apex` | ACTÉ — voir §2 |
| ├ `name` | `label` *(PROPOSÉ)* | `name` est aussi un champ de `Refinement` ; `label` suit `make_Relation` |
| ├ `K` | `carrier` *(PROPOSÉ)* | « K » n'évoque rien ; `toApex` parle déjà de porteur |
| └ `reflect` | `reflect` | ACTÉ — nom juste, conservé |
| `PT` | `Keyword` | ACTÉ — §2 |
| `isPowerType` | `isPowerType` | conservé |
| `isReflexive` | `isReflexive` | conservé |
| `reflexiveEdge` | `reflexiveEdge` | conservé — aligné sur `⊏↑ₑ` |
| `selfInstance` | `selfInstance` | conservé |
| `Declaration` / `asDeclaration` | conservés | cohérents avec le vocabulaire déclaratif |
| `declared-isInstance` | conservé | respecte la convention symbol-free |
| `record Refinement` | `record Refinement` | conservé |
| ├ `Char` | `characteristic` *(PROPOSÉ)* | abréviation opaque pour le lecteur du DSL |
| ├ `Kr` | `refinedCarrier` *(PROPOSÉ)* | idem |
| ├ `toApex` | `toApex` | conservé |
| └ `lift⊏` | `liftDeclaration` *(PROPOSÉ)* | mêle symbole et mot ; la convention veut symbol-free |

⚠️ **Prérequis P0.c** : `Refinement` doit porter sur un **porteur** et non sur un `Apex`, faute de
quoi un raffinement non promu ne peut être raffiné — et la chaîne `AgentType → HumanAgent → Person`
reste inexprimable.

### Macro de déclaration — *(PROPOSÉ, testé)*

```agda
declare_⊏_⟨_⟩_ :
    (label : String) (apex : Apex) (char : ∀ {u} → carrier apex u → Set u)
  → ReflectObligation apex label char → Apex
```

Usage, un seul nom par concept :

```agda
BoundedIndividual = declare "Bounded Individual" ⊏ Individual ⟨ IsBounded ⟩ reflect-Bounded
```

---

## 8. Étiquettes de postulats — **ACTÉ (ADR-6)**

`[CHAR]` caractéristique · `[REFLECT]` obligation de réflexion · `[RELSUB]` sous-typage de relation
non dérivable · `[LEGACY]` dette.

Une **déclaration par étiquette**, donc un bloc `postulate` par déclaration. 13 blocs sur 50 sont à
scinder. `[LEGACY]` garde un budget propre, à 0, surveillé par la porte 4b.

---

## 9. Supprimés — **ACTÉ (ADR-5)**

| Nom | Motif |
|---|---|
| `trivialPolySubTypeOf`, `trivialPolyInstanceOf`, `trivialSubTypeOf`, `trivialMetaSubTypeOf`, `trivialMetaInstanceOf`, `liftLinkage` | transitent par `SysFEAT/Model/Trivial.agda`, **sas temporaire**, puis disparaissent. 47 sites en UO. |
| `∷ₘ`, `metaInstanceOf` | dégénérés — `selfAny : T ∷ₘ T` vaut pour toute classe |
| `ClassOfElement-isInstanceOf-itself` | idem |
| `polySubTypeOf-identity` | 63 sites UO, 1505 dépôt — interdit par l'invariant 2 |

**Survivant renommé** : `ClassOfElement-isInstanceOf-ClassOfElementAbove` prend une terminologie
**« reflexive »**. ⚠️ Cela **inverse** la convention ratifiée du 2026-08-20, qui réservait
« reflexive » à l'auto-instanciation — laquelle est précisément supprimée. Consigné dans l'ADR et
dans la mémoire projet.

---

## 10. Mise à jour contre `main` 7ddd42b — 2026-11-07

55 commits amont depuis la rédaction. UpperOntology passe de **67 à 78 modules**.

### Mesures : avant / après

| | baseline | 2026-11-07 | |
|---|---|---|---|
| modules UO | 67 | **78** | +11 |
| blocs `postulate` | 50 | 50 | inchangé, **toujours 0 étiqueté** |
| `polySubTypeOf-identity` | 63 | **69** | +6 |
| `trivial*` | 54 | **58** | +4 |
| `∷ₚₑ` | 17 | **23** | +6 |
| `⊏ₘₑ` | 17 | **7** | **−10** |
| `⊏ₐₑ` | 17 | 19 | +2 |
| `⊏⋆ₑ` | 31 | 35 | +4 |
| `make_*` | 113 | 116 | +3 |

La chute de `⊏ₘₑ` de 17 à 7 confirme que la correction de l'usage excessif du powertype réflexif —
le point du PS d'ADR-4 — est largement faite en amont.

### Ce qui ne bouge pas : les décisions tiennent

Vérifié sur la nouvelle version :

- Les signatures des opérateurs sont **inchangées**. `_⊏ₑ_ : ∀ {u} (c1 c2 : ClassOfEntity u)` ne
  contraint toujours que l'univers → **ADR-2c reste nécessaire**. `⊏⋆ₑ` et `⊏ₘₑ` ont toujours le
  même type → **ADR-4 reste nécessaire**.
- **L'effondrement est intact.** Les 7 tests `MustFail` type-checkent toujours : aucun des 55
  commits n'a touché aux effondrements extensionnel, relationnel, ni aux témoins triviaux.
- `trivial*` et `polySubTypeOf-identity` ont **augmenté** → ADR-5a et la porte 2 sont plus loin du
  vert qu'au départ.

### Ce qui change

1. ~~**La tour compte neuf mots-clés**~~ — **corrigé le 2026-11-08 : la tour revient à huit.**
   `FourthOrderClass` est retiré (ADR-1, troisième amendement) : les classes d'ordre sont
   `MetaClass` instanciée à des niveaux successifs, et `MetaClass` — famille quantifiée `∀ u`, sans
   sommet à nommer — est l'ancre. `FixedOrderClass` / `VariableOrderClass` ne sont **pas** à
   introduire : la distinction est portée par la forme (famille quantifiée / instance ancrée) et
   vérifiée par le typeur.
2. **Nouveaux concepts à placer** : ~~`FamilyMetaClass` est un troisième alias définitionnellement
   vide de `MetaClass`~~ — **corrigé le 2026-11-26 sur `0e2e662`** : le module est renommé
   (`8d1fdcc56ae832d2` → `7e34d3b16af13983`) et son corps a changé —

   ```agda
   FamilyMetaClass : (u : Level) → MetaClass (lsuc (lsuc u))
   FamilyMetaClass u = MetaClass (lsuc u)      -- et non MetaClass u
   ```

   Ce n'est donc plus une identité mais un **décalage de niveau**. Il reste un alias sans contenu
   distinguant, mais il n'est pas interchangeable avec `MetaClass` : à traiter comme un cran de la
   tour, pas comme un doublon. `ConceptDomain`, `ConceptDomainMap`, `FamilyOfClass` hors UO.
3. **Un bug amont bloque 3 modules** : `342f43ae66156429.agda:36` appelle `make_classOfMeronymy`,
   non défini — seuls `make_classOfMeronymyRelation` et `make_classOfMeronymySpecialization`
   existent. Le fichier est identique à `main`. Corrigé d'un mot, UpperOntology passe à **78/78**.

### Correction à porter au harnais

`scripts/safe-audit.py` classe un module « corrigeable » dès que sa clôture d'imports ne contient
aucun postulat. **C'est nécessaire mais pas suffisant** : `--safe` est co-infectif, donc chaque
module importé doit *lui-même déclarer* `--safe`. Cinq des onze modules passés en `--safe` ont dû
être rétablis après le merge. L'audit doit vérifier le drapeau, pas seulement l'absence de postulat.
