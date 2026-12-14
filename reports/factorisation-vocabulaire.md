# Factorisation du vocabulaire — opérateurs, témoins, dénominations

**Base :** `a1fe6b8`, 2026-12-14. Chaque affirmation est vérifiée dans le corpus.
**Suite de :** `eval-univers-tarski.md` §6, dont la réserve n°2 est ici **corrigée**.

## Correction préalable

Je comptais les 508 témoins `polySubTypeOf-identity` & consorts comme un coût de migration. C'est une
erreur de qualification : ce sont des **échafaudages délibérés**, posés pour sortir du tout-postulat et
amorcer la preuve. Le décompte est bon, sa nature ne l'est pas. Ils ne se « perdent » pas : ils se
**reconstruisent**, et le passage à Tarski est l'occasion de les reconstruire **factorisés** plutôt que
de les reproduire un à un.

Ce rapport mesure ce qu'il y a à factoriser.

---

## 1. Le vocabulaire actuel : 18 opérateurs, 5 axes non écrits

```
⊏ₑ 317   ⊏⋆ᵣ 209   ⊏⋆ₑ 105   ⊏ₐₑ 77   ∷ₚₑ 46
⊏ 10   ⊏⋆ 6   ⊏ₘ 4   ∷ₘ 4   ∷⋆ 3   ⊏ₘₑ 2   ∷ₑ 2   ∷ 2   ∷ₚ 1   ∷ᵣ⋆ 1
(+ ⊏ₐ, ∷ᵣ, ∷ᵣₚ définis, 0 témoin)
```

**Cinq opérateurs portent 754 des 789 témoins (95,6 %).** Les treize autres en portent 1 à 10 chacun :
ce sont des *démonstrations*, pas du vocabulaire de travail.

Les suffixes encodent **quatre axes orthogonaux**, empilés sans séparateur ni convention d'ordre :

| axe | marque | signification |
|---|---|---|
| polymorphie de niveau | `⋆` | `{u v}` au lieu de `{u}` |
| couche | `ₑ` | `Entity` au lieu de `Element` |
| métaniveau | `ₘ` | `metaSubTypeOf` |
| porteur | `ᵣ` | relation (`Linkage`) au lieu de concept |
| sorte des porteurs | `ₐ` | source ordonnée → cible d'ordre mixte |

Il faut donc décoder une coordonnée à cinq dimensions depuis une pile de diacritiques. `⊏ₘₑ` = méta +
entité. `∷ᵣₚ` = relation + puissance. Rien ne dit l'ordre de lecture.

**Les noms ne sont pas abscons par négligence : ce sont les coordonnées d'un système dont les axes ne
sont écrits nulle part.** Le remède n'est donc pas de renommer les opérateurs — c'est d'écrire le
tableau (§3), et de faire porter la distinction par les étiquettes autant que par les types.

## 2. Un seul axe est une vraie redondance — et une étiquette ment

### L'axe `⋆` distingue bien, mais l'étiquette ne le dit pas

```agda
polySubTypeOf = make_subTypeOf "Polymorphic Subtyping" "Super Class"   -- {u v}
subTypeOf     = make_subTypeOf "Polymorphic Subtyping" "Super Class"   -- {u}
```

Les signatures diffèrent — `{u v}` contre `{u}` — et c'est une distinction **fonctionnelle** : sans
contrainte d'univers d'un côté, mêmes univers de l'autre. Le commentaire du fichier le dit
explicitement (`0eb93b276855b2c1.agda:52`, *« Strict subtyping (same universe) as a restriction of the
polymorphic linkage »*).

Mais les deux `Linkage` portent **la même étiquette**, et c'est celle du polymorphe. Or `label` est un
champ de données : c'est lui que lisent un export, un rapport, un outil tiers. **Le type distingue les
deux ; la donnée ne les distingue pas.** Et c'est le monomorphe qui se déclare « Polymorphic ».

Même remarque de casse entre `aspectOf` (`"Aspect Subtyping"`) et `aspectOfEntity`
(`"Aspect SubTyping"`), dès lors que les étiquettes sont comparées comme chaînes.

### L'axe `ₑ` est une chaîne d'alias de profondeur 4

```agda
Entity u               = Element u
ClassOfEntity u        = ClassOfElement u
ClassOfOrderedEntity u = ClassOfEntity u
OrderedEntity u        = Entity u
```

