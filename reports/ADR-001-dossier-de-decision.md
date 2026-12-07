# Dossier de décision pour l'ADR-001 (Option B)

Entrée pour la session P0.b (projet claude.ai « SysFEAT Ontology »). **Ce document ne décide rien** :
il fournit, pour chacune des huit décisions du prompt P0.b, les faits mesurés sur le dépôt, les
options et leur coût. Toutes les affirmations sont vérifiables avec le harnais P0.a.

- Branche `optionB-p0a` au commit `effb5e7`, après le merge `4bb69d4` (« Merge branch 'main' into
  optionB-p0a », qui apporte la PR #50 « Fix top level manual modules »).
- **Périmètre : UpperOntology** (67 modules), conformément à la décision d'accélérer sur UO et de
  laisser SOF de côté. Les chiffres SOF/EA sont dans `reports/inventory-baseline.csv`.
- Reproduction : `scripts/gates.sh --scope UpperOntology --list`,
  `scripts/inventory.sh --scope UpperOntology`, `py scripts/safe-audit.py --scope UpperOntology`.

---

## Le motif généré canonique

Tout le dossier tourne autour d'un seul patron, ici `Individual`
(`SysFEAT/UpperOntology/4df9512266826e23.agda:24`) — représentatif de la quasi-totalité des concepts :

```agda
Individual : ClassOfIndividual
Individual = FirstOrderEntity                    -- (a) alias : aucun contenu propre

st-4df95…-5425a… : Individual ⊏ₑ FirstOrderEntity
st-4df95…-5425a… = polySubTypeOf-identity        -- (b) témoin dégénéré

postulate -- Individual is PowerInstanceOf Class of Individual
  87c18c55…  : Individual ∷ₚₑ ClassOfIndividual  -- (c) postulat non étiqueté
postulate -- ClassOfIndividual is ReflexivePowerType
  41906db9…  : ClassOfIndividual ⊏ₘₑ Individual  -- (d) arête DESCENDANTE
```

Quatre décisions sont contenues dans ces onze lignes : (a) → ADR-8, (b) → ADR-4, (c) → ADR-6,
(d) → ADR-4 / invariant 4. Un ADR qui tranche ce patron tranche l'essentiel du corpus.

---

## ADR-1 — Frontière identité / raffinement

### Faits

Les définitions de la tour réflexive, toutes dans UpperOntology :

| Concept | Module | Signature |
|---|---|---|
| `Element` | `23d5249e68510ff9:28` | `(u : Level) → Set (lsuc u)` |
| `ClassOfElement` | `23d5249e68510ff9:33` | `(u : Level) → Element (lsuc (lsuc u))` |
| `ClassOfEntity` | `20702bc568e969f4:25` | `(u : Level) → Set (lsuc (lsuc u))` |
| `MetaClass` | `e27801e868f17024:29` | `(u : Level) → Set (lsuc (lsuc (lsuc u)))` |
| `ThirdOrderClass` | `05e6065d6aa42f5f:25` | `Set (lsuc (lsuc (lsuc (lsuc lzero))))` |
| `SecondOrderClass` | `a599a7e46aa370fb:35` | `ThirdOrderClass` |
| `FirstOrderClass` | `c463c6106aa23c35:23` | `SecondOrderClass` |

`Entity` est défini dans `e8b2f7c7673d36d1`. **`Element` et `ClassOfElement` sont définis DEUX
fois**, à l'identique, dans `23d5249e68510ff9` et `0eb93b276855b2c1` (lignes 28 et 33 des deux
fichiers) — voir ADR-5.

Sur Ordered / Mixed-Order, les quatre définitions sont **définitionnellement vides** :

```
0dd6b365690d316b:26   OrderedEntity     u = Entity u
6ef572f868f1366f:42   MixedOrderEntity  u = Entity u
526b6bd869de64e4:20   OrderedElement    u = Element u
526b679569de63eb:21   MixedOrderElement u = Element u
```

La partition Ordered / Mixed-Order ne distingue donc **rien** aujourd'hui : les quatre concepts sont
des alias. C'est la confirmation directe de la conséquence C6 du plan.

### Ce que cela implique

La recommandation du plan — discipline de niveau plutôt que caractéristique — est la seule qui
change quelque chose : en faire une `Char` demanderait d'inventer un contenu qui n'existe nulle part
dans le corpus, alors que la discipline de niveau (famille ancrée `K lzero` vs famille quantifiée
`∀ u`) est déjà **implicitement** ce que le code fait. Les témoins `∀ {u} → … ∷ₚₑ …` relevés en
ADR-4 sont exactement les familles quantifiées.

