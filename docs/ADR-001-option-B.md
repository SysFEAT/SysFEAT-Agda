# ADR-001 — Migration SysFEAT vers l'option B (Σ-raffinement de l'Apex)

**Statut :** **complet** — les huit décisions sont arrêtées. Deux points restent ouverts et sont
nommés comme tels : ADR-6d (étiquetage des deux témoins de clôture) et ADR-8d (la qualification sous
`instanceOf`). Chaque décision a été validée par Antoine, une à la fois.
**Contexte :** `docs/00-plan-option-B.md`, `CLAUDE.md`.
**Faits mesurés :** `reports/ADR-001-dossier-de-decision.md` (ADR-1 à ADR-7) et
`reports/ADR-008-dossier-de-decision.md` (ADR-8), reproductibles avec le harnais P0.a
(`scripts/gates.sh`, `scripts/inventory.sh`, `scripts/safe-audit.py`, `scripts/import-cycles.py`,
`scripts/apex-census.py`).
**Périmètre de mesure :** ADR-1 à ADR-7 sur UpperOntology (67 modules) au commit `7f4a109`, puis
re-mesuré sur `0e2e662` (`reports/P0a-rebaseline-0e2e662.md`) ; ADR-8 sur UpperOntology + SOF
(316 concepts, 239 modules) au commit `4faef24`.

| Décision | Objet | Statut |
|---|---|---|
| ADR-1 | Frontière identité / raffinement | **Validée**, amendée en ADR-5, ADR-8 et le 2026-11-08 (ancre `MetaClass`) |
| ADR-2 | Parents secondaires et aspects | **Validée** (2a partiellement différée) |
| ADR-3 | Relations | **Validée** |
| ADR-4 | Prédicats de sous-typage conservés | **Validée** |
| ADR-5 | Nettoyage du substrat | **Validée** |
| ADR-6 | Politique des postulats | **Validée** (6d à confirmer) |
| ADR-7 | Statut de Packaging | **Validée** |
| ADR-8 | Forme générée d'un concept ordinaire | **Validée** (8d : qualification laissée ouverte) |

---

## ADR-1 — Frontière identité / raffinement

### Énoncé

Sous l'option B, tout concept doté d'une caractéristique devient `Σ (Apex u) Char`, construit par
`refine`. Deux questions en découlent :

1. Quels concepts échappent à ce raffinement et gardent l'égalité définitionnelle (`=`) ?
2. Quel est le statut de la partition Ordered / Mixed-Order : caractéristique portée par `Char`, ou
   discipline de niveau ?

### Faits

Les quatre concepts de la partition sont aujourd'hui des alias **définitionnellement vides** :

```
0dd6b365690d316b:26   OrderedEntity     u = Entity u
6ef572f868f1366f:42   MixedOrderEntity  u = Entity u
526b6bd869de64e4:20   OrderedElement    u = Element u
526b679569de63eb:21   MixedOrderElement u = Element u
```

La partition ne distingue donc rien. C'est la confirmation directe de la conséquence C6 du plan.

En revanche, une distinction de **forme** existe déjà dans le corpus, sans être nommée : les témoins
sont tantôt ancrés à un niveau, tantôt quantifiés sur le niveau.

| Opérateur | Sites d'usage (UO) | Ancrés | Quantifiés `∀ {u}` |
|---|---|---|---|
| `∷ₚₑ` | 13 | 10 | 3 |
| `⊏ₘₑ` | 10 | 8 | 2 |

Les cinq témoins quantifiés portent précisément sur les concepts structurels : `OrderedEntity`,
`ClassOfOrderedEntity`, `ClassOfMixedOrderEntity`, `MetaFamilyOfClass`, `MetaClassPartition`.

### Alternatives

**A — caractéristique `Char`.** Faire porter la distinction Ordered / Mixed-Order par un champ de
caractéristique. Rejetée : il faudrait inventer un contenu distinguant qui n'existe nulle part dans
le corpus, et l'inscrire sur les quatre concepts puis sur toute leur descendance.

**B — discipline de niveau.** La distinction devient une propriété de la *forme* de la famille :
famille **ancrée** (`K lzero`) versus famille **quantifiée** (`∀ u`), éventuellement nommée par des
prédicats `IsLevelAnchored` / `IsLevelTransversal`. C'est déjà, de fait, ce que le code pratique —
voir le tableau ci-dessus.

### Décision

**B est retenue.** La partition Ordered / Mixed-Order est une **discipline de niveau**, pas une
caractéristique.

**Gardent l'égalité définitionnelle (`=`) — les mots-clés structurels de la tour réflexive :**

| Concept | Module | Signature |
|---|---|---|
| `Element` | `23d5249e68510ff9:28` | `(u : Level) → Set (lsuc u)` |
| `ClassOfElement` | `23d5249e68510ff9:33` | `(u : Level) → Element (lsuc (lsuc u))` |
| `Entity` | `e8b2f7c7673d36d1:24` | `(u : Level) → Set (lsuc u)` |
| `ClassOfEntity` | `20702bc568e969f4:25` | `(u : Level) → Set (lsuc (lsuc u))` |
| `MetaClass` | `e27801e868f17024:29` | `(u : Level) → Set (lsuc (lsuc (lsuc u)))` |
| `FirstOrderClass` | `c463c6106aa23c35:23` | `SecondOrderClass` |
| `SecondOrderClass` | `a599a7e46aa370fb:35` | `ThirdOrderClass` |
| `ThirdOrderClass` | `bab6c7346ad70999:31` | `FourthOrderClass` |
| ~~`FourthOrderClass`~~ | `003302806ae27b7c:33` | **retiré** — voir le troisième amendement ci-dessous |


> **Mise à jour du 2026-11-07 (version `main` 7ddd42b).** La tour compte désormais **neuf** mots-clés
> structurels, et non huit : le commit « Fixing ThirdOrder et FourthOrder classes » a ajouté
> `FourthOrderClass`, `ThirdOrderClass` cessant d'être l'ancre.
>
> ```agda
> FirstOrderClass  : SecondOrderClass  = ClassOfOrderedEntity lzero
> SecondOrderClass : ThirdOrderClass   = MetaClass lzero
> ThirdOrderClass  : FourthOrderClass  = MetaClass (lsuc lzero)
> FourthOrderClass : Set (lsuc⁵ lzero) = MetaClass (lsuc (lsuc lzero))
> ```
>
> **La tour a été étendue, pas close.** `FixedOrderClass` et `VariableOrderClass` — le mécanisme de
> clôture par changement de nature décrit par Foxvog (§4.5, §4.6) — sont absents du dépôt. C'est
> exactement la situation que §4.4 décrit : chaque cran supplémentaire n'a qu'un seul habitant, et
> rien n'arrête la récurrence. **La question de clôture reste donc ouverte, et cette extension la
> rend plus pressante** : un cinquième cran serait aussi justifié que le quatrième.

> **Troisième amendement (2026-11-08) — `MetaClass` est l'ancre ; `FourthOrderClass` est retiré.**
> La mise à jour ci-dessus concluait que la question de clôture devenait « plus pressante ». **Elle
> est au contraire résolue, et sans mécanisme nouveau.** Trois faits mesurés :
>
> **1. Les classes d'ordre *sont* `MetaClass` instanciée à des niveaux successifs.**
>
> ```agda
> SecondOrderClass = MetaClass lzero
> ThirdOrderClass  = MetaClass (lsuc lzero)
> FourthOrderClass = MetaClass (lsuc (lsuc lzero))
> ```
>
> Les « ordres » ne forment pas une hiérarchie distincte : ce sont des **noms donnés à des crans de
> `MetaClass`**. `MetaClass` était déjà l'ancre ; les `NthOrderClass` n'ajoutent qu'un nom.
>
> **2. `FourthOrderClass` n'a aucun usage portant.** Ses trois seuls sites :
>
> | Site | Nature |
> |---|---|
> | `bab6c7346ad70999:31` — `ThirdOrderClass : FourthOrderClass` | échafaudage : n'existe que pour typer le cran du dessous |
> | `003315fd6ae286f1` — `InformationDomainFamily u ⊏ₘₑ FourthOrderClass` | témoin **`polySubTypeOf-identity`**, donc dégénéré |
> | `6f9c71356a0f3116:26` — `FamilyOfMeasurement ⊏ₘₑ FourthOrderClass` | **en commentaire** |
>
> Contraste : `ThirdOrderClass` est réellement peuplé — une dizaine de concepts EA en dépendent
> (`OperationalRiskType`, `ControlMeasureCategory`, `TechnologyRisk`, `MitigatedRisk`, …). Il mérite
> son nom ; le quatrième cran non.
>
> **3. L'échafaudage ne l'exige pas.** Vérifié par sonde (compilée, puis révoquée) :
> `ThirdOrderClass : MetaClass (lsuc (lsuc lzero))` type-checke. `FourthOrderClass` n'est donc pas
> même nécessaire pour nommer le cran inférieur.
>
> **Décision.** `MetaClass` est l'**ancre de la tour réflexive** : famille quantifiée `∀ u`, donc
> **sans sommet à nommer**. Les `NthOrderClass` sont des **noms de commodité** donnés à des crans
> ancrés, découpés à la demande et **sans contrainte d'exhaustivité**. `FourthOrderClass` est retiré
> de la liste ci-dessus ; la tour des mots-clés structurels revient à **huit**.
>
> **La régression de Foxvog §4.4 ne mord que si un sommet *nommé* est exigé.** Si le sommet est une
> famille quantifiée, il n'y a pas de sommet, donc pas de récurrence à arrêter. La distinction
> Fixed-Order / Variable-Order est alors déjà portée par la **forme** du concept, et vérifiée par le
> typeur — elle n'a pas à être réifiée en mots-clés :
>
> | Forme SysFEAT | Rôle | Correspondance Foxvog |
> |---|---|---|
> | `MetaClass` — famille `∀ u` | générative, quantifiée | Variable-Order Class |
> | `NthOrderClass` — instance ancrée | terminale, ordre fixe | Fixed-Order Class |
>
> C'est exactement la dualité ancré / quantifié d'ADR-8. **`FixedOrderClass` et `VariableOrderClass`
> ne sont donc pas à introduire**, et la clôture par changement de nature (Foxvog §4.5–§4.6) est
> sans objet ici.
>
> **Conséquences.**
>
> - `InformationDomainFamily : ∀ (u : Level) → MetaClass u` est **déjà** une famille quantifiée
>   (mixed-order). « Rester en mixed-order » ne demande aucun changement : il suffit de retirer le
>   témoin dégénéré vers `FourthOrderClass`. Côté SOF, la correction se fait dans l'outil puis par
>   régénération (Antoine).
> - `FamilyOfMeasurement ⊏ₘₑ FourthOrderClass` est déjà commenté — rien à faire.
> - `8d1fdcc56ae832d2:28` — `FamilyMetaClass u = MetaClass u` est un **troisième nom pour la même
>   famille**, alias définitionnellement vide. À verser au nettoyage d'ADR-5.
> - **Point laissé ouvert :** `FirstOrderClass = ClassOfOrderedEntity lzero` est le seul cran ancré
>   sur une **autre famille** que `MetaClass`. Défendable — c'est là que se fait le passage
>   individu / classe — mais non statué.
> - Une motivation de la forme β (`Keyword n` + `PTKeyword`) tombe. **Attention :** β visait à rendre
>   raffinable `ClassOfBoundedIndividual`, qui relève de la tour des **powertypes**, non de la tour
>   des ordres. Ce problème-là reste entier.