Ici la redondance est réelle : la couche `Entity` **est** la couche `Element`, au sens de l'égalité
définitionnelle. Chaque opérateur existe donc en double sans que rien ne sépare les deux exemplaires.
C'est le seul des cinq axes qui ne porte aujourd'hui aucune information — repris au §4.a, où il se
trouve que Tarski offre précisément de quoi lui en donner.

## 3. Correction — l'aspect **est** du sous-typage (j'avais tort)

Ce paragraphe affirmait que `⊏ₐₑ` n'était pas du sous-typage. **C'est faux.** Vérification :

```agda
-- Aspects are suptyping between a ClassOfOrderedElement and a ClassOfMixedOrderElement
aspectOf       = make_subTypeOf "Aspect Subtyping" "Super Aspect"
aspectOfEntity = make_subTypeOf "Aspect SubTyping" "Super Aspect"
```

Construit par `make_subTypeOf`, étiqueté « Aspect Subtyping », et le commentaire source énonce la
chose. `⊏ₐₑ` est du **sous-typage à travers une frontière de sorte** : d'une classe ordonnée vers une
classe d'ordre mixte.

Et l'argument que j'avançais contre — 145 cibles pour `⊏ₑ`, 30 pour `⊏ₐₑ`, intersection vide — est en
réalité **ce que cette conception prédit**. Si `⊏ₐₑ` va d'ordonné vers ordre-mixte pendant que `⊏ₑ`
reste intra-sorte, la disjonction des cibles est une conséquence, pas une anomalie. J'ai pris une
confirmation pour une réfutation.

### Les trois opérateurs forment donc une conception, pas une soupe

| opérateur | contrainte | témoins |
|---|---|---:|
| `⊏⋆ₑ` | aucune — ni d'univers, ni de sorte de classe | 105 |
| `⊏ₑ` | mêmes univers | 317 |
| `⊏ₐₑ` | source ordonnée → cible d'ordre mixte | 77 |

C'est un tableau à deux entrées : **{base, même-univers, aspect} × {concepts, relations}**, dont la
colonne « relations » n'a aujourd'hui qu'une case remplie (`⊏⋆ᵣ`, 209 témoins) et attend `⊏ᵣ` et
`⊏ₐᵣ`. Six cases, quatre remplies. Le vocabulaire est **prédictif** : on sait ce qui manque et où.

### Ce qui reste néanmoins à corriger

**Les étiquettes ne portent pas la distinction.** `subTypeOf` et `polySubTypeOf` se disent toutes deux
`"Polymorphic Subtyping"`, alors que le commentaire de `UpperOntology/0eb93b276855b2c1.agda:52` dit
bien *« Strict subtyping (same universe) as a restriction of the polymorphic linkage »*. Le champ
`Linkage.label` est **une donnée** — c'est lui qu'un export ou un outil lit. Donc l'ontologie, en tant
que donnée, ne distingue pas les deux, quand bien même le type les distingue.

C'est d'autant plus dommage que la convention existe et qu'elle est respectée ailleurs : `aspectOf`
s'étiquette correctement. Il manque seulement `"Univalent Subtyping"` (ou tout autre nom choisi) là où
figure aujourd'hui un `"Polymorphic Subtyping"` dupliqué. À noter aussi : `aspectOf` écrit
`"Aspect Subtyping"` et `aspectOfEntity` `"Aspect SubTyping"` — divergence de casse qui compte dès que
les étiquettes sont comparées comme chaînes.

**Et le recensement ne sait pas vérifier la conception.** `apex-census.py` compte les occurrences par
opérateur et marque les témoins dégénérés, mais il ne contrôle pas qu'un témoin **respecte la
contrainte de son opérateur** : que les deux côtés d'un `⊏ₑ` soient bien au même univers, que la source
d'un `⊏ₐₑ` soit bien une classe ordonnée. Il ne peut donc pas distinguer un rétrécissement voulu d'un
rétrécissement accidentel — et c'est précisément ce qu'il faudrait savoir avant de toucher à quoi que
ce soit. **C'est le vrai manque outillage**, à ranger avec l'étape 5.b.

## 4. Ce qui reste réellement à factoriser