**Question à trancher :** la liste exacte des mots-clés structurels gardant `=`. Les sept lignes du
tableau ci-dessus, plus `Entity`, en sont les candidates naturelles ; `OrderedEntity`,
`MixedOrderEntity`, `OrderedElement`, `MixedOrderElement` n'en font pas partie si l'on retient la
discipline de niveau.

---

## ADR-2 — Parents secondaires et aspects

### Faits

`⊏ₐₑ` et `⊏ₑ` ne sont **pas** définis sur la même Linkage, contrairement à ce que suggère le prompt :

```
20702bc568e969f4:158   _⊏ₑ_  : ∀ {u}   (c1 c2 : ClassOfEntity u) → …
                       c1 ⊏ₑ c2 = c1 —⟨ subTypeOfEntity ⟩→ c2

7d35645c68f37329:55    _⊏ₐₑ_ : ∀ {u v} (c1 : ClassOfOrderedEntity u) (c2 : ClassOfMixedOrderEntity v) → …
                       _⊏ₐₑ_ c1 c2 = c1 —⟨ aspectOfEntity ⟩→ c2
```

et il existe une preuve que l'une raffine l'autre :
`7d35645c68f37329:58  da2b741c69d78c55 : aspectOfEntity ⊏⋆ᵣ polySubTypeOfEntity`.

La distinction est donc **réelle au niveau Linkage** (`aspectOfEntity` ≠ `subTypeOfEntity`) mais
**vide au niveau des types** : les indices `ClassOfOrderedEntity u` et `ClassOfMixedOrderEntity v`
se réduisent tous deux à `ClassOfEntity` par ADR-1. `⊏ₐₑ` est de surcroît **inter-niveaux** (`u`, `v`
indépendants) là où `⊏ₑ` est de même niveau.

Volume : **17 occurrences de `⊏ₐₑ` en UO** (78 sur UO + SOF, contre 79 annoncés en C4 du plan).

### Décision d'intention (Antoine, tranchée)

Les deux opérateurs **sont et restent distincts**, et la lecture ci-dessus est confirmée :

- **`⊏ₐₑ`** est le sous-typage entre une *ordered entity* et une *mixed-ordered entity*, ces
  dernières étant considérées comme des **aspects** — d'où le nom `aspectOfEntity`.
- **`⊏ₑ`** est le sous-typage entre deux **classes d'entités du même univers**, et plus fortement il
  *devrait* relier des **classes de même type**.

### Ce qui reste à trancher

L'intention sur `⊏ₑ` — « classes de même type » — est **plus forte que ce que sa signature impose
aujourd'hui** :

```agda
_⊏ₑ_ : ∀ {u} (c1 c2 : ClassOfEntity u) → …
```

Cette signature contraint le même univers `u`, mais **pas** le même type : `c1` et `c2` sont deux
`ClassOfEntity u` quelconques. L'ADR doit donc dire si cette contrainte supplémentaire doit être
portée par le **type** (et laquelle : même Apex ? même mot-clé racine ?) ou rester une **convention
d'usage** non vérifiée par Agda. C'est la seule question ouverte d'ADR-2, et elle conditionne la
forme des témoins que T2 produira.

Par ailleurs, la distinction `⊏ₐₑ` / `⊏ₑ` étant actée, les indices `ClassOfOrderedEntity` et
`ClassOfMixedOrderEntity` doivent **redevenir distinguants** — ils sont aujourd'hui définitionnellement
égaux (ADR-1). La cohérence entre ADR-1 et ADR-2 est donc contrainte : si ADR-1 retient la discipline
de niveau, `⊏ₐₑ` doit relier une famille ancrée à une famille quantifiée.

---

## ADR-3 — Relations

### Faits

Les **113 appels `make_*`** de UpperOntology (359 sur UO + SOF, contre ≈360 annoncés en C2) se
répartissent ainsi :

| Constructeur | UO | | Constructeur | UO |
|---|---|---|---|---|
| `make_Relation` | 21 | | `make_metaRelation` | 5 |
| `make_Linkage` | 18 | | `make_instanceOf` | 5 |
| `make_subTypeOf` | 16 | | `make_holonymyRelation` | 5 |
| `make_upwardNestingRelation` | 10 | | `make_classOfHolonymy` | 5 |
| `make_classOfRelation` | 7 | | `make_meronymyRelation` | 4 |
| `make_nestingRelation` | 5 | | `make_classOfMeronymyRelation` | 4 |
| | | | 4 × `*Specialization` | 8 |

