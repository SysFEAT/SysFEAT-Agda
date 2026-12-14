# Porteur / Apex — la proposition mise à l'épreuve de l'exemple Car

**Base :** `a1fe6b8`, 2026-12-14
**En rapport avec :** ADR-2 (Option B), ADR-2a (critère de l'Apex), étape 2.c (`isProp (Char c)`)

L'exemple Car est le plus petit modèle utilisateur du corpus : une voiture, un moteur, et le lien de
composition entre les deux. Il tient en six lignes, ce qui en fait le banc d'essai idéal pour la
question du porteur.

---

## 1. L'état actuel : la voiture **est** le moteur

Le modèle, tel qu'écrit :

```agda
Car    : AgentType         Engine : AgentType
Car    = IndividualAgent   Engine = IndividualAgent
```

Vérifié par type-check contre l'ontologie de `a1fe6b8` — le module compile, et les trois égalités
suivantes passent **par `refl`** :

```agda
collapse  : Car ≡ Engine           ;  collapse  = refl   -- accepté
upToAgent : Car ≡ IndividualAgent  ;  upToAgent = refl   -- accepté

myCarAsEngine : Engine
myCarAsEngine = myCarPeugeot                             -- accepté
```

Ce n'est pas une ressemblance : `Car` et `Engine` sont **définitionnellement le même type**, et une
instance de l'un est acceptée partout où l'on attend l'autre. Le vérificateur ne distingue pas une
voiture d'un moteur.

Conséquence sur la relation de composition : `carComposedOfEngine : Car —⟨ classOfHolonymy ⟩→ Engine`
est une relation d'un type vers lui-même. **Le « composé de » ne compose rien.**

C'est le ratio du recensement — **387 alias contre 2 caractéristiques** — rendu palpable. La
déclinaison `Car = IndividualAgent` renomme ; elle ne différencie pas. Sur 389 concepts du corpus, le
même diagnostic vaut 387 fois.

## 2. La proposition appliquée : porteur + caractéristique

Même modèle, chaque concept devenant un porteur muni d'une caractéristique — la forme d'Option B,
`Kr u = Σ (K apex u) Char` :

```agda
postulate
  CarChar    : IndividualAgent → Set
  EngineChar : IndividualAgent → Set

record Refined (Char : IndividualAgent → Set) : Set₁ where
  field  carrier : IndividualAgent
         char    : Char carrier

Car    = Refined CarChar
Engine = Refined EngineChar
```

Les deux effondrements sont alors **rejetés**, et pour la raison exacte :

```
Car ≡ Engine           →  CarChar x != EngineChar x of type Set
myCarPeugeot : Engine  →  CarChar x !=< EngineChar x of type Set
```

C'est bien la caractéristique, et elle seule, qui sépare les deux concepts.

## 3. Le point décisif : l'Apex survit

La crainte légitime serait qu'en ajoutant une caractéristique on perde le calcul du porteur. Il n'en
est rien :

```agda
apexOfCar    : Car    → IndividualAgent  ;  apexOfCar    = carrier
apexOfEngine : Engine → IndividualAgent  ;  apexOfEngine = carrier
```

**Le porteur reste la première projection.** Ajouter un `Char` ne coûte pas l'Apex : il le rend
seulement non trivial. Aujourd'hui l'Apex d'un concept *est* le concept, puisque tout est alias ;
demain il en est la projection, ce qui est précisément ce que le critère ADR-2a voulait dire.

## 4. Ce que cela règle

Le critère ADR-2a — *l'Apex est l'axe qui détermine le porteur* — passe de **sous-déterminé** à
**décidable**.

Sous-déterminé aujourd'hui : 57 concepts déclarent au moins deux parents structurels, et **aucun**
n'a de parents que le vérificateur sache distinguer (50 définitionnellement égaux, 7 après décalage
de niveau). Le critère ne tranche rien parce qu'il n'y a rien à trancher.

Avec un `Char`, `Car` et `Engine` se distinguent ; par le même mécanisme, les deux parents de
`ConceptualAgent` — `AgentType` et `ConceptualOperatingAsset`, aujourd'hui tous deux
`ClassOfBoundedIndividual` — se distingueraient aussi. **L'exemple Car confirme sur un cas concret ce
que `P0a-perimeter-890a5f0.md` §5 établissait par la mesure : l'étape 1 (héritage multiple) se résout
par l'étape 2.c, pas à côté d'elle.**

## 5. Le coût, et pourquoi il est déjà payé

L'objection portée dans `P0a-perimeter-890a5f0.md` §5 était que donner un `Char` réel casserait les
contournements de cycles, tous fondés sur l'égalité définitionnelle des alias — typiquement
`AgentType = OperatingAssetType`, qui permettait de détourner un import sans rien changer au sens.

Or les deux cycles Process/Agent viennent d'être réglés **en retirant des arêtes**, pas en
substituant des alias : `ConceptualBehavior` a simplement cessé d'importer `ConceptualAgent`. Ce coût
n'est donc plus à payer sur ces deux cycles. Il reste à vérifier pour le cycle du SOF, réglé par
substitution en `ff967ec`.

## 6. Aucune dépendance nouvelle

La chaîne d'imports du corpus apporte déjà `Cubical.Data.Sigma` et `Cubical.Foundations.Prelude`
(via `UpperOntology/sysfeat-mathfunctions.agda`). `Σ`, `≡` et `refl` sont en portée dans tout module
du SOF. **Option B ne demande pas d'ajout à `sysfeat.agda-lib`.**

## 7. Reste à trancher : `isProp (Char c)`

La démonstration ci-dessus laisse `Char` libre. Le point ouvert issu de l'éclaircissement BORO
demeure : faut-il exiger `isProp (Char c)` ?

- **Avec** : `Σ (K apex u) Char` est un plongement, le raffinement ne crée pas d'entités nouvelles —
  `Car` est un prédicat sur les `IndividualAgent`, donc une *interface*, et l'extensionnalité de BORO
  est respectée.
- **Sans** : le raffinement ajoute de la structure — `Car` est une *sous-classe*, et deux voitures
  peuvent différer par leur `char` à porteur égal.

Sur l'exemple Car, la question est concrète : deux `myCarPeugeot` partageant le même
`IndividualAgent` mais deux `char` distincts sont-ils une même voiture ou deux ? À trancher quand
P0.c rouvrira `Refinement` sur un porteur arbitraire.

---

*Sondes de vérification dans `reports/car-probes/` si elles sont versées au dépôt ; sinon elles sont
reproductibles à l'identique depuis les extraits ci-dessus. Les deux cas de rejet du §2 ont vocation
à rejoindre `SysFEAT/Test/MustFail/` aux côtés de `ExtensionalCollapse.agda`.*
