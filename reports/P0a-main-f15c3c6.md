# P0.a — conséquences des mises à jour UO / SOF / C-SOF (`f15c3c6`)

**Base :** `f15c3c6` (merge PR #155), `origin/main` au 2026-12-29
**Périmètre :** `scripts/scope.txt` — `UpperOntology` + `SOF` + `C-SOF`
**Référence précédente :** `a1fe6b8` (`P0a-main-a1fe6b8.md`), 2026-12-14

52 commits. 92 fichiers `SOF`, 30 `UpperOntology`, 26 `C-SOF` — et **98 fichiers `R-SOF`**, hors
périmètre (§7). Thème dominant : la méréologie (`MemberIndividual`, `AggregateHolonymyType`,
`TemporalPart`, `AgentPart`, `MemberAsset`), plus « Fixing Ordering of Relation » et l'arrivée de
`COMMITMENTS.md`.

---

## 0. Type-check : 212 → 237 passés, 65 → 50 échecs

```
scripts/check.sh --each            (scope: UpperOntology SOF C-SOF)
-- passed: 237   failed: 50   pending: 0   skipped: 31
```

| | `a1fe6b8` | `f15c3c6` |
|---|---:|---:|
| **passed** | 212 | **237** |
| **failed** | 65 | **50** |
| `UnequalTerms` | 27 | 26 |
| **`UnsolvedMetaVariables`** | 15 | **0** |
| `ClashingDefinition` | 7 | 6 |
| `NotInScope` | 4 | 6 |
| `UnsolvedConstraints` | 3 | 3 |
| `UnequalSorts` | 3 | 3 |
| `UnequalLevel` | 3 | 3 |
| `CyclicModuleDependency` | 3 | 3 |
| échecs `SOF` / `C-SOF` / `UO` | 47 / 11 / 7 | **32 / 11 / 7** |

### Le défaut n°3 est corrigé

`UnsolvedMetaVariables` tombe de 15 à **0**, et `SOF/0eb95db46855bdd5` (`ModelLexicalScope`) disparaît
de la liste des fautifs. C'était l'implicite manquant de `scopedBuildingBlock {u v}` décrit dans
`P0a-perimeter-890a5f0.md` §8 — réglé par le travail « Fixing Ordering of Relation ». **Les 15 échecs
sont tous les 15 récupérés** : la totalité du recul SOF (47 → 32) vient de là.

### Le défaut n°2 vaut désormais la moitié du reste

| module fautif | échecs | erreur | statut |
|---|---:|---|---|
| `SOF/83f8933a67407206` (`GovernancePropertyType`) | **25** | `UnequalTerms` :21.26-49 | **défaut n°2, inchangé** |
| `SOF/ca3513af5fc59413` (`ObjectFlow`) | 4 | `ClashingDefinition` :36.1-11 | doublon |
| `UpperOntology/cd90d8756ae17cc9` | 3 | `UnequalSorts` :33.27-45 | bug amont connu |
| `SOF/0eb95f1b6855bf64` | 3 | `NotInScope` :45.97-119 | **nouveau** |
| `C-SOF/346a3677655b5325` | 3 | `UnequalLevel` :33.40-62 | |
| `SOF/d745ed256aa38edc` | 2 | `NotInScope` :45.86-104 | **nouveau** |
| `C-SOF/855a872c…` + `855a8750…` | 3 | `CyclicModuleDependency` | cycle `ConceptDomainGroup` |
| `UpperOntology/f69619236a0f8dcd` | 1 | `NotInScope` :24.78-98 | bug amont connu |
| `SOF/8f46e8eb64b7719a` | 1 | `UnequalTerms` :48.15-38 | |
| `C-SOF/362fc4365b3c39b8` | 1 | `ClashingDefinition` :50.3-95 | |
| `C-SOF/0626070868b25f1d` | 1 | `ClashingDefinition` :31.1-37 | **déclaration dupliquée, §4** |

`GovernancePropertyType` pèse **25 des 50 échecs restants**. C'est, de très loin, le geste le plus
rentable du corpus — et le dernier des trois défauts de générateur à ne pas avoir bougé.

Les deux `NotInScope` nouveaux (`0eb95f1b6855bf64`, `d745ed256aa38edc`, 5 échecs) sont apparus avec
cette vague : à examiner, ils sont probablement un effet de bord des renommages de méréologie.

Et le `ClashingDefinition` de `0626070868b25f1d:31` est exactement la déclaration dupliquée prédite au
§4 — le diagnostic est confirmé par le vérificateur.

### Les 7 échecs de l'Upper Ontology, inchangés

3 `UnequalSorts` (`cd90d8756ae17cc9`), 3 `UnsolvedConstraints` de la **régression
`make_classOfRelation`** (`d2b1093d6ab87cad`, `d2b109d66ab87e76`, `d2b1d3fd6ab779a3`, toujours en
échec), 1 `NotInScope` (`f69619236a0f8dcd`). Aucun des quatre n'a bougé depuis le 14 décembre.

## 1. Le document de référence est le vrai événement

`COMMITMENTS.md` (v0.1, 14 engagements ancrés `cmt-01`…`cmt-14`) tranche plusieurs questions que les
rapports précédents laissaient ouvertes. Trois en particulier :

**`cmt-02` répond au §4.a de `factorisation-vocabulaire.md`.** La dualité `Element` / `Entity` est un
**étagement délibéré** : le substrat de prédication est un cadre logique sans engagement ontologique,
l'ontologie commence à `Entity`. Ma « duplication sans frontière » devient une couche documentée. Et la
mesure le confirme : **tous les opérateurs du noyau sont à +0 témoin** sur ces 52 commits (`⊏` 10, `⊏⋆`
6, `⊏ₘ` 4, `⊏ₘₑ` 2, `∷` 2, `∷⋆` 3, `∷ₑ` 2, `∷ₚ` 1, `∷ₘ` 4, `∷ᵣ⋆` 1 — inchangés), pendant que la façade
absorbe toute la croissance. L'étagement est réel comme **discipline d'écriture**, même s'il reste un
alias définitionnel.

**`cmt-07` répond au §4.b.** « Classification, spécialisation et parthood sont déclarées de la même
manière à chaque ordre. » Le métaniveau n'est donc **pas** une quatrième ligne du tableau des
opérateurs : `⊏ₘ` et `⊏ₘₑ` devraient être les mêmes opérateurs un étage plus haut. La question est
tranchée, dans le sens de la factorisation.

**`cmt-10` répond à la question `isProp`** — et plus finement qu'un oui. Identité extensionnelle des
classes, *« à l'exception des classes sans instances propres […] dont l'identité est donnée par leur
définition »*. Donc il faut **deux régimes**, pas un.

## 2. L'exception de `cmt-10` n'est pas tenue par la formalisation

Les deux classes que `cmt-10` cite en exemple :

```agda
MixedOrderEntity u = Entity u          -- UpperOntology/6ef572f868f1366f.agda:46
AbstractEntity     = FirstOrderEntity  -- UpperOntology/3aca52346aa6418d.agda:24
```

Type-checké contre `f15c3c6` :

```agda
cmt10-exception-violee : AbstractEntity ≡ MixedOrderEntity lzero
cmt10-exception-violee = refl          -- ACCEPTÉ
```

**Les deux classes sans instances propres sont le même type.** L'identité « donnée par leur définition »
n'est donc pas réalisée : elles n'ont aucune identité distincte. L'engagement est énoncé, pas tenu.

Et ce point est **structurant pour le choix de noyau**, car il montre qu'il faut les deux régimes à la
fois :

- une classe *avec* instances propres doit être identifiée par son extension ;
- une classe *sans* instances propres doit être identifiée par sa définition.

Sous Tarski, un code `mkClass P` est distinct de `mkClass Q` dès que `P ≢ Q`, **même si les deux
extensions sont vides** : l'identité par définition vient gratuitement. Et l'identité extensionnelle,
là où `cmt-10` la veut, se *prouve* à partir de `hProp` + extensionnalité propositionnelle, que le
corpus a déjà via cubical. **Le noyau à la Tarski est le seul des deux examinés qui puisse porter les
deux régimes** — le noyau actuel, étant à la Russell, n'a que l'extensionnel, et l'exemple ci-dessus
montre ce que cela coûte.

C'est, à ce stade, l'argument le plus fort pour la proposition, et il sort du document du projet.

## 3. `cmt-07` : la non-bonne-fondation est énoncée, pas réalisée — et c'est heureux

`cmt-07` autorise les classes **non bien fondées** : *« une classe peut être une instance d'elle-même
(Class of Entity est une instance de Class of Entity) »*. La tour de Tarski étant **stratifiée par
construction**, c'était la dernière objection de fond à la proposition. Elle tombe.

Le témoin, tel qu'il est écrit (`UpperOntology/20702b2568e9694d.agda:227`) :

```agda
Element-isPowerInstanceOf-ClassOfElement : ∀ {u} → (Element u) ∷ₚ (ClassOfElement u)
Element-isPowerInstanceOf-ClassOfElement {u} =
  (ClassOfElement u , ( instanceOf-fromCoercion (λ A → Lift (lsuc u) A) , … )) , refl
```

Comme `ClassOfElement u = Element (lsuc u)`, l'énoncé réel est `Element u ∷ₚ Element (lsuc u)` : un
**décalage strict d'un niveau**, porté par une coercion `Lift` explicite. Ce n'est pas de
l'auto-instanciation, et ce n'est pas non bien fondé — Agda n'admettant d'ailleurs pas `X : X`.

**La tour de Tarski reproduit exactement cette forme** (`MetaCode v = Class ⟦ C ⟧ v`, avec redescente
vers l'apex, vérifié dans `Probe-TarskiGen.agda`). Rien à abandonner de ce côté.

### Le même écart que `cmt-10`, et il vaut d'être nommé

Deux des quatorze engagements affirment plus que l'Agda ne réalise : `cmt-07` annonce la non-bonne
fondation là où le code est strictement stratifié, `cmt-10` annonce une identité par définition qui
n'existe pas (§2).

Dans les deux cas l'écart joue **en faveur** du noyau à la Tarski : la formalisation est déjà
stratifiée (donc la tour ne retire rien) et lui manque déjà l'identité intensionnelle (donc Tarski
n'a rien à concéder, seulement à ajouter). Mais l'écart lui-même mérite d'être consigné, sous peine
que `COMMITMENTS.md` serve de référence pour des propriétés que le corpus ne porte pas.

### Et un troisième invariant déjà verrouillé

`Test/MustFail/SelfMetaInstance.agda` enregistre un défaut voisin, en termes plus durs que les miens :

```agda
selfAny : ∀ {v} {T : ClassOfElement v} → T ∷ₘ T
selfAny = metaInstanceOf-fromCoercion (λ x → x)
```

*« Meta-instantiation is today witnessed by the identity coercion, so EVERY class is a meta-instance of
itself and of anything else. »* C'est `subTypeOf-fromCoercion` transposé à l'instanciation, et c'est
déjà figé comme devant échouer après migration.

## 4. ADR-2a : pas de falsification — un bug du générateur

Le recensement signale `FALSIFICATION (>1 carrier-determining axis)` sur `IndividualStateConcept` et
`StateConcept`. **C'est un faux positif.** La cause, dans `C-SOF/0626070868b25f1d.agda` :

```agda
open import SysFEAT.C-SOF.229b34eb5b3f79d2 public -- ConceptualEntity
open import SysFEAT.C-SOF.229b34eb5b3f79d2 public -- ConceptualEntity   ← dupliqué

st-0626070868b25f1d-229b34eb5b3f79d2 : StateConcept ⊏ₑ ConceptualEntity
st-0626070868b25f1d-229b34eb5b3f79d2 = polySubTypeOf-identity
st-0626070868b25f1d-229b34eb5b3f79d2 : StateConcept ⊏ₑ ConceptualEntity   ← dupliqué
st-0626070868b25f1d-229b34eb5b3f79d2 = polySubTypeOf-identity
```

Le générateur émet **deux fois** le même import et **deux fois** la même déclaration de témoin. Le
recenseur compte alors deux axes porteurs et conclut à tort à une falsification d'ADR-2a.

C'est donc bien un défaut, mais pas celui annoncé : c'est un `ClashingDefinition` garanti. Étendue
mesurée, et elle est contenue : **2 modules** avec témoin dupliqué (`0626070868b25f1d`,
`0626079a68b25fd6`), **3 modules** avec import dupliqué. Tous dans la famille `StateConcept` du C-SOF.

Deux correctifs distincts : le générateur doit dédupliquer ; et `apex-census.py` doit dédupliquer avant
de conclure, sans quoi il continuera de transformer un doublon en réfutation d'ADR-2a. **Le critère
ADR-2a n'a toujours pas de contre-exemple.**

## 5. Mesures

| | `a1fe6b8` | `f15c3c6` |
|---|---:|---:|
| modules analysés | 282 | 292 |
| concepts | 389 | 409 |
| témoins | 789 | 833 |
| **alias / set** | 387 / 2 | **407 / 2** |
| dont implémentés dégénérés | 528 | 563 |
| dont postulés | 220 | 229 |
| dont cible == porteur | 146 | 169 |
| cycles d'import | 3 | 3 |
| concepts en double | 11 | **10** |

**Le ratio ne bouge pas : 407 alias contre 2 caractéristiques.** Vingt concepts de plus, et toujours
deux porteurs de contenu. C'est le même constat qu'au 14 décembre, et c'est ce que `ConceptIsBareSet`
teste désormais.

Croissance par périmètre : `SOF` +15 concepts, `UpperOntology` +5, `C-SOF` **+0** (70, inchangé — le
C-SOF s'est aligné sans grandir). Témoins : `⊏ₑ` +28, `⊏⋆ᵣ` +5, `⊏ₐₑ` +4, `∷ₚₑ` +4, `⊏⋆ₑ` +3.

## 6. Les trois cycles sont inchangés, et l'un viole l'étagement

| cycle | statut |
|---|---|
| agrégateurs UO ↔ SOF (12 modules) | présent |
| `ConceptDomainGroup ↔ ConceptDomainFamily` (C-SOF) | présent |
| `Terminology` (UO) ↔ `Enterprise Glossary` (C-SOF) | présent |

Le troisième mérite d'être nommé pour ce qu'il est : l'agrégateur `Terminology` de l'**Upper Ontology**
importe l'agrégateur `Enterprise Glossary` du **C-SOF** (`sysfeat-domain-c0ada1f76b16a875.agda:17`).
C'est l'Upper Ontology qui dépend de deux couches en dessous d'elle — une violation d'étagement au sens
de `cmt-02`, et non un simple cycle. Même nature que l'arête critique du cycle à 12 modules.

## 7. Deux angles morts du harnais

**`R-SOF` a reçu 98 fichiers et n'est pas mesuré.** C'est le périmètre le plus modifié de ces 52
commits, et `scripts/scope.txt` ne le contient pas. Soit le R-SOF entre dans le périmètre — et il faut
s'attendre à ce qu'il reproduise la structure du SOF un niveau plus loin, comme le C-SOF l'a fait — soit
il est explicitement hors sujet et `scope.txt` doit le dire.

**Le recensement compte des relations comme des concepts.** `ConnectionAntecedent` et
`ConnectionConsequent` (`UpperOntology/23d5eaba68515533.agda:27,30`) sont des `Linkage`, pas des
classes, et apparaissent pourtant dans les 409 concepts avec un porteur enraciné sur `make_Linkage`.
Le chiffre de 409 est donc légèrement surévalué, et le ratio alias / caractéristique porte sur un
ensemble un peu plus large que les seules classes. À corriger avec le §4.

## 8. Ce qui reste ouvert, inchangé

- **La régression `make_classOfRelation`** (`6c19193`) est **toujours présente** dans les trois fichiers
  `d2b1093d6ab87cad`, `d2b109d66ab87e76`, `d2b1d3fd6ab779a3`.
- Les étiquettes `subTypeOf` / `polySubTypeOf` identiques, et la casse `Aspect Subtyping` /
  `Aspect SubTyping`.
- `apex-census.py` ne vérifie toujours pas qu'un témoin respecte la contrainte de son opérateur.

## 9. Du neuf côté tests

`Sample-Car.agda` **est réparé** : il importe désormais `SysFEAT.SOF.9e3837e46192fcad` et compile.
`Car` et `Engine` restent tous deux `IndividualAgent` — l'effondrement est conservé comme
illustration, ce qui est le bon choix.

`SysFEAT/Test/MustFail/` compte maintenant **7 tests négatifs** (`ConceptIsBareSet`,
`DownwardReflexiveEdge`, `ExtensionalCollapse`, `MixedOrderRename`, `RelationalCollapse`,
`SelfMetaInstance`, `TrivialSubType`), et `check.sh` sait les exécuter (`--must-fail`), un fichier
MustFail qui compile étant compté en échec.

`ConceptIsBareSet.agda` encode exactement le diagnostic du §1 de `eval-univers-tarski.md` :

```agda
-- A named concept is today *definitionally* the ambient universe:
-- the ontology adds no content whatsoever.
concept-is-Set : BoundedIndividual ≡ Set
concept-is-Set = refl
```

marqué *PENDING until end of T2*. C'est la bonne manière de figer l'invariant : le test passe
aujourd'hui et devra échouer après migration.