Le §3 ayant rendu au sous-typage ses trois formes, le compte « 18 → 6 » tombe. Voici ce qui subsiste,
après correction, par ordre de solidité.

### a. La duplication `Element` / `Entity` — réelle, et non adressée

```agda
Entity u               = Element u
ClassOfEntity u        = ClassOfElement u
ClassOfOrderedEntity u = ClassOfEntity u
OrderedEntity u        = Entity u
```

Chaque opérateur existe en deux exemplaires : `⊏⋆`/`⊏⋆ₑ`, `⊏`/`⊏ₑ`, `⊏ₐ`/`⊏ₐₑ`, `∷`/`∷ₑ`, `∷ₚ`/`∷ₚₑ`.
La lecture naturelle est une **façade** : `Element` est le noyau mathématique, `Entity` la couche
ontologique — et les volumes la confirment (`⊏` 10 et `⊏⋆` 6 contre `⊏ₑ` 317 et `⊏⋆ₑ` 105 : le noyau
est démontré, la façade est utilisée).

Mais `Entity u = Element u` **exactement**, donc la façade n'en est pas une : deux noms, aucune
frontière. Un lemme prouvé sur `Element` s'applique tel quel à `Entity`, et rien n'empêche un module
ontologique d'appeler directement le noyau.

C'est le point où Tarski change la donne : `Entity` pourrait devenir un **code** là où `Element` reste
un type brut. La façade deviendrait réelle, et la duplication d'opérateurs cesserait d'être une
duplication pour devenir un changement de registre. À trancher avec `isProp`, car c'est la même
décision vue d'un autre côté.

### b. L'axe `ₘ` — à qualifier

`⊏ₘ` (4 témoins) et `⊏ₘₑ` (2) délèguent à `metaSubTypeOf`, `∷ₘ` (4) à `metaInstanceOf`. Six témoins en
tout, soit le régime « démonstration » des autres opérateurs du noyau.

Question ouverte, et je n'ai pas d'élément pour trancher : le métaniveau est-il une **quatrième ligne**
du tableau du §3, au même titre que base / même-univers / aspect — ou bien est-il ce que la tour
`Class ⟦ C ⟧ v` rendra structurel, auquel cas l'opérateur disparaît au profit d'un étage ? La réponse
détermine si le tableau est en 3×2 ou en 4×2.

### c. L'axe `⋆` — à confronter à l'ADR-8c

Si `⋆` marque « sans contrainte d'univers » et son absence « même univers », l'axe est fonctionnel et
doit rester. Mais l'ADR-8c a retenu « une seule forme quantifiée », ce qui semble le contraire.

