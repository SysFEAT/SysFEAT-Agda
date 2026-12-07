# Rebaseline P0.a — `origin/main` @ `0e2e662`

**Date :** 2026-11-26
**Base précédente :** `7ddd42b` (7 novembre), elle-même postérieure à la base de mesure
d'ADR-001 (`7f4a109`).
**Écart :** 77 commits, 31 PR fusionnées (#82 → #112).
**Périmètre mesuré :** UpperOntology + SOF, conformément à la consigne.
**Reproductible par :** `scripts/inventory.sh`, `scripts/check.sh`, `scripts/import-cycles.py`,
`scripts/gates.sh`, et le nouveau `scripts/apex-census.py`.

| | Fichiers `.agda` | Δ fichiers touchés |
|---|---|---|
| UpperOntology | 81 | 39 (+342 / −160) |
| SOF | 180 | 155 (+1208 / −819) |

Trois modules neufs en UO — `ConceptCategory` (`f882bd9d6afa3429`), `ConceptMetaClass`
(`f88216e76af71a76`), `CategorizationFamily` (`d85f0b3a6afb699b`) — plus `ConceptCategoryType`,
`CategorizationSchema`, `OrderedMetaClass`, et `FamilyMetaClass` renommé
(`8d1fdcc56ae832d2` → `7e34d3b16af13983`).

---

## 1. Compilation — UpperOntology

```
-- passed: 65   failed: 4   pending: 0   skipped: 12
```

Les 4 échecs se ramènent à **deux bugs amont, d'un mot chacun**, hors périmètre de la migration
mais bloquants.

### Bug A — niveau déclaré faux dans `ConceptClassPartition` (casse 3 modules)

`SysFEAT/UpperOntology/cd90d8756ae17cc9.agda:33` — `[UnequalSorts]`

```agda
ConceptClassPartition : ∀ (u : Level) → Set (lsuc (lsuc (lsuc u)))   -- déclaré lsuc³
ConceptClassPartition u = EnumeratedFamily u
```

Or `EnumeratedFamily : ∀ (u : Level) → MetaClass (lsuc (lsuc u))`, et `MetaClass v = Set (lsuc² v)`,
donc `EnumeratedFamily u : Set (lsuc⁴ u)`. Le sort déclaré est **en retard d'un cran**. Correct :
`Set (lsuc⁴ u)`, ou de façon équivalente `MetaClass (lsuc u)`.

Entraîne l'échec de `37a0462f6aea4c24` et `7d356ce368f37746`, qui l'importent.

### Bug B — identifiant de module erroné dans `IndividualCategory`

`SysFEAT/UpperOntology/f69619236a0f8dcd.agda:18` — `[NotInScope]` ligne 24

```agda
open import SysFEAT.UpperOntology.220d23706ad71311 public -- CategorizationFamily
```

`220d23706ad71311` est **`CategorizationSchema`**. `CategorizationFamily` est défini dans
`d85f0b3a6afb699b`. Le témoin de la ligne 24 référence donc un nom absent du scope.

### Corrigé amont depuis novembre

Le bug `342f43ae66156429.agda:36` (appel de `make_classOfMeronymy`, non défini) a disparu.

### Bug C — placeholder `Unknown` émis en SOF

```agda
SysFEAT/SOF/5d5461906ae84234.agda:21   ConceptualizationLevel = Unknown
SysFEAT/SOF/855a946b6ae392c1.agda:21   SystemicLevelFamily    = Unknown
```

`Unknown` n'est défini **nulle part** dans le dépôt. Le générateur a émis un placeholder de
référence non résolue à la place d'un corps.

---

## 2. Cycles d'imports

**14 cycles**, inchangé en nombre. **Aucun en UpperOntology.**

Le SOF en porte désormais **deux**, contre un seul en novembre :

| Cycle | Modules |
|---|---|
| connu, 5 modules | `24ae31b5`, `333f35ee`, `79368381`, `986cd4ec`, `d682ef5e` |
| **nouveau, 2 modules** | `00330ec96ae27ee9` ↔ `003315fd6ae286f1` |

`003315fd6ae286f1` est le module `InformationDomainFamily` — celui dont nous venons de discuter.
Le travail sur les familles de domaine d'information a introduit un cycle.

---

## 3. Inventaire

```
DIR               FILES  POSTUL  UNTAGGED  POLY-ID OTHER-ID  TRIVIAL  in-pe sub-me agg-ae  sub*e  make_*
UpperOntology        81      51        51       73        6       59     26      7     21     37     120
SOF                 180     140       140      230        0       62     21      2     49     68     241
```

Delta contre la base d'ADR-001 (`7f4a109`, UO 67 fichiers / SOF 159) :

| | postulats | `polySubTypeOf-identity` | `trivial*` | `∷ₚₑ` | `⊏ₘₑ` | `⊏ₐₑ` | `⊏⋆ₑ` |
|---|---|---|---|---|---|---|---|
| UO | 50 → **51** | 63 → **73** | 54 → **59** | 17 → **26** | 17 → **7** | 17 → **21** | 31 → **37** |
| SOF | 125 → **140** | 271 → **230** | 44 → **62** | 4 → **21** | 6 → **2** | 61 → **49** | 49 → **68** |

**Aucun postulat n'est étiqueté** (porte 4 : 191 postulats non étiquetés sur les deux domaines).
Les témoins dégénérés croissent en UO. `⊏ₘₑ` recule nettement — conforme à ADR-4.

---

## 4. Tests négatifs d'effondrement

```
-- passed: 0   failed: 0   pending: 7   skipped: 0
```

Les **sept** tests `MustFail` type-checkent toujours : l'effondrement est intact sous tous ses
aspects (extensionnel, concept = `Set` nu, sous-typage trivial, renommage mixed-order,
effondrement relationnel, auto-méta-instance, arête réflexive descendante).

---

## 5. Recensement porteur / caractéristique

Nouvel outil : `scripts/apex-census.py`. Pour chaque concept il extrait le **type déclaré** (son
espace de déclaration), le **porteur** (la tête du corps définitionnel), le décalage de niveau le
long de la chaîne d'alias, et pour chaque témoin de sous-typage si la cible **coïncide avec le
porteur**.

Sorties : `reports/census-uo-sof-concepts.csv`, `reports/census-uo-sof-witnesses.csv`,
`reports/census-uo-sof-summary.txt` (et les variantes par domaine).

### 5.1 La case « raffinement » est vide

```
316 concepts   239 modules
  alias   314
  set       2
```

**Deux concepts seulement posent un porteur** : `Element` (`= Set u`) et `ClassOfElement`
(`= Element (lsuc u)`). Les 314 autres sont des alias définitionnels.

**Aucun concept du corpus ne porte de caractéristique.** `record`, `data` et `Σ` n'apparaissent
que dans la machinerie `Linkage` / `OrderLinkage` / `ClosurePath`. Le tableau à quatre cases se
réduit donc aujourd'hui à deux cellules — *racine* ou *effondrement* — et la cellule
« raffinement », qui est toute la cible de l'option B, est **à zéro**.

### 5.2 Classes d'effondrement

Deux concepts sont définitionnellement égaux lorsqu'ils ont la **même racine** *et* le **même
niveau**. Avec cette clé :

| Racine | Niveau | Concepts |
|---|---|---|
| `Element` | `abs:0` | **166** |
| `Element` | `u+0` | 76 |
| `Element` | `u+1` | 27 |
| `Element` | `u+2` | 19 |
| `Element` | `u+3` | 13 |
| `Unknown` | `u+0` | 3 |
| `make_Linkage` | `u+0` | 2 |

**306 concepts sur 316 appartiennent à une classe de plus d'un membre.** La plus grande compte
**166 concepts tous définitionnellement égaux à `Element lzero`, c'est-à-dire à `Set`** — donc
égaux entre eux. `SysFEAT/Test/MustFail/ExtensionalCollapse.agda` n'exhibe pas un cas isolé : il
exhibe un représentant d'une classe de 166.

### 5.3 Le critère d'ADR-2a est confirmé — et sous-déterminé

Rappel du critère candidat : *l'Apex est l'axe qui détermine le porteur ; les axes qui laissent le
porteur inchangé relèvent des mixins.*

Mesuré sur les 287 concepts portant au moins un témoin de sous-typage :

| | Concepts | Lecture |
|---|---|---|
| **> 1** sur-type coïncidant avec le porteur | **0** | **le critère n'est pas falsifié** |
| exactement 1 | 118 | Apex déjà identifié ; sous B, il reste à ajouter `Char` |
| 0 | 169 | le corps ne coïncide avec **aucun** sur-type déclaré |

Deux confirmations fortes :

- **`⊏ₐₑ` : 68 témoins, 0 coïncidant avec le porteur.** L'axe aspect n'est **jamais** l'Apex. C'est
  exactement ce que 2b postulait, désormais mesuré — et mesuré sur SOF, ce qui n'avait pas pu
  l'être.
- **Aucune falsification sur 287 concepts**, UO et SOF confondus. Le critère tient.

Mais il est **sous-déterminé pour 169 concepts (59 %)** : leur corps court-circuite vers l'ancêtre
*structurel* au lieu du parent *déclaré*. Cas typique :

```agda
AgentType : AgentMetaClass
AgentType = ClassOfBoundedIndividual          -- le corps
st-… : AgentType ⊏ₑ OperatingAssetType        -- le seul parent déclaré
```

À comparer avec un cas conforme :

```agda
BoundedIndividual : ClassOfBoundedIndividual
BoundedIndividual = Individual                -- le corps
st-… : BoundedIndividual ⊏ₑ  Individual       -- porteur  → Apex
st-… : BoundedIndividual ⊏ₐₑ BoundedAggregate -- aspect   → mixin
```

**Conséquence pour le générateur (T4).** Le critère suffit à *valider* un choix d'Apex, mais pas à
le *calculer* tant que le corps est émis sur l'ancêtre structurel. Re-pointer le corps sur le
parent déclaré est donc un prérequis — et c'est précisément le travail de la migration B : l'Apex
devient le parent déclaré, et l'écart jusqu'à l'ancêtre structurel passe dans `Char`.

### 5.4 Anomalies relevées

**12 concepts définis dans deux modules** :

| Concept | Modules |
|---|---|
| `ActiveParticipant` | `a273b4f465b7a81f`, `d682ef5e56144e77` |
| `AgentPart` | `79368381561716a6`, `9e3837e46192fcad` |
| `ClassOfElement` | `0eb93b276855b2c1`, `23d5249e68510ff9` |
| `ConceptualizationLevel` | `5d5461906ae84234`, `a04ea6866ae7465e` |
| `Element` | `0eb93b276855b2c1`, `23d5249e68510ff9` |
| `InformationDomain` | `cd90e5976ae187c0`, `d6cd116d5ab97525` |
| `ObjectFlow` | `ca3513af5fc59413`, `d682ef5e56144e77` |
| `PartnerAgent` | `ca3513af5fc59413`, `d6cd0fd95ab9744b` |
| `PerformedInteraction` | `79368381561716a6`, `d6cd0fd95ab9744b` |
| `PolicyCategory` | `1a4648986afb7cd2`, `952ea6c467285821` |
| `ScenarioParticipant` | `333f35ee5dde0c8c`, `ca3513af5fc59413` |
| `SubjectAgent` | `ca3513af5fc59413`, `d6cd0fd95ab9744b` |

`Element` / `ClassOfElement` est le doublon `0eb93b27` déjà consigné en C7. Les onze autres sont
des doublons SOF, et plusieurs tombent dans les modules impliqués dans les cycles d'imports.

**2 concepts dont le type déclaré est leur propre nom** : `ActiveParticipant`, `AgentPart`.

---

## 5bis. Portes de fusion (UpperOntology)

```
Gate 1  type-check          FAIL   passed 65 / failed 4 / skipped 12
Gate 2  trivial* quarantine FAIL   52 sites hors SysFEAT/Model/
Gate 3  negative suite      FAIL   0 rejetes / 7 type-checkent encore
Gate 4a postulate tagging   FAIL   51 blocs non etiquetes
Gate 4b [LEGACY] budget     PASS   base 0 -> 0
Inv. 8  --safe coverage     FAIL   36 deja --safe / 38 bloques par un postulat / 7 "corrigeables"
Gate 5  revue d'Antoine     MANUEL

=== 5 portes automatisables au rouge ===
```

Seule la porte 4b est verte, et elle l'est parce que le budget `[LEGACY]` part de zero : rien n'a
encore ete etiquete, donc rien n'a pu croitre.

**Les 7 modules annonces « corrigeables » par l'invariant 8 sont a prendre avec reserve** :
`scripts/safe-audit.py` verifie l'absence de postulat dans la cloture d'imports, mais pas que
chaque module importe **declare** lui-meme `--safe`. C'est exactement l'erreur qui avait fait
reverter 5 modules sur 11 en novembre. Le chiffre est un majorant, pas une liste de travail.

## 6. Ce que le rebaseline change aux décisions

| Décision | Effet |
|---|---|
| ADR-1 (3ᵉ amendement) | **à porter dans l'outil** : `FourthOrderClass` est toujours présent et a reçu un témoin neuf vers un `OrderedMetaClass` nouveau. |
| ADR-2a | **critère confirmé, non falsifié sur 287 concepts** ; mais sous-déterminé pour 169 d'entre eux. Reste à trancher : re-pointer le corps sur le parent déclaré. |
| ADR-2b | **confirmé empiriquement** : `⊏ₐₑ` ne coïncide jamais avec le porteur (0/68). |
| ADR-2c | toujours nécessaire : `polySubTypeOf-identity` passe de 63 à 73 en UO. |
| ADR-4 | toujours nécessaire ; `⊏ₘₑ` recule de 17 à 7 en UO, ce qui va dans le sens de la décision. |
| ADR-5 | `FamilyMetaClass u = MetaClass (lsuc u)` — **n'est plus une identité mais un décalage de niveau**. La note portée au vocabulaire le 8 novembre est à corriger. |
| ADR-6 | porte 4 au rouge : **191 postulats, aucun étiqueté**. |
| ADR-8 | la dualité ancré / quantifié est mesurée : 166 concepts ancrés à `abs:0` contre 135 répartis sur `u+0..u+3`. |

## 7. Reste à faire sur le harnais

- `scripts/safe-audit.py` vérifie l'absence de postulat dans la clôture, mais pas que chaque module
  importé **déclare** `--safe` (co-infectivité). Non corrigé.
- `scripts/check.sh` tronque les chemins Windows au premier `:` dans le message INCONCLUSIVE.
- `scripts/apex-census.py` lit les signatures : il ne voit donc pas un témoin qui n'a ni `=` ni
  entrée dans un bloc `postulate`. Les comptes par opérateur diffèrent de quelques unités de ceux
  de `inventory.sh`, qui compte les occurrences du symbole.