`OrderedEntity`, `MixedOrderEntity`, `OrderedElement` et `MixedOrderElement` **n'en font pas
partie** : ils relèvent désormais de la discipline de niveau.

### Conséquences

> **Amendement (lors d'ADR-5).** La rédaction initiale de ce paragraphe disait que les quatre alias
> Ordered / Mixed-Order « disparaissent en tant que concepts ». **C'est faux et remplacé par le
> texte ci-dessous.** Le Substrat de Prédication a pour vocation de factoriser ce qui est commun à
> `Entity` et à `Relation` ; la partition Ordered / Mixed-Order en fait partie, au même titre que le
> powertyping et la réflexivité. Les quatre concepts **restent**, comme structure du substrat. Ce que
> la décision B change, c'est la manière dont la distinction est **portée** — par discipline de
> niveau et non par une caractéristique `Char`.

**Sur les modules manuels (T1, T2).** Les quatre concepts Ordered / Mixed-Order sont conservés dans
le substrat, mais cessent d'être des alias définitionnellement vides : la distinction passe à la
discipline de niveau. Les cinq témoins quantifiés relevés ci-dessus sont à reclasser en conséquence
— ils ne sont ni des powertypes ni des sous-typages, mais l'expression de la transversalité de
niveau. Le témoin `526b6bee69de6588` (`OrderedElement u ⊏⋆ Element u`) reste, mais son implémentation
`trivialPolySubTypeOf` disparaît avec la quarantaine d'ADR-5a.

**Sur le générateur (T4).** Le générateur doit émettre deux formes de déclaration selon que le
concept est ancré ou transversal, au lieu d'une seule. Le choix de ces deux formes est l'objet
d'ADR-8 ; ADR-1 n'établit ici que l'existence de la dualité, et le fait qu'elle est déjà présente
dans les données (10 ancrés / 3 quantifiés pour `∷ₚₑ`, 8 / 2 pour `⊏ₘₑ`).

> **Quatrième amendement (lors d'ADR-8c).** « Deux formes de déclaration » **est faux.** ADR-8c
> arrête **une seule forme**, toujours quantifiée ; un concept ancré est son **instanciation**
> (`WholeLifeIndividual₀ = WholeLifeIndividual lzero`), pas un second gabarit. C'est la conséquence
> du troisième amendement ci-dessus : la famille quantifiée étant l'ancre, les crans ancrés se
> découpent à la demande. La dualité ancré / quantifié reste réelle et mesurée (168 / 148 sur
> UpperOntology + SOF au commit `4faef24`) ; elle ne se traduit pas en deux gabarits.

> **Second amendement (lors d'ADR-8).** La rédaction initiale assimilait la discipline de niveau à
> l'opposition **ancré / quantifié**. **C'est faux.** Le code énonce lui-même la bonne distinction,
> en commentaire de `7d35645c68f37329` :
>
> ```agda
> -- between class of Entities belonging to DIFFERENT levels of universe
> classOfMixedOrderRelation : ∀ {u v} → Linkage (ClassOfEntity u) (ClassOfEntity v)
> -- between class of Entities belonging to the SAME level of universe
> classOfOrderedRelation    : ∀ {u}   → Linkage (ClassOfOrderedEntity u) (ClassOfOrderedEntity u)
> ```
>
> **Ordered = préserve le niveau ; Mixed-Order = traverse les niveaux.** Les deux sont des familles
> quantifiées. Deux axes avaient été confondus :
>
> | Axe | Distinction | Décision |
> |---|---|---|
> | Ordered / Mixed-Order | préservation / **traversée** de niveau | ADR-1 |
> | ancré / quantifié | tour terminale d'ordre fixe / famille générative | ADR-8 |
>
> Ils sont indépendants : une relation peut être mixed-order *et* appartenir à une famille
> générative. La décision B — discipline de niveau plutôt que `Char` — reste valide ; c'est son
> contenu qui est corrigé.
>
> Corollaire mesuré : la partition est **définitionnellement vide sur les entités**
> (`MixedOrderEntity u = Entity u = OrderedEntity u`) mais **opérante sur les relations**, où elle
> distingue `∀ {u}` de `∀ {u v}`. C'est la raison pour laquelle ADR-5 la rattache au Substrat de
> Prédication, qui factorise `Entity` et `Relation`.

**Sur ADR-2.** Les indices `ClassOfOrderedEntity` et `ClassOfMixedOrderEntity` de `_⊏ₐₑ_`
retrouvent un pouvoir distinguant : sous B, `⊏ₐₑ` relie une famille **ancrée** à une famille
**quantifiée**. La lecture de l'aspect devient vérifiable par le typeur au lieu d'être une
convention de nommage.

### Statut épistémique induit

La partition Ordered / Mixed-Order cesse d'être une **affirmation ontologique postulée** — aujourd'hui
vide, puisque les quatre concepts sont définitionnellement égaux à leur Apex — pour devenir une
**propriété de forme vérifiée mécaniquement** par le typeur. Rien n'est postulé ; ce qui était une
intention documentaire devient une contrainte de typage.

---

## ADR-2 — Parents secondaires et aspects

### Énoncé

Σ n'a qu'un support. Trois questions : comment désigner l'Apex quand un concept a plusieurs
sur-types mot-clé (2a) ; comment porter les parents secondaires et les aspects (2b) ; et quelle
contrainte porte `⊏ₑ` (2c).

### Acquis

`⊏ₐₑ` et `⊏ₑ` **restent distincts**. Ils reposent sur deux Linkages :

```
20702bc568e969f4:158   c1 ⊏ₑ  c2 = c1 —⟨ subTypeOfEntity ⟩→ c2
7d35645c68f37329:56    c1 ⊏ₐₑ c2 = c1 —⟨ aspectOfEntity  ⟩→ c2
7d35645c68f37329:58    da2b741c69d78c55 : aspectOfEntity ⊏⋆ᵣ polySubTypeOfEntity
```

- `⊏ₐₑ` est le sous-typage entre une *ordered entity* et une *mixed-ordered entity*, ces dernières
  étant considérées comme des **aspects** — d'où `aspectOfEntity`.
- `⊏ₑ` est le sous-typage entre deux classes d'entités du **même univers**, et plus fortement il
  devrait relier des classes de **même type**.

Sous ADR-1, `⊏ₐₑ` relie une famille **ancrée** à une famille **quantifiée** : la lecture de l'aspect
devient vérifiable par le typeur au lieu d'être une convention de nommage. Volume : 17 occurrences
en UO, 78 sur UO + SOF.

---

### 2a — Règle de désignation de l'Apex

#### Le problème

Un même concept relève de **plusieurs jeux de partitions**, dont un seul peut former l'Apex. Le cas
des relations l'illustre : une relation doit structurellement être une *nested relation* ou une
*reference relation*, mais elle doit aussi sémantiquement être une holonymie, une méronymie, une
instanciation, un sous-typage ou une séquence.

#### Décision

**Le choix de l'Apex est fait explicitement** : en dur dans le générateur, et à la main dans les
modules manuels. **Aucune règle ontologique générale n'est arrêtée à ce stade** — elle reste à
dégager.

Les deux alternatives dérivables ont été écartées : l'ordre de déclaration et « le sur-type le plus
spécifique » dépendent tous deux d'un ordre accidentel produit par le générateur, donc instables à
la régénération (T5).

#### Critère candidat, à éprouver (non décidé)

Le corpus suggère un critère mesurable, consigné ici pour être confronté à SOF lors de T3 et T5.
UpperOntology porte en réalité **trois** axes de partition, et ils ne se comportent pas de la même
façon vis-à-vis du **porteur** (les types source et cible de la `Linkage`) :

| Axe | Exemples | Porteur |
|---|---|---|
| **Structurel** | `referenceRelation : Linkage (Entity u) (Entity v)` / `nestingRelation : Linkage (LexicalScope u) (Entity v)` | **différent** |
| **Sémantique** | `holonymyRelation : Linkage FirstOrderEntity FirstOrderEntity` / `meronymyRelation : Linkage FirstOrderEntity FirstOrderEntity` | **identique** |
| **Niveau / ordre** | `orderedRelation`, `mixedOrderRelation`, `firstOrderRelation`, `metaRelation`, `classOfRelation` | varie avec le niveau |

L'axe sémantique est encore plus contraint qu'il n'y paraît : holonymie et méronymie sont
**converses l'une de l'autre sur le même porteur** —

```
e8b2f7c7673d36d1:268   HomHolonymyRelation : forall {u} (wh : Entity u) (p : Entity u) -> Set (lsuc u)
e8b2f7c7673d36d1:271   HomMeronymyRelation : forall {u} (p : Entity u) (wh : Entity u) -> Set (lsuc u)
```

mêmes types, arguments permutés. Aucune information de typage ne les sépare.

**Critère candidat :** *l'Apex est l'axe qui détermine le porteur ; les axes qui laissent le porteur
inchangé relèvent des mixins de 2b.* Il est falsifiable — il suffirait d'un axe sémantique changeant
le porteur, ou de deux axes structurels concurrents sur un même concept, pour l'invalider. Il n'en
existe pas en UpperOntology ; SOF n'a pas été examiné.

Sous ce critère, l'axe structurel serait l'Apex des relations, et l'axe sémantique des mixins — ce
qui rejoint ADR-3.

---

### 2b — Parents secondaires et aspects par mixin

**Retenu tel que proposé par le plan.** Un seul support (l'Apex). Les parents secondaires et les
aspects (`⊏ₐₑ`) passent par des champs **mixin** de `Char`, évalués sur la racine, avec la vue
fibrée `K u ≃ Σ (Entity u) Fib` portée par le record `Keyword`. Signature à geler en P0.c :

```agda
secondary⊏ : (k' : Keyword) -> (forall {u} (x : K u) -> Fib k' (root x)) -> K u ⊏ K k' u
```

---

### 2c — Contrainte portée par `⊏ₑ`

#### Le problème

La signature actuelle contraint l'univers, mais **pas** le type :

```agda
_⊏ₑ_ : forall {u} (c1 c2 : ClassOfEntity u) -> Set (lsuc (lsuc u))
```

`c1` et `c2` y sont deux `ClassOfEntity u` quelconques, alors que l'intention est de relier des
classes de même type.

#### Alternatives

**i** — convention d'usage, signature inchangée : rien n'est vérifié, le contrôle repose sur la
revue humaine.
**ii** — indexer par le mot-clé racine : `_⊏ₑ_ : forall {k u} (c1 c2 : K k u) -> ...`
**iii** — indexer par l'Apex commun : plus souple, autorise deux concepts partageant un Apex sans
relever du même mot-clé.

#### Décision

**ii — indexer par le mot-clé racine.**

Motif, mesuré : les **63 témoins `polySubTypeOf-identity`** de UpperOntology passent aujourd'hui
*parce que rien ne les contraint*. C'est le trou par lequel l'effondrement entre, et
`SysFEAT/Test/MustFail/TrivialSubType.agda` le démontre — il type-checke. L'option (i) laisse ce
trou ouvert ; (ii) le ferme au typage. Aucun cas exigeant (iii) n'a été trouvé en UpperOntology.

### Conséquences

**Sur les modules manuels (T1, T2).** Les 63 témoins `polySubTypeOf-identity` de UO doivent être
réécrits sous la nouvelle signature ; ceux qui reliaient deux branches distinctes cesseront de
typer, et c'est l'effet recherché. Les 17 sites `⊏ₐₑ` suivent la forme aspect de 2b.

**Sur le générateur (T4).** (ii) exige que le générateur connaisse le mot-clé racine de chaque
concept au moment d'émettre le témoin — information qu'il possède déjà, puisqu'il nomme les témoins
`st-<concept>-<parent>`. Pour 2a, le générateur porte une **table de choix d'Apex en dur**, à
maintenir à la main jusqu'à ce qu'une règle soit dégagée ; c'est une dette explicite, à réexaminer
en T3 et T5 au vu du critère candidat ci-dessus.

### Statut épistémique induit

Sous (ii), « X est un sous-type de Y » cesse d'être un postulat non étiqueté pour devenir un énoncé
dont le typeur vérifie la recevabilité. En revanche, le choix de l'Apex reste en **2a** une
**décision humaine non justifiée par le formalisme** : c'est le point de dette épistémique assumé de
cet ADR, et il doit être signalé comme tel dans le rapport de validation T6.

---

## ADR-3 — Relations

### Énoncé

Constructeurs de relations sur racine ; forme canonique des extension maps ; sort de
`make_nestingRelation`, `make_upwardNestingRelation` et `make_holonymyRelation` ; report éventuel
des powertypes de relations.

### Fait acquis : la faisabilité est démontrée

`SysFEAT/Test/RelAlong.agda` **type-checke** et contient la forme canonique complète, implicites
fournis explicitement :

```agda
extMap : LinkageExt agentPart → LinkageExt rootRel
extMap (x , (y , h)) = (rootA x , (rootA y , h))

agentPart⊏rootRel : t1 ⊏⋆ᵣ t2
agentPart⊏rootRel = polySubTypeOfRel-fromExtensionMap {subRel = t1} {superRel = t2} extMap
```

Ce n'est donc pas une hypothèse de conception mais un résultat vérifié.

### Volume mesuré — 113 appels `make_*` en UpperOntology

| Constructeur | UO | Constructeur | UO |
|---|---|---|---|
| `make_Relation` | 21 | `make_metaRelation` | 5 |
| `make_Linkage` | 18 | `make_instanceOf` | 5 |
| `make_subTypeOf` | 16 | `make_holonymyRelation` | 5 |
| `make_upwardNestingRelation` | 10 | `make_classOfHolonymy` | 5 |
| `make_classOfRelation` | 7 | `make_meronymyRelation` | 4 |
| `make_nestingRelation` | 5 | `make_classOfMeronymyRelation` | 4 |
| 4 × `*Specialization` | 8 | | |

---

### 3a — Sort des trois constructeurs visés

**Décision.** Les 20 appels concernés se séparent selon le critère candidat d'ADR-2a :

- **`make_nestingRelation` (5) et `make_upwardNestingRelation` (10)** relèvent de l'**axe
  structurel** : ils changent le porteur (`nestingRelation : Linkage (LexicalScope u) (Entity v)`,
  contre `referenceRelation : Linkage (Entity u) (Entity v)`). Ils deviennent des **constructeurs
  sur racine paramétrés par mot-clé**, donc porteurs d'Apex.
- **`make_holonymyRelation` (5)** relève de l'**axe sémantique** : le porteur est inchangé
  (`holonymyRelation` et `meronymyRelation` sont tous deux
  `Linkage FirstOrderEntity FirstOrderEntity`, et leurs versions `Hom*` sont converses l'une de
  l'autre). Il n'apporte aucune contrainte de typage et devient un **mixin** sur la relation racine.

### 3b — Forme canonique des extension maps

**Décision.** Celle de `RelAlong.agda`, telle quelle, exposée par le noyau sous `extMap-along`
(P0.c, tâche 3). C'est la seule forme qui type aujourd'hui ; il n'y a pas d'alternative à arbitrer.

### 3c — Powertypes de relations

**Décision : reportés à une phase ultérieure.**

Périmètre du report : `make_classOfHolonymy` (5), `make_classOfMeronymyRelation` (4),
`make_classOfMeronymySpecialization` (2), `make_classOfHolonymySpecialization` (2) — **13 appels sur
113**. La découpe est nette et laisse les 20 appels de nesting / holonymy dans le périmètre du
noyau.

Motif : ces 13 appels dépendent de `∷ᵣₚ` et de `classOfHolonymy`, dont le sort dépend lui-même
d'ADR-4. Les traiter maintenant reviendrait à préempter cette décision.

### Conséquences

**Sur les modules manuels (T2, T3).** 20 appels à réécrire sur racine ou en mixin ; 13 appels gelés
en l'état jusqu'à la phase ultérieure. Les 55 appels restants (`make_Relation`, `make_Linkage`,
`make_subTypeOf`, `make_classOfRelation`, `make_metaRelation`, `make_instanceOf`) suivent la forme
générale des constructeurs sur racine.

**Sur le générateur (T4).** Le générateur doit distinguer, à l'émission, les constructeurs porteurs
d'Apex (nesting) de ceux qui sont des mixins (holonymie, méronymie). C'est la première application
concrète du critère candidat d'ADR-2a : si ce critère tombe en T3 ou T5, cette distinction est le
premier endroit à réexaminer.

### Statut épistémique induit

Le sous-typage entre une relation raffinée et sa relation racine cesse d'être postulé pour devenir
**dérivé d'une extension map explicite** — une fonction que l'on écrit et qu'Agda vérifie. C'est le
gain épistémique principal d'ADR-3 : là où le corpus actuel affirme, le corpus cible construit.

En contrepartie, les 13 appels reportés en 3c restent dans leur statut actuel, non traité, jusqu'à
la phase ultérieure. C'est une dette bornée et explicitement délimitée.

---

## ADR-4 — Prédicats de sous-typage conservés

### Énoncé

Quels prédicats de sous-typage survivent à la migration, lesquels disparaissent, et comment
reclasser les témoins qui n'entrent dans aucune catégorie.

### Fait central : l'effondrement est prouvé

`SysFEAT/Test/MustFail/RelationalCollapse.agda` **type-checke aujourd'hui** :

```agda
sub-is-metaInstance : ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → (c ⊏⋆ₑ d) ≡ (c ⊏ₘₑ d)
sub-is-metaInstance = refl
```

`⊏⋆ₑ` et `⊏ₘₑ` sont **indiscernables**. Un seul type sert donc aujourd'hui à exprimer quatre
relations distinctes — c'est la cause profonde des 63 `polySubTypeOf-identity` de UpperOntology.

### Les 24 sites de `⊏⋆ₑ` portent en réalité deux relations

| Rôle | Sites | Exemples |
|---|---|---|
| Franchit la frontière Mixed-Order → tour réflexive | **10** | `LexicalScope u ⊏⋆ₑ MixedOrderEntity u` · `ClassOfMixedOrderEntity u ⊏⋆ₑ ClassOfEntity v` · `MixedOrderMetaClass u ⊏⋆ₑ MetaClass u` · `MetaClass u ⊏⋆ₑ ClassOfEntity (lsuc u)` |
| Entre mixed-order entities | **14** | `AggregateBlock u ⊏⋆ₑ BuildingBlock v` · `BlockMember u ⊏⋆ₑ AggregateMember v` · `ElementaryBlock u ⊏⋆ₑ BuildingBlock v` · `Container u ⊏⋆ₑ BlockLexicalScope v` |

Les 14 sont tous `∀ {u v}` entre concepts eux-mêmes mixed-order, et couvrent la quasi-totalité de la
branche Compositionality. L'opérateur manquant n'est donc pas une hypothèse : **14 sites l'attendent
déjà**, et leur confusion avec les 10 autres est ce qui rend `⊏⋆ₑ` trop laxiste.

### Le couple `∷ₚₑ` / `⊏ₘₑ` n'est pas systématique

Mesuré sur UpperOntology :

- **8 paires complètes** — `Individual`, `Property`, `AbstractEntity`, `TemporalBounding` et leurs `ClassOf`
- **2 `∷ₚₑ` sans arête réflexive** — `FirstOrderEntity ∷ₚₑ FirstOrderClass`, `FirstOrderClass ∷ₚₑ SecondOrderClass`
- **`WholeLifeIndividual` et `IndividualState` : ni l'un ni l'autre**, déclarés contre `WholeLifeClass`
  et `StateClass` sans aucun témoin powertype

Deux powertypes sur dix ne sont donc **déjà pas** réflexifs. Tout PowerType n'est pas un powertype
réflexif, et l'attribution doit rester souple : ce que l'on tient pour un *whole-life* se révèle
souvent être un *état*, et ces cas sont mieux traités en mixin.

### Décision

| Opérateur | Sort | Rôle | Sites UO |
|---|---|---|---|
| `⊏ₑ` | **conservé**, indexé par mot-clé racine (ADR-2c) | sous-typage entre classes de même type, même univers | — |
| `⊏ₐₑ` | **conservé** | aspect : ordered → mixed-order | 17 |
| `⊏⋆ₑ` | **conservé, restreint** | franchissement Mixed-Order → tour réflexive | 10 |
| `⊏ₘₑ` | **réaffecté** | sous-typage entre mixed-order entities | 14 |
| `⊏↑ₑ` | **nouveau** | powertype réflexif, **montant uniquement** | 8 |
| `∷ₚₑ` | **conservé** | powerInstance, **sans obligation** d'arête réflexive | 10 |
| `⊏ₘ` | → ADR-5 | niveau Element | 8 |

**Notation (variante A).** `ₘ` dénote *mixed-order*. Le powertype réflexif prend `↑`, qui inscrit
l'orientation **dans le symbole** : l'invariant 4 n'autorise que l'arête montante
`PT u ⊏ K (lsuc u)`, et les 8 arêtes descendantes actuelles deviennent visuellement fausses, pas
seulement incorrectes. `ᵣ` a été écarté : il est déjà pris par le *domaine relation* dans `⊏⋆ᵣ`, et
lui donner en plus le sens de *reflexive* ferait porter deux significations au même indice.

### Conséquences

**Sur les modules manuels (T2, T3).** Les 24 sites `⊏⋆ₑ` se scindent 10 / 14. Les 8 arêtes
descendantes `ClassOfX ⊏ₘₑ X` deviennent des `⊏↑ₑ` montantes. Les 5 témoins quantifiés relevés en
ADR-1 (2 en `⊏ₘₑ`, 3 en `∷ₚₑ`) se reclassent en transversalité de niveau, pas en sous-typage.

**Risque de migration, et son verrou.** Réaffecter `⊏ₘₑ` de *meta* à *mixed-order* change
silencieusement le sens des **33 occurrences existantes** (17 UO, 6 SOF, 4 EA, 4 Test, 2 Patterns).
Un module non repris continuerait de compiler en signifiant autre chose. T2 procède donc en deux
temps : **supprimer d'abord `⊏ₘₑ` entièrement**, laisser les 33 sites tomber en erreur, puis
réintroduire le symbole avec son nouveau sens en reprenant chaque site.

Deux tests négatifs verrouillent ce point :

| Test | Ce qu'il interdit |
|---|---|
| `MustFail/MixedOrderRename.agda` | l'identité comme coercion entre `⊏⋆ₑ` et `⊏ₘₑ`, dans les deux sens — tant qu'elle passe, la « réservation stricte » est une convention sans effet |
| `MustFail/DownwardReflexiveEdge.agda` | l'arête descendante `ClassOfBoundedIndividual ⊏ₘₑ BoundedIndividual`, ici **dérivée** et non postulée, ce qui montre que l'orientation descendante est librement habitée aujourd'hui |

Les deux type-checkent aujourd'hui et doivent échouer à la fin de T2.

**Sur le générateur (T4).** Le générateur doit choisir entre cinq opérateurs là où il en émettait
deux, et cesser d'émettre systématiquement la paire `∷ₚₑ` / `⊏ₘₑ` : le caractère réflexif d'un
powertype devient une **propriété déclarée cas par cas**.

### Statut épistémique induit

Le gain n'est pas la suppression d'une redondance mais la **séparation de quatre relations
aujourd'hui confondues en une seule**. Les 63 `polySubTypeOf-identity` passent parce qu'un unique
type sert à tout ; les scinder rend le témoin dégénéré non typable dans trois cas sur quatre. Ce qui
était affirmé par convention de nommage devient vérifié par le typeur.

---

## ADR-5 — Nettoyage du substrat

### Vocation du Substrat de Prédication

Point de cadrage qui commande le reste de cette décision, et qui **amende ADR-1** (voir l'encadré) :

> Le Substrat de Prédication a pour vocation de **factoriser tout ce qui est commun à `Entity` et à
> `Relation`**. En font partie la partition Ordered / Mixed-Order, le powertyping et la réflexivité.

Les concepts correspondants ne disparaissent donc pas : ils restent dans le substrat, et ce sont
leurs *implémentations dégénérées* qui sont éliminées.

### Points déjà réglés

| Point du prompt P0.b | État |
|---|---|
| Module dupliqué `0eb93b276855b2c1` | **Écarté par décision**, inscrit dans `scripts/exclusions.txt`. La duplication de `Element` / `ClassOfElement` subsiste dans le code : note pour T1. |
| Postulat `OrderedElement` | **Énoncé périmé.** Ce n'est plus un postulat depuis la PR #50, mais un témoin `trivialPolySubTypeOf` — donc un `trivial*`, traité en 5a. |

**Précision sur la PR #50.** Elle a corrigé le *namespace* et les imports de `526b6bd869de64e4`
(Ordered Element) et `526b679569de63eb` (Mixed-Order Element), qui compilent désormais. Elle n'a rien
changé à leur sémantique : ce sont toujours des alias (`MixedOrderElement u = Element u`) dont le
témoin de sous-typage est `trivialPolySubTypeOf`. Ils comptent donc toujours parmi les 47 sites
`trivial*`.

---

### 5a — Quarantaine puis suppression des `trivial*`

#### Décision

**La cible est la suppression**, pas la quarantaine. `SysFEAT/Model/Trivial.agda` est un **sas
temporaire**, pas un état final : `trivialPolyInstanceOf`, `trivialPolySubTypeOf`,
`trivialSubTypeOf`, `trivialMetaSubTypeOf`, `trivialMetaInstanceOf` et `liftLinkage` y transitent le
temps que les sites appelants soient réécrits, puis disparaissent.

C'est plus fort que le plan, qui n'envisageait que la mise en quarantaine.

#### Conséquences

Volume : **47 sites hors `SysFEAT/Model/`** en UpperOntology (porte 2, rouge). Le dossier
`SysFEAT/Model/` n'existe pas encore.

Les shims `[LEGACY]` restent tolérés pendant T2 uniquement, pour garder le dépôt compilable. Le
budget `[LEGACY]` est à **0** et la porte 4b interdit qu'il croisse : tout shim introduit doit donc
être accompagné d'une mise à jour explicite de `reports/legacy-baseline.txt`, ce qui rend son ajout
visible en revue.

La porte 2 ne passera au vert qu'une fois `SysFEAT/Model/Trivial.agda` lui-même vidé — l'état final
attendu est **0 site, y compris dans `Model/`**.

---

### 5b — Auto-instanciation et réflexivité

#### Décision

**On ne garde que `ClassOfElement-isInstanceOf-ClassOfElementAbove`**, renommé avec une terminologie
de type **« reflexive »** plutôt que « above ». Tout le reste est supprimé :
`ClassOfElement-isInstanceOf-itself`, `∷ₘ` et `metaInstanceOf`.

#### Motif

La dégénérescence est **prouvée**, pas supposée : `SysFEAT/Test/MustFail/SelfMetaInstance.agda`
type-checke, donc

```agda
selfAny : ∀ {v} {T : ClassOfElement v} → T ∷ₘ T
selfAny = metaInstanceOf-fromCoercion (λ x → x)
```

vaut pour **toute** classe. Un lemme vrai de tout objet n'informe sur aucun. Le contenu réflexif
fidèle est porté par la relation *Above*, qui est exactement l'arête montante `⊏↑ₑ` d'ADR-4 et le
`reflexiveEdge` de l'invariant 4.

Volumes UO : `∷ₘ` 6 occurrences, `ClassOfElement-isInstanceOf-itself` 2
(`20702b2568e9694d:259-260`).

#### ⚠ Remplacement d'une convention de nommage ratifiée

La convention de nommage des témoins, ratifiée le **2026-08-20**, stipulait :

> *Le mot « reflexive » est **RÉSERVÉ** à la notion ontologique d'auto-instanciation (Reflexive
> Knowledge Graph : ClassOfEntity ∷ elle-même) — jamais pour la loi d'ordre. Les lemmes
> d'auto-instanciation gardent des noms descriptifs comme `…-isInstanceOf-itself`.*

**Cette réservation est levée et inversée par la présente décision.** L'auto-instanciation étant
supprimée comme dégénérée, le mot « reflexive » est réaffecté à la relation *Above* — l'arête
montante. C'est cohérent avec `reflexiveEdge` (invariant 4) et avec `⊏↑ₑ` (ADR-4), mais c'est bien
un **remplacement** de la règle antérieure, et non son application. Le reste de la convention
(`-identity`, `-transitive`, `-fromCoercion`, `-fromExtensionMap`, préfixe `degenerate…`) reste en
vigueur.

---

### 5c — `⊏ₘ` au niveau Element

#### Décision

**`⊏ₘ` est conservé dans le substrat.** La réflexivité fait partie de la vocation du Substrat de
Prédication, au même titre que la partition Ordered / Mixed-Order et le powertyping ; l'opérateur
garde donc un porteur au niveau `Element`.

Volume : 8 occurrences en UpperOntology (`20702b2568e9694d:58` pour la définition).

Ma recommandation initiale — faire disparaître `⊏ₘ` avec `MixedOrderElement` — reposait sur la
rédaction erronée d'ADR-1, désormais amendée.

### Statut épistémique induit

Le substrat cesse d'héberger des témoins **inhabitables par construction** (`trivial*`, habités pour
n'importe quels points extrêmes) et des lemmes **vrais de tout objet** (`selfAny`). Ce qui y reste
est soit factorisé de `Entity` et `Relation` — donc porteur d'un contenu commun réel — soit une
arête orientée dont le typeur vérifie l'orientation. La satisfiabilité passe entièrement dans
`SysFEAT/Model/`, puis disparaît.

---

## ADR-6 — Politique des postulats

### État mesuré (UpperOntology)

- **50 blocs `postulate`, 0 étiqueté.** Porte 4a rouge à 50.
- **50 blocs sur 50 portent déjà un commentaire descriptif** — couverture de 100 %.
- **13 blocs contiennent plus d'une déclaration.**
- `--safe` : 34 modules, **33 bloqués** par un postulat dans leur clôture d'imports, 0 violation.

### 6a — Caractéristiques postulées ou paramètres de module

#### Alternatives

**A — postulats étiquetés**, `--safe` réservé au substrat et au noyau.
**B — paramètres de module**, tout `--safe` : les caractéristiques deviennent des paramètres, donc
plus aucun postulat.

#### Décision : A

Motif, mesuré : `--safe` étant **transitif**, les 33 modules bloqués ne sont pas 33 modules à
convertir mais 33 modules **otages** de quelques postulats en amont. L'option B transforme un
problème **local** — 50 blocs à étiqueter — en problème **global** : chaque paramètre doit être
propagé à travers les **176 arêtes d'import** de UpperOntology, et tout module importateur doit les
réinstancier. `SysFEAT/Test/RelAlong.agda` en donne déjà la forme en miniature :

```agda
module SysFEAT.Test.RelAlong
  (IsI : ∀ {u} → Entity u → Set u)
  (IsA : ∀ {u} → Σ (Entity u) IsI → Set u) where
```

Or le gain de B n'est pas la vérité mais la **traçabilité** — que l'étiquetage procure déjà, à coût
nul.

#### Sur la verbosité pour le lecteur

Objection examinée et **écartée sur mesure** : les 50 blocs portent déjà un commentaire. L'étiquette
est un préfixe sur une ligne existante, pas une ligne supplémentaire, et la phrase en langue
naturelle subsiste :

```agda
postulate -- [CHAR] Individual is PowerInstanceOf Class of Individual
  87c18c5566e8638a : Individual ∷ₚₑ ClassOfIndividual
```

Coût : huit caractères par postulat, zéro ligne ajoutée.

### 6b — Granularité de l'étiquetage

#### Décision

**Une déclaration par étiquette**, donc un bloc `postulate` par déclaration. Le générateur y gagne :
un bloc, une déclaration, une étiquette, sans logique d'appariement entre étiquette et déclarations
multiples.

#### Conséquence

**13 blocs sur 50** contiennent aujourd'hui plusieurs déclarations et doivent être scindés. Travail
mécanique, à la charge de T1/T2 pour les modules manuels et de T4 pour les gabarits.

La porte 4a (`scripts/gates.sh`) compte actuellement les **blocs**. Elle devient de fait plus sévère
sous cette règle, puisque chaque déclaration devient un bloc ; le décompte reste juste sans
modification du script.

### 6c — Étiquette de `[LEGACY]`

`[LEGACY]` n'est pas une étiquette de même nature que les trois autres : `[CHAR]`, `[REFLECT]` et
`[RELSUB]` décrivent une **nature**, `[LEGACY]` décrit une **dette à résorber**. Il conserve son
budget propre (porte 4b, aujourd'hui à 0) et reste interdit hors des shims temporaires de T2, comme
acté en ADR-5a.

### 6d — Point laissé ouvert

Les **2 témoins `∷ₚₑ` sans arête réflexive** — `FirstOrderEntity ∷ₚₑ FirstOrderClass` et
`FirstOrderClass ∷ₚₑ SecondOrderClass` — ne relèvent clairement ni de `[CHAR]` (ce ne sont pas des
caractéristiques d'un concept de domaine) ni de `[RELSUB]`. Ils portent sur des membres de la tour
réflexive fixée par ADR-1.

**Recommandation : `[REFLECT]`**, au motif qu'il s'agit d'obligations de réflexion sur la tour, même
en l'absence d'arête `⊏↑ₑ` correspondante. **À confirmer** ; aucune quatrième nature n'est créée à ce
stade.

### Statut épistémique induit

Chaque postulat cesse d'être une affirmation indifférenciée pour déclarer **ce qu'il est** :
caractéristique admise, obligation de réflexion, sous-typage de relation non dérivable, ou dette.
L'inventaire devient lisible, et la porte 4b garantit que la dette ne croît jamais. En contrepartie,
l'option A **assume** que 33 modules resteront hors `--safe` tant que les postulats amont subsistent
— c'est le prix accepté pour ne pas paramétrer 176 arêtes d'import.

---

## ADR-7 — Statut de Packaging et modules « golden »

### Décision : Packaging manuel, sur périmètre étroit

Sont **manuels** les modules qui *définissent* `LexicalScope` et `nestingRelation` —
`a39aaa7f685e5118` et ce qui en dépend directement. **Le reste de Packaging reste généré.**

#### Motif

ADR-3a fait des constructeurs de nesting des porteurs d'Apex, au motif qu'ils changent le porteur de
la `Linkage`. Or `nestingRelation` est défini dans un module Packaging
(`a39aaa7f685e5118:75`). **Packaging porte donc l'axe structurel** identifié en ADR-2a, c'est-à-dire
celui qui décide de l'Apex. Un module qui définit la règle ne peut pas être produit par l'outil qui
l'applique.

Le périmètre est tenu étroit parce que la revue d'Antoine est le goulot réel du plan : Packaging
n'apparaît que dans 5 modules UO, dont 3 agrégateurs, et son contenu propre est mince.

Aucune dette structurelle n'en résulte : **il n'y a aucun cycle d'import en UpperOntology**
(67 modules, 176 arêtes). Les 14 cycles du dépôt sont tous dans EA (11) et SOF (3).

### ⚠ Le critère d'ADR-2a est prospectif, pas actuel

Vérification faite en rédigeant cette décision :

```agda
a39aaa7f685e5118:48   LexicalScope     u = MixedOrderEntity u
6ef572f868f1366f:42   MixedOrderEntity u = Entity u
```

Donc `LexicalScope u` **est définitionnellement `Entity u`**, et les deux porteurs censés distinguer
l'axe structurel —

```agda
e8b2f7c7673d36d1:224   referenceRelation : ∀ {u v} → Linkage (Entity u)       (Entity v)
a39aaa7f685e5118:75    nestingRelation   : ∀ {u v} → Linkage (LexicalScope u) (Entity v)
```

— ont aujourd'hui **le même type**. La différence est syntaxique, pas définitionnelle.

Cela n'invalide pas le critère candidat d'ADR-2a, mais le qualifie : il décrit ce qui **doit devenir
vrai** une fois ADR-1 appliqué, et non ce qui est vrai. **Il n'est donc pas testable avant que la
discipline de niveau soit en place.** T3 et T5, qui doivent l'éprouver contre SOF, ne peuvent le
faire qu'après T1 et T2.

### Modules « golden »

Liste définitive — ce sont exactement les modules qui **définissent les opérateurs** arbitrés par
ADR-2 à ADR-5 ; tout le reste les applique.

| Module | Rôle | Porte |
|---|---|---|
| `23d5249e68510ff9` | Element — substrat | `Element`, `ClassOfElement` |
| `20702b2568e9694d` | Class of Element — substrat | `_⊏ₘ_` (ADR-5c), relation *Above* (ADR-5b) |
| `20702bc568e969f4` | Class of Entity / Relation | `⊏ₑ`, `⊏⋆ₑ`, `⊏ₘₑ` |
| `e8b2f7c7673d36d1` | Entity | `∷ₚₑ`, `referenceRelation`, `HomHolonymyRelation` |
| `7d35645c68f37329` | Aspect | `⊏ₐₑ` |
| `a39aaa7f685e5118` | Packaging — Lexical Scope | `LexicalScope`, `nestingRelation` |
| `SysFEAT/Patterns/Keyword.agda` | Noyau | déjà `--safe`, API gelée en P0.c |

### Conséquences

**Sur les modules manuels.** Le périmètre hand-edited devient : Predication Substrate, Reflexive
Knowledge Graph, Compositionality, et le noyau Keyword — plus `a39aaa7f685e5118` au titre de
Packaging.

**Sur le générateur (T4).** Les sept modules ci-dessus sont les références dont les gabarits
dérivent. Un écart entre un module golden et ce que le générateur émet est un défaut du générateur,
jamais du module.

### Statut épistémique induit

La frontière manuel / généré cesse d'être un découpage par domaine pour devenir un découpage par
**rôle** : définit-on un opérateur, ou l'applique-t-on ? Cette frontière est vérifiable — il suffit
de constater où un opérateur est défini.

---

## ADR-8 — Forme générée d'un concept ordinaire

### Énoncé

Sous l'option B, un concept ordinaire — ni mot-clé structurel de la tour réflexive, ni relation —
cesse d'être un alias définitionnel pour devenir `Σ (Apex u) Char`. Quatre questions en découlent :
la forme émise (8a), le sort du type déclaré (8b), la dualité ancré / quantifié (8c), et le statut
de `instanceOf` une fois que les mots-clés sont des powertypes (8d).

### Faits

**Périmètre de mesure :** `origin/main` @ `4faef24`, UpperOntology + SOF,
`scripts/apex-census.py` (`reports/census-uo-sof-4faef24-*`), dossier
`reports/ADR-008-dossier-de-decision.md`.

**Le point de départ est à zéro.** Sur 316 concepts, **314 sont des alias** et 2 seulement posent
un porteur (`Element`, `ClassOfElement`). `record`, `data` et `Σ` n'apparaissent que dans la
machinerie `Linkage` / `OrderLinkage` / `ClosurePath`. **Aucun concept raffiné n'existe** : la forme
décidée ici n'a pas de précédent dans le corpus.

**`GetApex` calcule désormais l'Apex selon le critère d'ADR-2a.** Sur les 273 concepts portant un
parent structurel déclaré : 119 corps nomment un parent qui **change** le porteur, 143 nomment
l'**ancêtre partagé** quand tous les parents partagent le porteur, 11 ne sont sur la chaîne d'aucun
parent (résidu listé en `reports/P0a-delta-4faef24-getapex-UO.md`).

> Conséquence directe : **l'Apex est partagé par toute une branche**, pas propre à chaque concept.
> Si le corps nommait le parent immédiat on obtiendrait `Σ (Σ (Apex u) Char_parent) Char_enfant`,
> un Σ imbriqué, ce qu'ADR-2 exclut. La forme générée doit donc permettre à plusieurs frères de se
> raffiner **sur le même Apex**, l'écart entre eux étant porté par `Char`.

**Le type déclaré est une position surchargée.**

| Nature du type déclaré | Concepts | Noms distincts |
|---|---|---|
| **powertype de domaine** (`BoundedIndividualMetaClass`, `WholeLifeClass`, `PropertyType`…) | **149** | 46 |
| **annotation d'ordre générique** (`ClassOfMixedOrderEntity`, `MetaClass`, `ThirdOrderClass`…) | **148** | 12 |
| aucun espace nommé (`Set …`, `Linkage …`) | 19 | — |

12 noms génériques portent 148 déclarations, dont **71 pour `ClassOfMixedOrderEntity` seul**. Ces
148 n'énoncent rien que la signature ne dise déjà.

**Cette position est déjà la tour des powertypes.** 258 concepts sur 316 sont dans une chaîne de
longueur 3 à 5, et 165 ont `FourthOrderClass` au sommet :

```
IndividualAgent   : AgentType                : AgentMetaClass             : ThirdOrderClass : FourthOrderClass
BoundedIndividual : ClassOfBoundedIndividual : BoundedIndividualMetaClass : ThirdOrderClass : FourthOrderClass
Individual        : ClassOfIndividual        : ClassOfClassOfIndividual   : ThirdOrderClass : FourthOrderClass
Property          : PropertyType             : ThirdOrderClass            : FourthOrderClass
```

Le motif `X` / `ClassOfX` / `XMetaClass` n'est pas trois concepts : c'est **un mot-clé à trois
crans**. `AgentType = PT k lzero`, `AgentMetaClass = PT k (lsuc lzero)`, et le lien
`AgentType : AgentMetaClass` est le théorème `selfInstance : PT u ∷ PT (lsuc u)` du noyau.

**Dualité ancré / quantifié.**

| | Ancré (`abs:k`) | Quantifié (`u+k`) |
|---|---|---|
| UpperOntology | 34 | 56 |
| SOF | 134 | 92 |
| **total** | **168** | **148** |

**`instanceOf` ne sert qu'à deux choses.** 30 usages de domaine (`make_instanceOf`), tracés jusqu'à
la racine de leur chaîne `⊏⋆ᵣ` : **25 de qualification** (racine `propertyOfIndividual`, « Individual
Qualification ») et **5 de catégorisation** (`family`, `dataCategoryFamily`,
`conditionCategoryFamily`, `parentScheme`, `abstractionSchema`). Les 15 témoins d'instanciation hors
`∷ₚₑ` sont tous dans les modules du substrat et relèvent de la tour réflexive. **Aucun usage de
domaine hors de ces deux.**

**Le coût actuel du noyau.** `SysFEAT/Patterns/Keyword-SOF-Sample.agda` demande, pour un concept :
un `Refinement`, un `Keyword` suffixé `…KW`, le nom public, un paramètre de module pour `Char` et un
pour l'obligation `reflect` — ce dernier forçant **un module imbriqué par cran**. Sur 316 concepts
cette forme est inexploitable.

---

### 8a — Forme générée

#### Alternatives

**α — `refine` nu.** La forme déjà vérifiée `--safe` : tout est dérivé (`PT`, réflexivité, clôture),
mais trois noms par concept, le suffixe `…KW`, et la pile de modules imbriqués.

**β — `record` de surface seul.** Un seul nom, lisible, et le témoin de sous-typage devient une
**projection** — donc fidèle. Mais `PT`, la réflexivité et la clôture du powertype disparaissent :
les 45 témoins `∷ₚₑ` repasseraient en postulats, ce qu'ADR-6 cherche à fermer, et le critère de
mot-clé cesse d'être vérifiable par le typeur.

**γ — surface `record`, noyau en dessous.** Le générateur émet le `record` ; une macro de création,
à la manière de `make_Relation`, en dérive le `Keyword`.

#### Décision : γ

```agda
record AgentType (u : Level) : Set (lsuc u) where
  constructor mkAgentType
  field
    carrier        : K OperatingAssetTypeKW u
    characteristic : IsAgent carrier

AgentTypeKW : Keyword
AgentTypeKW = make_Keyword "Agent Type" OperatingAssetTypeKW
                AgentType.carrier mkAgentType reflect-Agent
```

`make_Keyword` reçoit la projection et le constructeur, établit `Kr ≃ AgentType`, et transporte la
tour à travers cette équivalence. Le mot-clé reste **dérivé** — `PT`, réflexivité et clôture sont
conservés — mais le lecteur, le générateur et les témoins travaillent sur le `record`.

**Motif.** γ garde les deux propriétés qui comptent : la lisibilité de β et la dérivation de α. Un
seul nom public ; un nom de mot-clé **seulement là où le concept est promu**, donc 58 fois et non
316. La promotion devient **orthogonale** au raffinement : on raffine librement (`HumanAgent`), on
promeut là où le DSL autorise une déclaration directe (`Person`, `SocialGroup`). C'est exactement ce
qu'exige le prérequis de P0.c.

**Prix.** `make_Keyword` est à écrire et à prouver — seule pièce de noyau neuve, et cœur de P0.c. Il
suppose `Refinement` ouvert sur un porteur quelconque (prérequis de P0.c, tâche 0). Le transport à
travers `≃` doit être explicite ; en cubique il l'est.

---

### 8b — Le type déclaré

#### Alternatives

**i** garder le nom tel quel ; **ii** tout dériver en `PT k u` ; **iii** mixte, selon la mesure.

#### Décision : iii

- les **148 annotations d'ordre génériques tombent** — la signature
  `record C (u : Level) : Set (lsuc u)` les énonce déjà ;
- les **149 powertypes de domaine deviennent `PT k u`**, donc vérifiés au lieu d'être nommés.

**Motif.** C'est la seule option adossée à une mesure. Elle supprime 148 noms sans rien perdre et
transforme 149 affirmations en théorèmes. Depuis que « mot-clé = powertype » est acté (ADR-8 §8d),
ce n'est plus un arbitrage mais une **conséquence** : un espace de déclaration *est* un `PT`.

**Garde contre la sur-génération.** Si tout powertype est un mot-clé, `ClassOfMixedOrderEntity` —
espace déclaré de 71 concepts — en deviendrait un, ce qui serait absurde. C'est précisément le
partage 149 / 148 qui l'empêche : sous (iii) les 148 **disparaissent** et ne deviennent jamais des
mots-clés. **Le critère « mot-clé = powertype » n'est sûr que couplé à ce tri**, et le tri est
mesuré, non jugé.

**Conséquence de nommage — la question laissée ouverte se ferme.** Pas de suffixe `…KW` : les deux
noms n'étaient jamais en concurrence. `IndividualAgent` nomme le mot-clé, `AgentType` est
`PT IndividualAgent lzero`, dérivé. Le nom du concept et celui de son powertype désignent le même
objet à deux crans.

---

### 8c — Ancré / quantifié

#### Décision : une seule forme, quantifiée

```agda
record WholeLifeIndividual (u : Level) : Set (lsuc u) where …   -- forme unique

WholeLifeIndividual₀ : Set₁                                      -- cran ancré, à la demande
WholeLifeIndividual₀ = WholeLifeIndividual lzero
```

Un concept ancré est **l'instanciation** de la famille quantifiée, pas un second gabarit.

**Motif.** Application littérale du 3ᵉ amendement d'ADR-1 : la famille quantifiée est l'ancre, les
crans ancrés sont des noms de commodité découpés à la demande, sans contrainte d'exhaustivité.

> **⚠ Quatrième amendement à ADR-1.** Le paragraphe « Sur le générateur (T4) » d'ADR-1 dit que le
> générateur « doit émettre **deux formes** de déclaration selon que le concept est ancré ou
> transversal ». **C'est faux et remplacé par 8c :** une seule forme, plus une instanciation.

---

### 8d — Statut de `instanceOf`

#### Le problème

Une fois acté que les mots-clés sont des powertypes, `instanceOf` entre types devient, pour
l'essentiel, un énoncé de sous-typage sur le type de base. Que reste-t-il de `instanceOf` propre ?

#### Décision

`instanceOf` se partitionne en **directes** et **dérivées**.

**Directes** — déclarées, porteuses de contenu ontologique, et seules autorisées à l'être :

| Direct | Rôle | État actuel |
|---|---|---|
| `instanceOfPowerType` | tour réflexive, promotion en mot-clé | opérateur `∷ₚₑ`, 45 témoins dont **34 postulés** |
| `instanceOfQualification` | attribution de propriété | relation de domaine, 25 sites |
| `instanceOfCategory` | rangement dans une partition énumérée | relation de domaine, 5 sites |

Chacune doit porter son témoin `⊏⋆ᵣ instanceOfEntity`. Deux l'ont déjà :

```
4df9512266826e23:46   propertyOfIndividual ⊏⋆ᵣ instanceOfEntity
629565166ad71b60:46   parentScheme         ⊏⋆ᵣ instanceOfEntity
```

**`powerInstanceOfEntity ⊏⋆ᵣ instanceOfEntity` manque** : la partition est affirmée sur deux
branches sur trois, donc n'en est pas une. Ce témoin est **dérivable de `powertype-closure`**
(`20702b2568e9694d:211`), pas à postuler.

**Dérivées** — jamais déclarées, toujours obtenues. `instanceViaApex` et `instanceViaCategory` sont
**deux instanciations d'une seule loi** :

```agda
powertype-closure :
  ∀ {u} {c : ClassOfElement u} {p : ClassOfElement (lsuc u)}
  → c ∷ₚ p → ∀ {s} → s ⊏ c → s ∷ p
```

Sous l'option B, `s ⊏ c` avec `c` = Apex de `s` donne `instanceViaApex`. Et comme les nouveaux
modules donnent déjà à la catégorisation la forme powertype — `ConceptCategory ∷ₚₑ
ConceptCategoryType`, `CategorizationFamily ∷ₚₑ CategorizationSchema` — la même loi appliquée au
powertype de catégorisation **est** `instanceViaCategory`. Une loi, deux lectures : la catégorisation
n'est pas un mécanisme à côté du powertyping, c'est le powertyping appliqué à une partition
énumérée.

#### Porte de fusion

Tout `instanceOf` de domaine dont la chaîne `⊏⋆ᵣ` ne remonte pas à l'une des trois directes est un
signal d'erreur de modélisation. Le harnais le détecte : `scripts/apex-census.py` trace déjà ces
chaînes.

#### ⚠ Point laissé ouvert — la qualification

Ni MLT ni UFO ne range l'attribution de propriété sous l'instanciation : UFO la traite par ses
*moments* et une relation de `characterization`. Nos trois relations inter-niveaux devraient donc
être powertype / catégorisation / partitionnement, et non powertype / catégorisation /
qualification.

Or le corpus affirme le contraire, et par un **postulat** —
`propertyOfIndividual ⊏⋆ᵣ instanceOfEntity` — dont **25 usages** de domaine dépendent. C'est le seul
des trois directs sans appui externe. **À défendre explicitement, ou à reclasser en quatrième racine
distincte de `instanceOf`.** Non tranché ici.

---

### Conséquences

**Sur le générateur (T4).** Il émet, par concept : un `record` quantifié à deux champs, un appel de
`make_Keyword` **si et seulement si** le concept est promu, et les témoins de sous-typage sous forme
de projections. Il **cesse d'émettre** la position « type déclaré » : 58 noms d'espaces et 297
annotations disparaissent. Il n'émet **pas** deux gabarits ancré / quantifié.

**Sur le noyau (P0.c).** Deux pièces à livrer : l'ouverture de `Refinement` sur un porteur
quelconque (tâche 0, déjà inscrite), et `make_Keyword` avec le transport à travers `≃`. L'API est
gelée à la fin de P0.c.

**Sur les postulats (ADR-6).** Les 34 `∷ₚₑ` postulés deviennent `isPowerType`, théorème. Il reste,
par mot-clé promu, **une** obligation ontologique : `reflect`, en paramètre de module (ADR-6a,
alternative A). Soit de l'ordre de 46 à 58 obligations, et c'est le coût réel de l'architecture — il
ne diminue pas.

**Sur les témoins.** Les témoins de sous-typage du pilote sont des projections, non des
`polySubTypeOf-identity` : c'est le remède direct aux 418 témoins dégénérés mesurés.

### Positionnement externe

**MLT (Carvalho & Almeida)** — accord de fond : ses relations inter-niveaux sont powertype,
catégorisation et partitionnement, et `categorizes` y est *défini par* la spécialisation (chaque
instance de *t* est une spécialisation propre de *t′*) ; `partitions` = catégorisation complète et
disjointe. Quatre de ses règles corroborent des décisions prises ici sur nos seules mesures : un type
de base a un **powertype unique** (ADR-2, « Σ n'a qu'un support ») ; powertype et catégorisation ne
valent qu'**entre niveaux adjacents** (discipline de niveau d'ADR-1) ; la spécialisation ne vaut
qu'**entre types de même ordre** (signature de `⊏ₑ`) ; deux types qui partitionnent la même base **ne
peuvent se spécialiser l'un l'autre** (ADR-2c (ii)).

**UFO / OntoUML (Guizzardi)** — Guizzardi critique le fait que « the instantiation relation is
overloaded with an implicit specialization relation, and semantic clarity is traded for reduction of
model size ». Le reproche porte sur la **confusion notationnelle**, non sur l'identification
sémantique : MLT définit `categorizes` via la spécialisation tout en gardant les deux notations
distinctes. Nous faisons de même — `∷ₚₑ` et `⊏ₑ` restent deux opérateurs (ADR-4) et le lien entre eux
est un théorème (`isPowerType` / `isReflexive`). Nous sommes **plus discriminants** qu'OntoUML, dont
le stéréotype `«instantiation»` recouvre à la fois `categorizes` et `powertypeOf` là où 8d les
sépare.

**BORO (Partridge)** — extensionnel, mais sur les mondes possibles, et **constructionnel depuis
2014**. Voir l'éclaircissement détaillé ci-dessous : il n'y a **pas** de divergence de principe, et la
question se ramène à un point technique décidable (`isProp Char`).

**Théorie des topos** — le théorème central est `Sub(A) ≅ Hom(A, Ω)` : l'objet puissance est
`PA = Ω^A` et l'appartenance est un sous-objet `∈_A ↣ PA × A` classifié par l'évaluation. « Être un
élément de l'objet puissance » et « être un sous-objet » sont **la même donnée** — c'est-à-dire notre
paire `isPowerType` / `isReflexive`, qui est donc un théorème et non une convention de modélisation.
Mais `Sub(A) ≅ Hom(A, Ω)` est un **isomorphisme**, donc extensionnel : le topos fournit la **loi**,
pas le **non-effondrement**, lequel vient de `Char` *proof-relevant*, donc du cadre cubique.

**Catégories *displayed* (Ahrens & Lumsdaine)** — `Σ (Apex u) Char` est la catégorie totale d'une
catégorie displayed : leur exemple canonique est `Top` sur `Set`, « dont les objets au-dessus d'un
ensemble X sont les topologies sur X ». La vue fibrée d'ADR-2b est cette notion, et les
*comprehension categories* en sont l'axiomatisation de la dépendance de types.

**Hiérarchie d'univers** — l'absence de sommet nommé (`MetaClass` comme famille quantifiée, 3ᵉ
amendement d'ADR-1) est la solution standard de la théorie des types à la régression que Foxvog §4.4
décrit : il n'y a pas de `Set∞`, on quantifie sur les niveaux.

**CatMLM (Balaban, Maraee & Sturm, arXiv:2609.28810, 23 septembre 2026)** — corroboration
indépendante : les classes-catégories y ont des « dual superclass and powertype facets ». Même
conclusion, atteinte indépendamment, trois mois avant la présente décision. *(Faux ami : leur
« category » est la classe-catégorie du modèle, non la théorie des catégories.)*

### Statut épistémique induit

La forme d'un concept cesse d'être une convention de génération pour devenir une **structure
vérifiée**. Trois énoncés aujourd'hui postulés ou conventionnels deviennent des théorèmes : « X est
un sous-type de son Apex » (projection), « X est instance de son powertype » (`isPowerType`), « le
powertype est instance du powertype d'au-dessus » (`selfInstance`). Il reste exactement **une**
affirmation ontologique par mot-clé promu — `reflect` — et une par concept raffiné — `Char` — toutes
deux en paramètres de module, donc visibles et non postulées.

Une dette est assumée et nommée : la **qualification sous `instanceOf`** (8d, point ouvert). La
seconde — la « divergence extensionnelle avec BORO » — est **retirée** : l'éclaircissement ci-dessous
montre qu'elle n'existe pas sous cette forme, et la remplace par un point ouvert technique, le statut
propositionnel de `Char`.

### Ce que le pilote devra démontrer

Le recensement sert de test d'acceptation. Après le pilote P0.c sur une branche réelle :

1. la cellule « raffinement » du tableau porteur / caractéristique **cesse d'être à zéro** ;
2. la classe d'effondrement de 166 membres **se scinde** ;
3. `ExtensionalCollapse.agda` et `ConceptIsBareSet.agda` **basculent de PENDING à PASS** ;
4. les témoins de sous-typage du pilote sont des **projections**, non des `polySubTypeOf-identity` ;
5. le nombre de postulats du pilote **ne croît pas**.

---

## Éclaircissement — la position de BORO

*(2026-12-04. Porté séparément d'ADR-8, dont il corrige le paragraphe « Positionnement externe ».)*

### Ce que BORO dit, sur pièces

Source de première main : Partridge, Mitchell, de Cesare, Cola, Khan, Price & Hierl, *Taking a
constructional turn to radically enrich a top-level ontology's foundation: a case history*,
FOUST VIII / FOIS 2024.

- **Les choix méta-ontologiques de BORO** (§2.2) : « *perdurantism, extensionalism, and possible
  worlds* ».
- **Le critère d'identité** (§3.1) : « *two sets are identical if and only if they are constructed
  from the same objects* » ; et pour les individus : « *two individuals are identical if and only if
  they have the same parts* ».
- **Le tournant constructionnel** (§3.1) : « *Identity criteria for the objects of the basic types
  are extensional, with differences arising from the way the objects are constructed* » ; et le
  premier bénéfice revendiqué : « **Categorical transparency**: *where categorical differences are
  just no more than constructional differences* ».
- **Les powertypes y sont un constructeur.** Le papier nomme dès 2016 un constructeur *power
  type-builder* (§3.1), puis décrit comment « *the constructional approach enables derived
  constructors to be built from the foundational constructors; ones such as sub-type and powertype*
  » (§3.2).
- **L'axe extensionnel / intensionnel est posé explicitement** (§3) : « *our example of top-level
  ontology has extensional foundations … there is work to be done to show … whether the shift will
  work the same way on a top-level ontology with intensional foundations* ».

Source de seconde main, à vérifier si elle doit porter une décision : le critère d'identité
d'ISO 15926-2 (standard aligné BORO) est rapporté comme « *the identity of a class is its membership.
No two classes have the same membership* ».

### Ce que cela corrige dans ADR-8

**1. La divergence que j'avais écrite n'existe pas sous cette forme.** L'extension de BORO est prise
sur **tous les mondes possibles** et sur toute la durée — c'est le troisième choix méta-ontologique
cité ci-dessus. Deux classes dont les membres coïncident *aujourd'hui* restent donc **distinctes** en
BORO dès qu'elles diffèrent dans un monde ou à un instant. `IndividualState` et
`WholeLifeIndividual` ne sont pas nécessairement co-extensionnelles : **BORO ne les identifierait
pas**, et `SysFEAT/Test/MustFail/ExtensionalCollapse.agda` n'est pas un test *contre* BORO. Le
désaccord résiduel ne porte que sur les classes **nécessairement** co-extensionnelles.

**2. Sur la méthode, il y a convergence et non divergence.** BORO a cessé depuis 2014 d'être
purement extensionnel : l'identité d'un objet dérivé est donnée par **sa construction** — par quel
constructeur, à partir de quelles entrées. C'est structurellement l'option B : `Kr u = Σ (K apex u)
Char` est un constructeur, et l'identité du concept raffiné est donnée par l'Apex dont il est tiré et
par la caractéristique qui l'en découpe. Le *power type-builder* de BORO et notre `PT` sont la même
pièce ; `refine` est leur constructeur dérivé.

### Le vrai écart, et il n'est pas métaphysique

La mesure du noyau en désigne deux, tous deux techniques et tous deux dans notre code.

**a. `⊏` n'exige pas l'injectivité.**

```agda
subTypeOf-fromCoercion : ∀ {u} {c d : ClassOfElement u} → (c → d) → c ⊏ d
```

**N'importe quelle fonction** fait un témoin de sous-typage. Pour BORO, une sous-classe est un
**sous-ensemble**. Pour nous, `c ⊏ d` dit seulement « il existe une coercion de `c` vers `d` ». C'est
de là que vient l'écart réel — et c'est aussi la racine mécanique des **417 témoins dégénérés**
mesurés sur le corpus, tous obtenus par `polySubTypeOf-identity`.

**b. `Char` n'est pas une famille de propositions.**

```agda
Char : ∀ {u} → K apex u → Set u          -- SysFEAT/Patterns/Keyword.agda:107
```

Si `Char c` n'est pas un `isProp`, alors `Σ (K apex u) Char` peut avoir **plus** d'éléments que
l'Apex — un par preuve — et `toApex = subTypeOf-fromCoercion proj₁` n'est pas une injection. Au sens
extensionnel, « le concept raffiné est un sous-type de son Apex » serait alors **faux**, quoi qu'en
dise le témoin.

### Point ouvert induit : le statut propositionnel de `Char`

La question métaphysique se ramène à une question décidable, à trancher quand P0.c rouvrira
`Refinement` sur un porteur quelconque.

**Exiger `isProp (Char c)` :**

- `toApex` devient un **plongement** : `Kr u` est un vrai sous-ensemble de `K apex u`, et le témoin
  de sous-typage dit enfin ce qu'il prétend dire ;
- en cubique, par extensionnalité propositionnelle, deux raffinements de même Apex dont les `Char`
  sont logiquement équivalents deviennent **égaux** — c'est exactement le critère de BORO, donc
  **aucune divergence ne subsiste** ;
- `ExtensionalCollapse` **échoue quand même**, parce que les caractéristiques d'`IndividualState` et
  de `WholeLifeIndividual` ne sont pas logiquement équivalentes. La discrimination vient de
  caractéristiques réellement différentes, non de la pertinence des preuves.

**Ne pas l'exiger :** on est strictement plus fin que BORO — on peut distinguer deux concepts
nécessairement co-extensionnels (le cas classique *rénés / cordés*) — mais il faut assumer que `⊏`
vers l'Apex n'est pas une inclusion.

**Dans les deux cas**, l'identité du **mot-clé** n'est pas celle du **type** : `Refinement` porte un
`name`, donc deux mots-clés restent distincts même si leurs `K` sont égaux. BORO identifie la
*classe* ; rien ne nous empêche de porter deux noms sur une même classe.

**Recommandation** : exiger `isProp`. C'est le seul des deux choix qui rende vrai l'énoncé que le
corpus écrit déjà 646 fois.