Les trois constructeurs explicitement visés par le prompt pèsent **20 appels en UO**
(`upwardNesting` 10, `nesting` 5, `holonymy` 5). Les powertypes de relations (`classOfHolonymy`,
`classOfMeronymy*`, `classOf*Specialization`) en pèsent **13**.

La faisabilité du passage « sur racine » est déjà **démontrée et vérifiée** : `SysFEAT/Test/RelAlong.agda`
type-checke et contient la forme canonique de l'extension map, avec implicites explicités :

```agda
extMap (x , (y , h)) = (rootA x , (rootA y , h))
agentPart⊏rootRel = polySubTypeOfRel-fromExtensionMap {subRel = t1} {superRel = t2} extMap
```

### Ce que cela implique

Le report éventuel des powertypes de relations à une phase ultérieure isolerait **13 appels sur 113**
en UO — c'est une découpe nette, qui laisse les 20 appels de nesting/holonymy dans le périmètre du
noyau.

---

## ADR-4 — Prédicats de sous-typage conservés

### Faits

Les six opérateurs et leurs modules de définition :

| Opérateur | Module | Portée | Occurrences UO |
|---|---|---|---|
| `_⊏ₑ_` | `20702bc568e969f4:158` | même niveau | — |
| `_⊏⋆ₑ_` | `20702bc568e969f4:136` | inter-niveaux | 31 |
| `_⊏ₘₑ_` | `20702bc568e969f4:178` | inter-niveaux | 17 |
| `_⊏ₐₑ_` | `7d35645c68f37329:55` | inter-niveaux | 17 |
| `_∷ₚₑ_` | `e8b2f7c7673d36d1:179` | inter-niveaux | 17 |
| `_⊏ₘ_` | `20702b2568e9694d:58` | niveau Element | 8 |

**Les 10 sites d'usage de `⊏ₘₑ`** (hors module de définition) se partagent en deux familles nettes :

*Huit arêtes DESCENDANTES* `ClassOfX ⊏ₘₑ X`, toutes postulées, toutes produites par le générateur —
c'est le patron (d) ci-dessus :

```
28f07b2354be0d69:43  ClassOfBoundedIndividual        ⊏ₘₑ BoundedIndividual
3492c53e619642ed:41  ClassOfClassOfBoundedIndividual ⊏ₘₑ ClassOfBoundedIndividual
3aca52346aa6418d:31  ClassOfAbstractEntity           ⊏ₘₑ AbstractEntity
3aca55ee6aa645c2:31  ClassOfClassOfAbstractEntity    ⊏ₘₑ ClassOfAbstractEntity
4df9512266826e23:34  ClassOfIndividual               ⊏ₘₑ Individual
6aa8cbcb65b32971:35  ClassOfClassOfIndividual        ⊏ₘₑ ClassOfIndividual
746ac18368905aa2:47  PropertyType                    ⊏ₘₑ Property
267b6a126675a0b9:36  TemporalBoundingType            ⊏ₘₑ TemporalBounding
```

*Deux témoins NON-powertype*, quantifiés sur le niveau et de même niveau — ce sont les
« `⊏ₘₑ` à reclasser » du prompt :

```
06710aeb68ed2d29:21  ∀ {u} → MetaFamilyOfClass u ⊏ₘₑ MixedOrderMetaClass u
8d1cf23968f75847:21  ∀ {u} → MetaClassPartition u ⊏ₘₑ MetaFamilyOfClass u
```

**Les 13 sites d'usage de `∷ₚₑ`** se partagent de même : **dix** `X ∷ₚₑ ClassOfX` ancrés (le pendant
montant de (d)), et **trois** quantifiés `∀ {u}` — `OrderedEntity` (`0dd6b365690d316b:33`),
`ClassOfMixedOrderEntity` (`308c3b3868e9141e:29`) et `ClassOfOrderedEntity` (`7d35645c68f37329:33`).

L'effondrement relationnel est **prouvé, pas conjecturé** :
`SysFEAT/Test/MustFail/RelationalCollapse.agda` type-checke aujourd'hui, c'est-à-dire que
`(c ⊏⋆ₑ d) ≡ (c ⊏ₘₑ d)` est vrai par `refl`. `⊏⋆ₑ` et `⊏ₘₑ` sont **indiscernables**.

### Ce que cela implique

