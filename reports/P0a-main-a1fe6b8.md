# P0.a — conséquences des corrections UO / SOF / C-SOF (`a1fe6b8`)

**Base :** `a1fe6b8` (merge PR #133), `origin/main` au 2026-12-14
**Périmètre :** `scripts/scope.txt` — `UpperOntology` + `SOF` + `C-SOF`
**Référence précédente :** `4f8999e` (`P0a-main-4f8999e.md`)

18 commits, 9 merges : 59 fichiers `SOF`, 26 `C-SOF`, 18 `UpperOntology`. Dont deux changements
structurels — `ClassOfClassOfIndividual` renommé `IndividualMetaClass` (`62ba094`), `AssetType`
devenu `ClassOfAggregateIndividual` (`10c7b22`) — l'ajout de `AggregateIndividual` (`fadc528`), de
`Capability MetaClass` et `BehaviorConnector` (`d1ff9cf`), et « Initial compilable version of C-SOF »
(`507da34`).

---

## 1. Type-check : 186 → 212 passés, 92 → 65 échecs

```
scripts/check.sh --each            (scope: UpperOntology SOF C-SOF)
-- passed: 212   failed: 65   pending: 0   skipped: 30
```

| | `4f8999e` | `a1fe6b8` |
|---|---:|---:|
| **passed** | 186 | **212** |
| **failed** | 92 | **65** |
| `UnequalTerms` | 37 | 27 |
| `ClashingDefinition` | 23 | **7** |
| `UnsolvedMetaVariables` | 15 | 15 |
| `CyclicModuleDependency` | 6 | 3 |
| `NotInScope` | 5 | 4 |
| `UnsolvedConstraints` | 3 | 3 |
| `UnequalSorts` | 3 | 3 |
| `UnequalLevel` | 0 | 3 |
| échecs `SOF` / `C-SOF` / `UO` | 54 / 31 / 7 | **47 / 11 / 7** |

C-SOF passe de 31 échecs à 11, et les `ClashingDefinition` de 23 à 7 : le travail sur les doublons a
porté.

## 2. Les cycles de concepts sont réglés

**3 cycles au lieu de 5**, et surtout la nature change.

| cycle | `4f8999e` | `a1fe6b8` |
|---|---|---|
| Process/Agent **SOF** (5 modules) | réglé | réglé |
| Process/Agent **C-SOF** (7 modules) | présent | **réglé** |
| `InformationDomainGroup ↔ InformationDomainFamily` (SOF) | présent | **réglé** |
| `ConceptDomainGroup ↔ ConceptDomainFamily` (C-SOF) | présent | présent |
| agrégateurs UO ↔ SOF | 9 modules | **12 modules** |
| `Enterprise Glossary ↔ Terminology` | présent | présent |

Il ne reste **qu'un cycle au niveau des concepts** — `ConceptDomainGroup ↔ ConceptDomainFamily` —
les deux autres étant au niveau des agrégateurs. Celui des agrégateurs s'est en revanche élargi de 9
à 12 modules ; son arête critique reste l'Upper Ontology important un domaine du SOF.

Le correctif C-SOF mérite d'être noté : `ConceptualBehavior` (`f97e3119632b25f8`) **supprime**
l'import de `ConceptualAgent` au lieu de le remplacer par `AgentType`. C'est mieux que la
substitution d'alias suggérée dans `P0a-main-4f8999e.md` §2 : si l'import ne sert pas, le retirer ne
coûte rien et ne repose sur aucune égalité définitionnelle — donc ne cassera pas à l'étape 2.c.

Doublons : **13 → 11**.

## 3. Ce qui reste : deux défauts valent 40 des 65 échecs

| module fautif | échecs | erreur | statut |
|---|---:|---|---|
| `SOF/83f8933a67407206` (`GovernancePropertyType`) | 25 | `UnequalTerms` :21.26-49 | **défaut n°2, inchangé** |
| `SOF/0eb95db46855bdd5` (`ModelLexicalScope`) | 15 | `UnsolvedMetaVariables` :50.78-81 | **défaut n°3, inchangé** |
| `SOF/ca3513af5fc59413` (`ObjectFlow`) | 4 | `ClashingDefinition` :36.1-11 | doublon restant |
| `UpperOntology/cd90d8756ae17cc9` | 3 | `UnequalSorts` :33.27-45 | bug amont connu |
| `SOF/0ffeec41600be08a` | 3 | `NotInScope` :52.37-52 | |
| `C-SOF/346a3677655b5325` (`ConceptualIndividual`) | 3 | `UnequalLevel` :33.40-62 | nouveau |
| `C-SOF/855a872c6ae37d5b` (`ConceptDomainGroup`) | 2 | cycle | dernier cycle de concepts |
| `UpperOntology/f69619236a0f8dcd` | 1 | `NotInScope` :24.78-98 | bug amont connu |

Les défauts n°2 (argument de niveau manquant) et n°3 (implicite manquant) décrits dans
`P0a-perimeter-890a5f0.md` §8 n'ont pas bougé et pèsent **62 % des échecs restants**. Ce sont les
deux gestes les plus rentables.

Les 7 échecs de l'Upper Ontology se décomposent toujours en : 3 `UnequalSorts` sur
`cd90d8756ae17cc9`, 3 `UnsolvedConstraints` de la **régression `make_classOfRelation`** (`6c19193`,
toujours ouverte sur les trois mêmes fichiers), 1 `NotInScope` sur `f69619236a0f8dcd`.

## 4. Une conséquence collatérale

`SysFEAT/Samples/Sample-Car.agda` **ne compile plus** : il importe
`SysFEAT/UpperOntology/f41700e868ee0f29`, supprimé par `72e03d6` (« Introducing Mixed-Order Entity
versus Syntax Entity in HOPEX Generator »). Le fichier n'a qu'un commit, « Initializing Samples », et
n'a pas suivi les renommages. `Samples` étant hors périmètre, ni `check.sh` ni le recensement ne le
signalent — c'est un angle mort du harnais.

## 5. Mesures

| | `4f8999e` | `a1fe6b8` |
|---|---:|---:|
| modules analysés | 283 | 282 |
| concepts | 388 | 389 |
| témoins | 790 | 789 |
| **alias / set** | 386 / 2 | **387 / 2** |
| dont implémentés dégénérés | 530 | 528 |
| dont postulés | 219 | 220 |
| dont cible == porteur | 144 | 146 |
| multi-parents | 60 | 57 |
| — définitionnellement égaux | 52 | 50 |
| — égaux après décalage de niveau | 8 | 7 |
| — **réellement distincts** | **0** | **0** |
| ADR-8d : powertyping / nommés | 44 / 48 | 44 / 48 |
| cycles d'import | 5 | **3** |
| concepts en double | 13 | **11** |

Les deux invariants tiennent : mêmes quatre exceptions réflexives sous `∷`, toujours aucun concept
dont le vérificateur sache distinguer deux parents. **Et le rapport alias / caractéristique ne bouge
pas : 387 contre 2.** C'est le point que `porteur-apex-sur-Car.md` reprend sur un cas concret.

## 6. `--transliterate` : correctif validé

Le défaut d'encodage de `P0a-perimeter-890a5f0.md` §9 est confirmé et le remède vérifié. Sans
l'option, Agda tronque :

```
error: [UnequalSorts]
Set
Error when handling error:
<stdout>: commitBuffer: invalid argument (cannot encode character '\8321')
```

Avec `--transliterate`, le même diagnostic devient lisible :

```
Set? != Set
when checking that the expression IndividualAgent has type Set
```

À ajouter dans `sysfeat_agda_cmd` (`scripts/common.sh`).

---

*Mesuré le 2026-12-14 sur `origin/main` = `a1fe6b8`, dans un worktree détaché, hors de tout
répertoire de travail de l'utilisateur.*