Il faut donc établir laquelle des deux lectures l'ADR visait : *une seule forme quantifiée par relation*
(auquel cas `⊏ₑ` n'aurait pas lieu d'être) ou bien *une seule convention de quantification* (auquel cas
`⊏ₑ` est une restriction documentée et l'ADR est respecté). Je ne tranche pas : c'est une question sur
l'intention de l'ADR, pas sur le code.

### d. Le tableau doit être écrit

Le vrai livrable de ce chapitre n'est pas une réduction du nombre d'opérateurs : c'est le tableau du
§3, posé dans `docs/keyword-kernel-API.md` (déjà au programme de P0.c), avec pour chaque opérateur sa
contrainte, son étiquette et sa case. Aujourd'hui un lecteur ne peut décoder `⊏ₐₑ` qu'en ouvrant
`7d35645c68f37329.agda` et en lisant un commentaire. C'est ce qui m'a fait écrire une fausseté au §3 :
la conception est bonne, elle n'est simplement écrite nulle part.

## 5. Les lemmes : 14 noms d'échafaudage → un kit de 4

Noms d'implémentation distincts aujourd'hui :

```
polySubTypeOf-identity 405      trivialPolySubTypeOfEntity 92
trivialPolySubTypeOf 8          powerInstanceOfEntity-fromCoercion 8
subTypeOf-fromCoercion 4        subTypeOf-identity 3
polySubTypeOfRel-fromExtensionMap 3   polySubTypeOf-transitive 3
trivialPowerInstanceOfEntity 2  polyInstanceOf-fromCoercion 2
metaInstanceOf-fromCoercion 2   trivialPolyInstanceOf 1
subTypeOfEntity-identity 1
```

**14 noms, même soupe positionnelle** : `{poly,–} × {SubTypeOf,InstanceOf,PowerInstanceOf,SubTypeOfRel}
× {Entity,–} × {identity,trivial,fromCoercion,transitive,fromExtensionMap}`. Les quatre premiers axes
redisent ce que l'opérateur dit déjà ; seul le dernier porte de l'information.

Sous Tarski, le kit suffisant est de **quatre lemmes**, tous prouvés dans
`reports/tarski-probes/Probe-Tarski.agda` sauf le dernier :

```agda
⊑-refl         : C ⊑ C                                    -- prouvé
⊑-trans        : C ⊑ D → D ⊑ E → C ⊑ E                    -- prouvé
⊑-byEntailment : (∀ x → x ∈ C → x ∈ D) → C ⊑ D            -- définitionnel
⊑-coerce       : C ⊑ D → ⟦ C ⟧ → ⟦ D ⟧                     -- prouvé
```

Les trois familles d'échafaudage s'y ramènent : `*-identity` devient `⊑-refl` ; `trivial*` devient
`⊑-byEntailment` appliqué au prédicat ; `*-fromCoercion` et `*-fromExtensionMap` deviennent
`⊑-coerce`. Et `*-transitive` est `⊑-trans`.

Reste ce qui est **irréductiblement primitif** : les 209 témoins `⊏⋆ᵣ` de sous-typage de relations, qui
restent postulés, conformément à Sowa — un primitif n'admet qu'une définition implicite par axiomes.
Ceux-là ne sont pas des échafaudages et n'ont pas à être reconstruits.

## 6. Les noms de témoins

Aujourd'hui, deux styles coexistent :

```
ClassOfEntity-isSubTypeOf-Entity                    -- lisible
st-00ae5d3b667038fc-3492c53e619642ed                -- paire de hachages
003302a56ae27C17                                    -- hachage nu
```

Le deuxième et le troisième sont illisibles et non vérifiables à la lecture : rien n'indique ce qui est
affirmé. Or le générateur connaît les deux extrémités. Proposition — un seul schéma, mécaniquement
dérivable :

```
<Source>-⊑-<Cible>        WholeLifeClass-⊑-ClassOfBoundedIndividual
<Source>-⊰-<Cible>        ClassOfAggregateIndividual-⊰-AggregateEntityBlock
```

Le nom redit alors exactement l'énoncé, ce qui rend relisible un corpus de 789 témoins et permet à
`apex-census.py` de vérifier la cohérence nom / signature.

## 7. Ordre de travail proposé

1. **Écrire le tableau** des opérateurs dans `docs/keyword-kernel-API.md` : contrainte, étiquette, case.
   Sans coût, et c'est le préalable à toute discussion sur le reste.
2. **Corriger les étiquettes** : `subTypeOf` ne doit plus s'annoncer `"Polymorphic Subtyping"` ;
   harmoniser `"Aspect Subtyping"` / `"Aspect SubTyping"`. Petit, et visible dans les exports.
3. **Outiller la vérification** : `apex-census.py` doit contrôler que chaque témoin respecte la
   contrainte de son opérateur (mêmes univers pour `⊏ₑ`, source ordonnée pour `⊏ₐₑ`). C'est ce qui
   permettra de distinguer un rétrécissement voulu d'un accident — y compris pour les 508 échafaudages.
4. **Trancher les points 4.b et 4.c** (axe méta, lecture de l'ADR-8c) — décisions, pas travaux.
5. **Renommer les témoins** selon le schéma du §6, par le générateur.
6. **Reconstruire les 508 échafaudages** sur le kit du §5, une fois le noyau Tarski en place et la
   question `Element`/`Entity` (4.a) tranchée avec `isProp`.

Les points 1 à 3 sont indépendants de tout le reste et rendent la suite mesurable.

---

*Mesures : `reports/census-perimeter-a1fe6b8-witnesses.csv`. Définitions d'opérateurs :*
`UpperOntology/20702bc568e969f4.agda` (`⊏ₑ`, `⊏⋆ₑ`, `⊏ₘₑ`), `7d35645c68f37329.agda` (`⊏ₐₑ`),
`0eb93b276855b2c1.agda` (`Element`, `ClassOfElement`, `Linkage`).