La proposition du prompt (garder `⊏ₑ`, `⊏ₐₑ`, `reflexiveEdge` ; supprimer `⊏⋆ₑ`, `⊏ₘₑ`, `∷ₚₑ`,
`powerInstanceOfEntity`) est cohérente avec les mesures. Le coût en UO est borné et connu :
**8 arêtes descendantes `⊏ₘₑ` et 10 témoins `∷ₚₑ` ancrés** à convertir en `reflexiveEdge` montant,
plus **5 témoins quantifiés à reclasser** (2 en `⊏ₘₑ`, 3 en `∷ₚₑ`). Les « 4 `⊏ₘₑ` non-powertype »
du plan correspondent, en UO seul, à 2 sites ; les 2 autres sont vraisemblablement dans SOF.

---

## ADR-5 — Nettoyage du substrat

### Faits

**Le doublon `0eb93b276855b2c1` est écarté par décision** (Antoine) et figure désormais dans
`scripts/exclusions.txt`. Pour mémoire, l'état du code : le module porte l'en-tête « *This module
exists only for documentation purposes. The true definition of Linkage is included in the Element
module* » mais **définit toujours réellement** `Element` (ligne 28) et `ClassOfElement` (ligne 33),
à l'identique de `23d5249e68510ff9`, et `sysfeat-domain-ae26f9c25acd52d4` importe les deux modules
en `public`. Le point est clos pour l'ADR ; il ne reste qu'une note pour T1, qui devra décider si ce
module documentaire garde des définitions ou devient une pure réexportation.

**`trivial*` : 47 sites hors `SysFEAT/Model/`** en UO (`scripts/gates.sh --scope UpperOntology --list`).
Le dossier `SysFEAT/Model/` **n'existe pas encore**. La porte de fusion n° 2 est donc rouge à 47.

**Le postulat `OrderedElement` a disparu**, mais a été remplacé par un témoin trivial —
`526b6bd869de64e4:24` :

```agda
526b6bee69de6588 : ∀ {u} → (OrderedElement u) ⊏⋆ (Element u)
526b6bee69de6588 = trivialPolySubTypeOf
```

Le prompt P0.b parle encore du « postulat `OrderedElement` » : cette formulation est **périmée**
depuis la PR #50. La décision porte maintenant sur un `trivial*`, donc sur la quarantaine.

**Dégénérescences résiduelles** en UO : `∷ₘ` 6 occurrences, `⊏ₘ` 8 occurrences,
`ClassOfElement-isInstanceOf-itself` 2 occurrences. Le caractère dégénéré est **prouvé** :
`SysFEAT/Test/MustFail/SelfMetaInstance.agda` type-checke, donc `selfAny : T ∷ₘ T` vaut pour toute
classe.

---

## ADR-6 — Politique des postulats

### Faits

- **50 blocs `postulate` en UO, 0 étiqueté.** Aucune étiquette `[CHAR]`, `[REFLECT]`, `[RELSUB]` ou
  `[LEGACY]` n'existe nulle part dans le dépôt. La porte 4a est rouge à 50, la porte 4b (budget
  `[LEGACY]`) est verte à 0 — et c'est le seul point de départ propre du lot.
- **`--safe` : 34 modules `--safe`, 33 bloqués par un postulat dans leur clôture d'imports,
  0 violation** (`py scripts/safe-audit.py --scope UpperOntology`). Les 11 modules qui pouvaient
  basculer l'ont fait ; 34 + 33 = 67, la couverture est donc **maximale à structure constante**.
  Tout gain supplémentaire passe désormais par la suppression de postulats, donc par ADR-4 et ADR-6.

Point technique à ne pas manquer dans l'ADR : `--safe` est **transitif** en Agda. Un module sans
postulat ne peut pas porter `--safe` si un seul module de sa clôture d'imports en contient un.
L'invariant 8 de `CLAUDE.md` — « garder `--safe` sur tout module qui n'a pas de postulat » — n'est
donc pas applicable littéralement : il n'est satisfaisable que pour les 11 modules dont la clôture
entière est exempte de postulat. C'est pourquoi le harnais classe en trois catégories plutôt que
deux.

### Ce que cela implique

La recommandation du prompt (postulats étiquetés, `--safe` réservé au substrat et au noyau) est
cohérente avec le fait que 33 modules sur 67 sont structurellement hors d'atteinte de `--safe`.
L'alternative « paramètres de module, tout `--safe` » supprimerait cette contrainte mais imposerait
au générateur de propager les paramètres à travers les 176 arêtes d'import de UO.

---

## ADR-7 — Statut de Packaging

### Faits

