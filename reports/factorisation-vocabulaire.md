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

## 1. Le vocabulaire actuel : 18 opérateurs, 4 axes implicites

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
| relation de base | `ₐ` | `aspectOf` au lieu de `subTypeOf` |

Il faut donc décoder une coordonnée à cinq dimensions depuis une pile de diacritiques. `⊏ₘₑ` = méta +
entité. `∷ᵣₚ` = relation + puissance. Rien ne dit l'ordre de lecture. **Les noms ne sont pas abscons par
négligence : ils sont un système de coordonnées écrit sans axes.**

## 2. Deux axes sur cinq ne distinguent rien

### L'axe `⋆` : même corps, même étiquette

```agda
polySubTypeOf = make_subTypeOf "Polymorphic Subtyping" "Super Class"   -- {u v}
subTypeOf     = make_subTypeOf "Polymorphic Subtyping" "Super Class"   -- {u}
```

**Corps identiques, étiquettes identiques** — les deux se disent « Polymorphic Subtyping », alors que
`subTypeOf` est précisément celui qui ne l'est *pas*. `⊏` est `⊏⋆` restreint, et son étiquette ment sur
ce qui le distingue. Idem pour `∷` / `∷⋆`, et pour `⊏ₑ` / `⊏⋆ₑ`.

ADR-8c a déjà tranché : **une seule forme quantifiée**. Cet axe doit disparaître — la décision est
prise, elle n'est pas exécutée.

### L'axe `ₑ` : une chaîne d'alias de profondeur 4

```agda
Entity u               = Element u
ClassOfEntity u        = ClassOfElement u
ClassOfOrderedEntity u = ClassOfEntity u
OrderedEntity u        = Entity u
```

La couche `Entity` **est** la couche `Element`. Donc `⊏` et `⊏ₑ` relient les mêmes choses, et
`⊏`, `⊏⋆`, `⊏ₑ`, `⊏⋆ₑ` sont **quatre noms pour une seule relation** — 438 témoins à eux quatre.

C'est la maladie des 387 alias, mais appliquée au **noyau** et non aux concepts générés. Le même
diagnostic vaut à deux étages.

## 3. Un axe sur cinq est mal nommé, et c'est le plus trompeur

```agda
_⊏ₐₑ_ c1 c2 = c1 —⟨ aspectOfEntity ⟩→ c2
```

`⊏ₐₑ` ne délègue **pas** à `subTypeOf` mais à `aspectOfEntity`, et sa signature relie
`ClassOfOrderedEntity` à `ClassOfMixedOrderEntity` — pas deux classes de même sorte. Vérification sur
les cibles : `⊏ₑ` en vise 145 distinctes, `⊏ₐₑ` en vise 30, **intersection vide**. Les cibles de `⊏ₐₑ`
sont des blocs et des membres (`AggregateEntityBlock`, `UnboundedMember`, `VocabularyBlock`,
`ElementaryBlock`, `AssetBlock`), pas des taxons.

**Ce n'est pas du sous-typage.** C'est de la décomposition structurelle, qui porte le glyphe `⊏` et
hérite donc de ses lectures, de ses lemmes et de ses attentes de transitivité. 77 témoins sont rangés
sous une relation qui n'est pas la leur. À corriger en priorité : c'est le seul point de cette liste
qui soit une **erreur de sens**, et non une redondance.

## 4. Le vocabulaire cible : 6 opérateurs, un seul axe

Les axes `⋆`, `ₑ` et `ₘ` disparaissent — le premier par uniformisation de la quantification, le
deuxième parce qu'il est un alias, le troisième parce que sous Tarski le métaniveau est la tour
`Class ⟦ C ⟧ v` et non un opérateur. Reste un seul axe : **le porteur**.

| relation | concepts | relations | témoins actuels |
|---|---|---|---:|
| sous-typage | `_⊑_` | `_⊑ᵣ_` | 438 + 209 |
| aspect | `_⊰_` | — | 77 |
| instanciation | `_∈_` | `_∈ᵣ_` | 7 + 1 |
| instanciation de puissance | `_∈ᵖ_` | — | 47 |

**18 → 6.** Un glyphe distinct pour l'aspect, parce que c'est une relation distincte. Un seul suffixe,
dont la convention est énoncée : `ᵣ` = porte sur des relations, `ᵖ` = de puissance. Rien d'autre.

Avec, pour le code généré, des alias écrits en toutes lettres — style que le corpus emploie déjà dans
ses noms de témoins (`ClassOfEntity-isSubTypeOf-Entity`) :

```agda
_isSubTypeOf_ = _⊑_   ;   _isAspectOf_ = _⊰_
_isInstanceOf_ = _∈_  ;   _isPowerInstanceOf_ = _∈ᵖ_
```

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

1. **`⊏ₐₑ` → `⊰`** (77 témoins). Correction de sens, indépendante de Tarski, faisable tout de suite.
2. **Supprimer l'axe `⋆`** (ADR-8c, déjà tranché) : fusionner `⊏`/`⊏⋆`, `∷`/`∷⋆`, `⊏ₑ`/`⊏⋆ₑ`.
3. **Supprimer l'axe `ₑ`** : replier la couche `Entity` sur `Element`, ou l'inverse — c'est un alias.
4. **Renommer les témoins** selon le schéma du §6, par le générateur.
5. **Reconstruire les 508 échafaudages** sur le kit de 4 lemmes, une fois le noyau Tarski en place.

Les points 1 à 4 sont **indépendants de la décision `isProp`** et réduisent le corpus avant la
migration. Le point 5 en dépend. Faire 1–4 d'abord rend la migration mesurable : on saura si un échec
vient de Tarski ou d'une redondance qu'on traînait.

---

*Mesures : `reports/census-perimeter-a1fe6b8-witnesses.csv`. Définitions d'opérateurs :*
`UpperOntology/20702bc568e969f4.agda` (`⊏ₑ`, `⊏⋆ₑ`, `⊏ₘₑ`), `7d35645c68f37329.agda` (`⊏ₐₑ`),
`0eb93b276855b2c1.agda` (`Element`, `ClassOfElement`, `Linkage`).
