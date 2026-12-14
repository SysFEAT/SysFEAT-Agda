# Évaluation — univers à la Tarski : séparer la classe réifiée (M1) de son extension (M0)

**Base :** `a1fe6b8`, 2026-12-14. Toutes les affirmations ci-dessous sont type-checkées.
**Sondes :** `reports/tarski-probes/` (4 doivent passer, 2 doivent échouer).
**En rapport avec :** ADR-2 (Option B), ADR-2a (critère de l'Apex), étape 2.c (`isProp`), `porteur-apex-sur-Car.md`.

## Verdict

**La proposition est juste, et elle est meilleure que l'Option B que j'avais éprouvée.** Elle nomme
correctement le problème : le corpus est aujourd'hui un univers **à la Russell**, et l'effondrement
`Car ≡ Engine` en est la conséquence nécessaire, pas un accident de génération.

Deux réserves, l'une théorique et tranchable, l'autre pratique et chiffrée (§5, §6).

---

## 1. Le diagnostic sous-jacent est exact, et vérifiable en deux lignes

La fondation du corpus est, littéralement :

```agda
Element u        = Set u                      -- UpperOntology/0eb93b276855b2c1.agda:29
ClassOfElement u = Element (lsuc u)           --                                   :34
```

**Une classe *est* un univers.** Appartenir à une classe, c'est être un type de cet univers ;
l'appartenance est un jugement de typage. C'est la définition même d'un univers à la Russell.

Or un type d'un univers n'a pas d'identité au-delà de ses habitants. Donc dès que deux concepts sont
définis par alias vers le même type — ce qui est le cas **387 fois sur 389** — ils sont le même. La
mesure « 387 alias contre 2 caractéristiques » n'est pas un défaut du générateur HOPEX : c'est ce que
la fondation rend inévitable. Le générateur ne pouvait pas faire autrement.

La proposition est exactement le passage de Russell à **Tarski** : une classe devient un *code*, un
habitant d'un type de codes ; l'appartenance devient un *prédicat* ; et le décodage `⟨_⟩` devient
explicite. Le nom donné à la proposition est le bon.

## 2. Ce qui est vérifié

Sonde `Probe-Tarski.agda` — compile intégralement contre l'ontologie réelle :

| | vérifié |
|---|---|
| le noyau (`AgentClass`, `⟨_⟩`, `_∷ᵀ_`) compile sur le vrai `IndividualAgent` | ✔ |
| `Car ≡ Engine` **rejeté** : `CarPred x != EnginePred x` | ✔ (`Probe-TMF1`) |
| preuve d'appartenance d'une classe refusée pour une autre | ✔ (`Probe-TMF2`) |
| l'apex reste calculable : `apex C = fst` | ✔ |
| `⊑-refl`, `⊑-trans`, `⊑-coerce` **prouvés**, sans axiome | ✔ |
| l'appartenance est une proposition : `isProp (x ∷ᵀ C)` | ✔ |
| le porteur se **paramètre** : `Class {a} (A : Set a) (u : Level)` | ✔ (`Probe-TarskiGen`) |
| la tour multiniveau se construit : `MetaCode v = Class ⟦ C ⟧ v`, avec redescente vers l'apex | ✔ |
| **`Linkage` accepte les codes sans modification du noyau** | ✔ (`Probe-TarskiRel`) |

Ce dernier point méritait vérification, car le snippet écrit `carComposedOfEngine : Car —⟨
classOfHolonymy ⟩→ Engine` alors que `Car : AgentClass` n'est plus un `ClassOfEntity`. Il se trouve
que `Linkage (S : Element u) (T : Element v)` accepte n'importe quel `Set u`, et `AgentClass : Set₁ =
Element (lsuc lzero)`. **Donc la machinerie relationnelle survit telle quelle** — il suffit de la
rebaser de `ClassOfEntity u` vers `AgentClass`. C'est une bonne nouvelle non triviale.

## 3. L'argument décisif, que l'Option B n'avait pas : l'instanciation multiple

C'est là que la proposition dépasse le `Refined` que j'avais testé, et c'est le point à retenir.

Sous `Refined`, un habitant est une **paire**. Un individu appartenant à deux classes donne donc deux
paires distinctes, sans identité canonique entre elles : il faut une coercion, et rien ne garantit
qu'elle préserve l'individu.

Sous Tarski, l'individu reste **nu** et les preuves sont séparées :

```agda
myCarPeugeot : IndividualAgent
inst-car     : myCarPeugeot ∷ᵀ Car
inst-capital : myCarPeugeot ∷ᵀ CapitalAsset     -- même individu, deuxième classe
```

Et le partage se **prouve** (`Probe-TarskiShared.agda`, accepté) :

```agda
sharedCarrier : apex Car viewAsCar ≡ apex CapitalAsset viewAsCapital
sharedCarrier = refl
```

**Un individu, plusieurs classifications, une seule identité.** C'est précisément ce que l'héritage
multiple demande au niveau M0, et c'est hors de portée de l'Option B. Même remarque pour les
relations : `myPhysicalAssembly` relie `myCarPeugeot` à `myEngineV6` sans mentionner ni `Car` ni
`Engine` — l'assemblage physique tient entre les choses, pas entre leurs classifications. C'est
sémantiquement juste, et ce n'était pas obtenable en emballant les instances.

## 4. Le gain de niveaux, qui n'était pas annoncé

L'instanciation actuelle est (`UpperOntology/e8b2f7c7673d36d1.agda:174`) :

```agda
_∷ₑ_ : ∀ {u v} (e : Entity u) (c : ClassOfEntity v) → Set (lsuc (lsuc (u ⊔ v)))
```

**Deux niveaux au-dessus des arguments.** C'est la source de l'inflation qui produit les
`UnequalSorts` et `UnequalLevel` du corpus. Sous Tarski, `x ∷ᵀ C = fst (pred C x)` atterrit **au
niveau du prédicat**, soit `Set` quand le prédicat est en `Set` — et `⟨ C ⟩` au niveau du porteur.

Autrement dit la proposition ne fait pas que régler l'identité : elle **désinflationne l'arithmétique
de niveaux**. C'est un argument que le texte ne revendique pas et qui pèse lourd, vu que les défauts
de niveau sont la première cause d'échec du type-check.

Réserve honnête : le gain n'est pas magique. Dans la version générique, `MetaCode v = Class ⟦ C ⟧ v`
exige `Set (a ⊔ u ⊔ lsuc v)` et non `Set (a ⊔ lsuc u ⊔ lsuc v)` — je me suis fait reprendre par Agda
sur ce point. Les niveaux restent à tenir à la main ; ils deviennent seulement **justes et bas** au
lieu d'inflationnistes.

## 5. Réserve n°1 — `hProp` tranche une question ouverte

Écrire `pred : IndividualAgent → hProp ℓ-zero` n'est pas un choix d'emballage : c'est **décider
l'étape 2.c**. Avec `isProp`, `⟨ C ⟩ ↪ A` est un plongement, le raffinement n'ajoute aucune entité,
et deux preuves d'appartenance ne distinguent jamais deux individus (vérifié : `instIrrelevant`).
C'est la lecture extensionnelle, conforme à BORO.

Ce qui est donc **forclos** : qu'une sous-classe ajoute de la structure. Pas de `Car` ayant un état
propre au-delà de l'individu porteur. Je crois ce choix correct pour une ontologie d'entreprise — mais
il doit être acté dans un ADR, pas glissé dans une signature. C'est la seule chose de la proposition
qui ne soit pas gratuite.

## 6. Réserve n°2 — le coût de migration, chiffré

**Les 789 témoins changent tous de forme.** Répartition réelle (`census-perimeter-a1fe6b8-witnesses.csv`) :

| famille | nombre | sort sous Tarski |
|---|---:|---|
| `polySubTypeOf-identity` | 405 | **cassent** — vides aujourd'hui |
| `POSTULATE` | 220 | migrent tels quels (un postulat reste un postulat) |
| `trivialPolySubTypeOfEntity` | 92 | **cassent** — vides aujourd'hui |
| `trivialPolySubTypeOf` / `subTypeOf-identity` | 11 | **cassent** |
| construits par coercion (`*-fromCoercion`) | 12 | migrent vers `⊑-coerce` |
| autres | 49 | à examiner |

Soit **508 témoins (64 %) qui cassent** — et il faut le dire franchement : ils cassent parce qu'ils ne
prouvent rien aujourd'hui. `polySubTypeOf-identity` sur deux alias du même type, c'est la réflexivité
déguisée. Les perdre, c'est découvrir qu'on ne les avait jamais eus. Mais 508 lignes à reproduire ou à
repostuler restent 508 lignes.

Et il faut toucher le **générateur HOPEX** : chaque concept passe de `Car = IndividualAgent` à un
prédicat postulé plus une valeur d'enregistrement, soit 389 concepts × 2–3 lignes. Mécanique, mais
c'est le vrai travail.

Trois détails de surface relevés en montant les sondes, à corriger dans le texte :

- **`hProp` n'est pas en portée.** `sysfeat-mathfunctions.agda:16` n'importe que `isProp`. Il faut
  l'ajouter à la liste `using`, ou reconstruire `Σ (Set u) isProp` à la main (ce que font les sondes).
- **`Σ[ x ∈ A ]` n'est pas en portée** non plus — `Σ-syntax` n'est pas importé. Écrire `Σ A (λ x → …)`.
- **`ℓ-zero` n'existe pas ici** : le corpus utilise `lzero` d'`Agda.Primitive`.
- **`_∷ₑ_` et `MetaClass` sont déjà pris** (`e8b2f7c7673d36d1.agda:174`, `e27801e868f17024.agda:36`).
  La migration est donc un **remplacement** dans le noyau, pas un ajout — ce qui est cohérent, mais
  signifie qu'il n'y a pas de cohabitation possible entre l'ancien et le nouveau `∷ₑ`.

## 7. Ce que la proposition règle du fil directeur

| ambiguïté OO | statut |
|---|---|
| **héritage multiple** | réglé en M1 (entailment de prédicats, `⊑-trans` prouvé) **et en M0** (un individu, plusieurs preuves, identité partagée prouvée) |
| **interface** | réglé par `hProp` : `⟨ C ⟩` est un plongement, donc `C` est un prédicat, donc une interface |
| **porteur** | réglé et **renforcé** : l'apex devient le paramètre `A` du code, lisible dans le *type* de la classe, et reste la projection `fst` sur l'extension |
| **multiniveau** | réglé par la tour `Class ⟦ C ⟧ v`, avec redescente vers l'apex ; les M-niveaux deviennent des niveaux d'univers |

Les quatre axes du fil directeur sont couverts par une seule construction. Aucune des alternatives
examinées jusqu'ici n'en couvrait plus de deux.

## 8. Recommandation

**Adopter, en trois temps.**

1. **Trancher `isProp` par ADR** (§5). C'est la seule décision irréversible et elle précède tout.
2. **Monter le noyau générique** — la version paramétrée de `Probe-TarskiGen.agda`, pas celle qui
   fige `IndividualAgent` — dans `SysFEAT/UpperOntology/`, à côté de l'ancien, sous des noms neufs.
   Prouver `⊑-refl`, `⊑-trans`, `⊑-coerce` (fait), puis `powertype-closure`.
3. **Migrer par strate, pas d'un bloc** : l'Upper Ontology d'abord, qui a 7 échecs et porte le noyau ;
   le SOF ensuite ; le C-SOF en dernier, car il hérite de la structure du SOF et sert ainsi de test
   de la déclinaison.

Deux préalables pratiques, indépendants de cette décision et déjà identifiés : les défauts n°2 et n°3
du générateur (40 des 65 échecs) et la régression `make_classOfRelation`. Migrer un corpus qui ne
compile pas à 100 % rendrait impossible de distinguer les échecs de migration des échecs préexistants.

---

*Sondes reproductibles : `reports/tarski-probes/`, à type-checker avec*
`agda --transliterate --library-file=%APPDATA%\agda\libraries <fichier>`.
*`Probe-TMF1` et `Probe-TMF2` doivent échouer ; les quatre autres doivent passer.*