Packaging est mentionné dans 5 modules UO, dont trois agrégateurs de domaine. Le plan laisse son
statut manuel/généré explicitement en suspens (« *Statut manuel ou généré de Packaging : à confirmer
dans l'ADR* »).

Fait exploitable : **aucun cycle d'import en UpperOntology** (67 modules, 176 arêtes). Les 14 cycles
du dépôt sont tous dans EA (11) et SOF (3). Classer Packaging en manuel ne crée donc aucune dette
structurelle côté UO.

---

## ADR-8 — Forme générée d'un concept ordinaire

### Faits

La forme actuelle est l'alias (a) du patron canonique : `Individual : ClassOfIndividual` suivi de
`Individual = FirstOrderEntity`. Le concept **n'a aucun contenu propre** — il est définitionnellement
égal à son parent.

Trois conséquences sont prouvées expérimentalement par la suite négative, qui **type-checke
intégralement aujourd'hui** (`scripts/check.sh --must-fail` → 5 PENDING) :

| Test | Ce qu'il établit |
|---|---|
| `ConceptIsBareSet.agda` | `BoundedIndividual ≡ Set` et `ClassOfBoundedIndividual ≡ Set₁` par `refl` |
| `ExtensionalCollapse.agda` | `IndividualState ≡ WholeLifeIndividual` par `refl` |
| `TrivialSubType.agda` | `trivialPolySubTypeOfEntity` relie deux concepts quelconques |

Volume du patron (b) : **63 occurrences de `polySubTypeOf-identity` en UO** (334 sur UO + SOF, contre
336 annoncés en C3 du plan ; 1505 sur tout le dépôt après le merge).

### Ce que cela implique

Le choix entre `X : PT K lzero` (terme, notation `∣ X ∣`) et la famille `(u : Level) → …` détermine
la forme des 63 témoins et des 17 paires powertype de UO. Les témoins quantifiés relevés en ADR-4
(`∀ {u} → …`) montrent que le corpus utilise **déjà les deux formes** : les concepts ordinaires sont
ancrés, les concepts structurels sont quantifiés. Un ADR-8 qui entérine cette dualité plutôt que de
choisir un camp unique serait le moins coûteux en réécriture — mais c'est précisément la question
qu'ADR-1 doit d'abord trancher.

---

## Désaccords avec les énoncés du prompt P0.b

Le prompt demande de signaler tout désaccord avant de conclure. Trois points ont été soulevés ;
deux sont tranchés, un reste ouvert.

1. **ADR-2** — « *ils ont aujourd'hui le même type de témoin* » : inexact, et **confirmé tranché**.
   `⊏ₐₑ` et `⊏ₑ` reposent sur deux Linkages distinctes (`aspectOfEntity` vs `subTypeOfEntity`),
   reliées par une preuve (`da2b741c69d78c55`), et les deux opérateurs restent distincts. Reste
   ouverte la seule question de la contrainte « classes de même type » sur `⊏ₑ`, que sa signature
   actuelle n'impose pas (voir ADR-2).

2. **ADR-5** — « *postulat `OrderedElement`* » : **périmé**. Depuis la PR #50, ce n'est plus un
   postulat mais un témoin `trivialPolySubTypeOf`. La décision relève de la quarantaine `trivial*`.

3. **ADR-5** — « *module dupliqué `0eb93b276855b2c1`* » : **clos par décision**, le module est
   écarté du périmètre. La duplication de `Element` / `ClassOfElement` reste présente dans le code
   et passe en note pour T1.

Enfin, un écart hors périmètre ADR mais à acter : `CLAUDE.md` et `00-plan-option-B.md` épinglent
cubical `af1f88a`, commit **inexistant en amont**. L'installation de référence est `5c1bccf5`, qui
fournit le `Lift` à niveau explicite requis (12 appels dans le corpus). Voir §7 de
`reports/P0a-session-report.md`.

---

## Portes de fusion — état de départ (UpperOntology)

`scripts/gates.sh --scope UpperOntology` :

| Porte | État | Reste à faire |
|---|---|---|
| 1 — le périmètre type-checke | **VERT** | — |
| 2 — `trivial*` hors `Model/` | ROUGE | 47 sites ; `SysFEAT/Model/` à créer |
| 3 — tests négatifs rejetés | ROUGE | 5 tests type-checkent encore (attendu jusqu'à fin T2) |
| 4a — postulats étiquetés | ROUGE | 50 blocs non étiquetés |
| 4b — budget `[LEGACY]` | **VERT** | 0, à ne jamais laisser croître |
| Inv. 8 — couverture `--safe` | **VERT** | 34 `--safe`, 33 bloqués par un postulat, 0 violation |
| 5 — revue d'Antoine | manuel | non automatisable |

Trois portes vertes sur cinq automatisables. Les trois rouges (2, 3, 4a) sont précisément le travail
de T1 et T2 : sortir les `trivial*`, faire échouer les tests d'effondrement, étiqueter les postulats.
