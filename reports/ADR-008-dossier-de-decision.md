# ADR-8 — Dossier de décision : forme générée d'un concept ordinaire

**Pour :** ADR-001, dernière décision.
**Base de mesure :** `origin/main` @ `4faef24`, UpperOntology + SOF, via `scripts/apex-census.py`.
**Décisions amont applicables :** ADR-1 (3ᵉ amendement : `MetaClass` est l'ancre), ADR-2
(Σ n'a qu'un support ; mixins pour les parents secondaires et les aspects), ADR-6a (les
caractéristiques sont des **paramètres de module**, alternative A).

---

## 1. La question

Sous l'option B, un concept ordinaire — ni mot-clé structurel, ni relation — cesse d'être un alias
pour devenir `Σ (Apex u) Char`. **Quelle forme le générateur émet-il ?**

Trois sous-questions s'y rattachent :

- **8a** — la forme elle-même : `refine` nu, un `record` de surface, ou les deux ?
- **8b** — le **type déclaré** : on le garde nommé, ou on le dérive du mot-clé ?
- **8c** — la dualité **ancré / quantifié** : une forme ou deux ?

---

## 2. Faits mesurés

### 2.1 Le point de départ est à zéro

```
316 concepts   239 modules
  alias   314      (aucune caractéristique, aucun Σ, aucun record)
  set       2      (Element, ClassOfElement)
```

`record`, `data` et `Σ` n'apparaissent que dans la machinerie `Linkage`. **Il n'existe aujourd'hui
aucun concept raffiné** : ADR-8 décide donc une forme qui n'a pas de précédent dans le corpus, et
toute forme choisie sera, au moment du pilote, la seule.

### 2.2 `GetApex` calcule déjà l'Apex correctement

Sur les 273 concepts portant un parent structurel déclaré :

| Le corps nomme… | Concepts |
|---|---|
| un parent déclaré — ce parent **change** le porteur | 119 |
| un ancêtre partagé — tous les parents **partagent** le porteur | 143 |
| ni l'un ni l'autre (résidu, cf. delta `4faef24`) | 11 |

C'est le critère d'ADR-2a, implémenté. **Conséquence directe pour ADR-8 :** l'Apex est partagé par
toute une branche, pas propre à chaque concept. La forme générée doit donc permettre à *plusieurs*
concepts frères de se raffiner **sur le même Apex**, et l'écart entre eux passe par `Char`.

### 2.3 Le type déclaré est une position **surchargée**

| Nature du type déclaré | Concepts | Noms distincts |
|---|---|---|
| **powertype de domaine** (`BoundedIndividualMetaClass`, `WholeLifeClass`, `PropertyType`…) | **149** | 46 |
| **annotation d'ordre générique** (`ClassOfMixedOrderEntity`, `MetaClass`, `ThirdOrderClass`…) | **148** | 12 |
| aucun espace nommé (`Set …`, `Linkage …`) | 19 | — |

Les 12 noms génériques portent 148 déclarations, dont `ClassOfMixedOrderEntity` à lui seul **71**.
Ces 148 n'énoncent rien que la signature ne dise déjà : « ce concept est une classe d'entités
mixed-order au niveau u ». Les 149 autres désignent un **vrai espace de déclaration**.

Il y a **58 espaces de déclaration distincts**, dont **53 sont eux-mêmes déclarés dans un autre** :
les espaces forment une tour, pas une liste plate.

### 2.4 La dualité ancré / quantifié est mesurée

| | Ancré (`abs:k`) | Quantifié (`u+k`) |
|---|---|---|
| UpperOntology | 34 | 56 |
| SOF | 134 | 92 |
| **total** | **168** | **148** |

### 2.5 Le noyau actuel coûte trois noms et une pile de modules

`SysFEAT/Patterns/Keyword-SOF-Sample.agda` est la seule forme qui type-checke aujourd'hui. Pour
**un** concept elle demande : un `Refinement`, un `Keyword` suffixé `…KW`, le nom public, un
paramètre de module pour `Char` et un paramètre de module pour l'obligation `reflect` — ce dernier
forçant un **module imbriqué par cran** de la tour :

```agda
module Upper (reflect-Individual : …) where
  IndividualKW = refine EntityKW rIndividual reflect-Individual
  module Bounded (reflect-Bounded : …) where
    BoundedIndividualKW = refine IndividualKW rBounded reflect-Bounded
    module SOF (reflect-Agent : …) (reflect-Process : …) where
      IndividualAgentKW = refine BoundedIndividualKW rAgent reflect-Agent
```

Sur 316 concepts cette forme est inexploitable : elle produirait une pile de modules de profondeur
égale à la hauteur de la tour, et 316 noms `…KW` en plus des 316 noms publics.

### 2.6 Deux contraintes déjà actées

- **`Refinement` doit porter sur un porteur, pas sur un `Keyword`** (prérequis de P0.c). Aujourd'hui
  `record Refinement (apex : Keyword)` exige un mot-clé en Apex, donc un concept non promu ne peut
  pas être raffiné : la chaîne `AgentType → HumanAgent → Person` est inexprimable alors que
  `HumanAgent` n'est pas un mot-clé et que `Person` l'est.
- **Critère de mot-clé** : un concept est un mot-clé *si et seulement si* le DSL permet d'y déclarer
  directement, c'est-à-dire s'il possède un `PT`. Le corpus en désigne **58** candidats (§2.3).

---

## 3. Alternative α — `refine` nu

Ce que le générateur émet pour `AgentType`, raffinement de `OperatingAssetType` :

```agda
rAgent : Refinement OperatingAssetTypeKW
rAgent = record { name = "Agent Type" ; Char = IsAgent }

AgentTypeKW : Keyword
AgentTypeKW = refine OperatingAssetTypeKW rAgent reflect-Agent

AgentType : ClassOfEntity (lsuc lzero)
AgentType = PT AgentTypeKW lzero
```

**Pour.** Zéro code de noyau à écrire : c'est la forme déjà vérifiée `--safe`. `PT`, réflexivité,
clôture du powertype et témoins de sous-typage sont tous **dérivés**, donc non postulés.

**Contre.** Trois noms par concept, un suffixe `…KW` que tu as explicitement voulu éviter, et la
pile de modules de §2.5. Le lecteur ne voit pas le concept, il voit sa plomberie.

---

## 4. Alternative β — `record` de surface seul

```agda
record AgentType (u : Level) : Set (lsuc u) where
  constructor mkAgentType
  field
    carrier        : OperatingAssetType u
    characteristic : IsAgent carrier

st-…-… : ∀ {u} → AgentType u ⊏ₑ OperatingAssetType u
st-…-… = subTypeOfEntity-fromCoercion AgentType.carrier
```

**Pour.** Un seul nom, lisible, proche du polymorphisme OO. Le témoin de sous-typage devient une
**projection**, donc fidèle : c'est le remède direct aux 418 témoins dégénérés. Les champs nommés
`carrier` / `characteristic` lisent tout seuls.

**Contre.** `PT`, la réflexivité et la clôture du powertype **disparaissent**. Les 45 témoins `∷ₚₑ`
et les deux témoins de clôture devraient être re-postulés à la main — ce qui rouvre précisément ce
qu'ADR-6 cherche à fermer. Et rien ne garantit plus qu'un `record` quelconque soit un mot-clé :
le critère de §2.6 n'est plus vérifiable par le typeur.

---

## 5. Alternative γ — surface `record`, noyau en dessous *(recommandée)*

Le générateur émet le `record`, et une **macro de création** à la manière de `make_Relation` en
dérive le `Keyword` :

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
tour à travers cette équivalence. Le mot-clé reste **dérivé**, donc `PT`, réflexivité et clôture
sont conservés — mais le lecteur, le générateur et les témoins travaillent sur le `record`.

**Pour.** On garde les deux propriétés qui comptent : la lisibilité de β et la dérivation de α. Un
seul nom public, plus un nom de mot-clé **seulement là où le concept est promu** — donc 58 fois et
non 316. La promotion devient orthogonale au raffinement, ce qui est exactement ce que demande le
prérequis de P0.c : on raffine librement (`HumanAgent`), on promeut là où le DSL autorise une
déclaration directe (`Person`, `SocialGroup`).

**Contre.** `make_Keyword` est à écrire et à prouver — c'est le cœur du travail de P0.c, et la
seule pièce de noyau neuve. Le transport à travers `≃` doit être explicite ; en cubique il l'est.

**Coût estimé :** une fonction de noyau, plus l'ouverture de `Refinement` sur un porteur quelconque.

---

## 6. Les deux sous-décisions

### 8b — le type déclaré

Trois options :

- **i** garder le nom tel quel (`AgentType : AgentMetaClass`) ;
- **ii** le dériver du mot-clé (`AgentType = PT AgentTypeKW lzero`) ;
- **iii** **mixte, selon la mesure de §2.3** : les **148** annotations d'ordre génériques tombent —
  la signature `record C (u : Level) : Set (lsuc u)` les énonce déjà — et les **149** powertypes de
  domaine deviennent `PT k u`, donc vérifiés au lieu d'être nommés.

(iii) est la seule option qui s'appuie sur une mesure. Elle supprime 148 noms sans rien perdre, et
transforme 149 affirmations en théorèmes.

### 8c — ancré / quantifié

Le corpus porte 168 concepts ancrés et 148 quantifiés. **Une seule forme suffit** : le `record` est
toujours émis quantifié, et un concept ancré est son **instanciation**.

```agda
record WholeLifeIndividual (u : Level) : Set (lsuc u) where …   -- forme unique, quantifiée

WholeLifeIndividual₀ : Set₁                                      -- cran ancré, à la demande
WholeLifeIndividual₀ = WholeLifeIndividual lzero
```

C'est l'application littérale du 3ᵉ amendement d'ADR-1 : la famille quantifiée est l'ancre, les
crans ancrés sont des noms de commodité découpés à la demande, sans contrainte d'exhaustivité. Le
générateur n'émet donc **pas deux gabarits**, contrairement à ce qu'ADR-1 supposait.

---

## 7. Recommandation

| Sous-décision | Recommandation |
|---|---|
| **8a** | **γ** — le générateur émet le `record` ; `make_Keyword` en dérive la tour. |
| **8b** | **iii** — les 148 annotations d'ordre tombent, les 149 powertypes deviennent `PT k u`. |
| **8c** | **une seule forme**, quantifiée ; les crans ancrés sont des instanciations. |

Et deux conventions de nommage à trancher avec :

- champs du `record` : `carrier` / `characteristic` (cf. le travail de vocabulaire) ;
- pas de suffixe `…KW` sur les 316 concepts ; un nom de mot-clé **uniquement** pour les concepts
  promus. Reste à choisir ce nom — `AgentTypeKeyword`, ou le nom nu avec le `record` suffixé.

---

## 8. Ce que le pilote devra démontrer

Le recensement sert de test d'acceptation. Après le pilote P0.c sur une branche réelle :

1. la cellule « raffinement » du tableau à quatre cases **cesse d'être à zéro** ;
2. la classe d'effondrement de 166 membres **se scinde** ;
3. `SysFEAT/Test/MustFail/ExtensionalCollapse.agda` et `ConceptIsBareSet.agda` **basculent de
   PENDING à PASS** ;
4. les témoins de sous-typage du pilote sont des **projections**, non des `polySubTypeOf-identity` ;
5. le nombre de postulats du pilote **ne croît pas** : `Char` et `reflect` sont des paramètres de
   module (ADR-6a), et tout le reste est dérivé.
