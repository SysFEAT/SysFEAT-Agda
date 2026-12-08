# P0.a — nouveau périmètre : UpperOntology + SOF + C-SOF

**Base :** `890a5f0` (merge PR #124, « Completing C-SOF »), `origin/main` au 2026-12-09
**Périmètre :** `UpperOntology` + `SOF` + **`C-SOF`**, désormais défini dans `scripts/scope.txt`
**Référence précédente :** `6161d65`, périmètre `UpperOntology` + `SOF`

---

## 1. Pourquoi C-SOF entre dans le périmètre

Parce que l'héritage multiple n'existe pas ailleurs. Il apparaît quand on décline un pattern vers un
niveau d'abstraction inférieur : `ConceptualAgent` est déclaré sous-type à la fois de `AgentType`
(SOF) et de `ConceptualOperatingAsset`, déclinaison conceptuelle de `OperatingAsset`. Mesurer ADR-2a
sans C-SOF, c'est mesurer la question en dehors du lieu où elle se pose.

## 2. Le périmètre est maintenant défini une seule fois

Il l'était en quatre endroits, avec trois valeurs différentes : `apex-census.py` prenait
`UpperOntology` seul, `check.sh` et `common.sh` prenaient `(UpperOntology SOF EA)`, et les rapports
mesuraient `UpperOntology + SOF`. `scripts/scope.txt` remplace les quatre. Tous les points d'entrée
le lisent en l'absence de `--scope` explicite :

| point d'entrée | avant | maintenant |
|---|---|---|
| `scripts/apex-census.py` | `UpperOntology` | `scripts/scope.txt` |
| `scripts/import-cycles.py` | tout `SysFEAT/` | `scripts/scope.txt` |
| `scripts/safe-audit.py` | tout `SysFEAT/` | `scripts/scope.txt` |
| `scripts/check.sh --each` | `UpperOntology SOF EA` | `scripts/scope.txt` |
| `scripts/common.sh` (agrégateurs) | `UpperOntology SOF EA` | `scripts/scope.txt` |

`EA` est abandonné : il n'a jamais été mesuré et aucun rapport ne s'appuie sur lui. Un `--scope`
explicite continue de primer, ce qui reste la façon de mesurer une couche seule.

Au passage, les trois scripts Python posent le répertoire `scripts/` sur `sys.path` avant d'importer
`agdagraph`, de sorte que `python -I scripts/...` fonctionne — ce n'était pas le cas.

## 3. Vue d'ensemble

| | `6161d65` (UO+SOF) | `890a5f0` (UO+SOF+C-SOF) |
|---|---:|---:|
| modules analysés | 239 | 290 |
| concepts | 316 | 396 |
| témoins | 646 | 801 |
| dont implémentés dégénérés | 417 | 535 |
| dont postulés | 188 | 225 |
| dont cible == porteur | 124 | 135 |
| **cellules alias** | **314** | **394** |
| **cellules set** | **2** | **2** |

Par opérateur : `⊏ₑ` 313, `⊏⋆ᵣ` 210, `⊏⋆ₑ` 111, `⊏ₐₑ` 80, `∷ₚₑ` 50, `⊏` 10, `⊏⋆` 6, `⊏ₘ` 4,
`∷ₘ` 4, `⊏ₘₑ` 4, `∷⋆` 3, et les restes à 1 ou 2.

**394 concepts sur 396 sont des alias.** Deux portent une caractéristique. L'élargissement du
périmètre ne change pas ce rapport : il le confirme sur 80 concepts de plus.

## 4. Les deux invariants tiennent sur le périmètre élargi

### ADR-8d — l'instanciation est du powertyping

Des 63 témoins d'instanciation, 52 ont pour membre gauche un concept nommé, et **48 de ces 52 sont
des `∷ₚₑ`**. Les 4 exceptions sont, à l'identique de `6161d65`, le substrat réflexif :

```
∷    ClassOfElement  ClassOfElement
∷ₘ   ClassOfElement  ClassOfElement
∷ₘ   ClassOfEntity   MetaClass
∷ₚ   Element         ClassOfElement
```

44/48 devient 48/52 : les quatre exceptions ne bougent pas, tout l'ajout est du powertyping.

### ADR-2a — héritage multiple

| | `6161d65` | `890a5f0` |
|---|---:|---:|
| concepts à ≥ 2 parents structurels | 42 | **62** |
| deux parents définitionnellement égaux | 30 | 47 |
| deux parents égaux après décalage de niveau | 12 | 15 |
| parents **réellement distincts** | 0 | **0** |

C-SOF ajoute 20 concepts multi-parents et **aucun** que le vérificateur sache distinguer.
L'artefact `Customer` signalé à `c085461` a disparu avec `94f6004`.

Résidu de la dichotomie : 7 → 15.

## 5. Le résultat de fond : la déclinaison recopie la structure, cycles compris

`scripts/import-cycles.py` donne **6 cycles** sur le périmètre élargi, contre 3 avant. Les trois
nouveaux viennent de C-SOF, et ce ne sont pas de nouveaux problèmes : ce sont les anciens, redits un
niveau plus bas.

| motif | SOF | C-SOF |
|---|---|---|
| **Process / Agent** | 5 modules : `AgentType`, `BehaviorType`, `ActionProcessType`, `InteractionProcessType`, `ServiceInterface` | 7 modules : `ConceptualAgent`, `ConceptualBehavior`, `ValueStream`, `BusinessFunction`, `OperatingDomain`, `ConceptualServiceInterface`, `ConceptualInteractionScenario` |
| **Group ↔ Family** | `InformationDomainGroup ↔ InformationDomainFamily` | `ConceptDomainGroup ↔ ConceptDomainFamily` |
| **agrégateurs** | 9 modules, UO ↔ SOF | `Enterprise Glossary ↔ Terminology` |

C'est la conclusion utile de cet élargissement. **Les cycles ne sont pas des accidents de
génération : ce sont des propriétés du pattern, et la déclinaison les hérite.** Le contournement
appliqué au SOF (`ff967ec`, sur `origin/SOF-Dev` : trois modules cessent d'importer `AgentType` et
importent `OperatingAssetType`, qui lui est définitionnellement égal) devra donc être refait à
l'identique dans C-SOF, puis dans chaque déclinaison future. Un contournement par niveau ne passe
pas à l'échelle.

Et il ne survivra pas à l'étape 2.c : le contournement ne fonctionne **que** parce que
`AgentType = OperatingAssetType`, c'est-à-dire parce que tout est alias. Donner un `Char` réel aux
déclinaisons rend la substitution d'import fausse et ramène les deux cycles.

C'est la situation que décrit Sowa (`jfsowa.com/ontology/agents.htm`) : la dépendance cyclique de
*doing* sur *agent* est inhérente, et les concepts fondamentaux ne se définissent qu'implicitement,
par les axiomes exprimant leur schéma de relations. La seule sortie qui survit à 2.c **et** se
décline sans se refaire est donc : `Process` et `Agent` contraints par des **relations postulées**,
non par une chaîne de dépliages. Le corpus en compte déjà 225 sur 801.

## 6. Audit `--safe`

```
modules: 315   scope: UpperOntology, SOF, C-SOF
  --safe already:            30
  blocked by a postulate:    253
  VIOLATIONS (fixable now):  32
```

Les 32 violations sont des modules sans postulat qui pourraient porter `--safe` et ne le portent
pas. Deux sont dans C-SOF. À noter que `safe-audit.py` souffre toujours du défaut relevé à l'étape
5.b — il teste la présence de postulats, pas le drapeau `--safe` lui-même ; le chiffre de 32 est donc
à reprendre après ce correctif.

## 7. Anomalies

- 15 concepts définis dans plus d'un module (était 12)
- porteurs renvoyant à un nom inconnu : `Unknown`, `Linkage`, `make_Relation`, `make_Linkage`, …
- les deux `= Unknown` du SOF sont toujours sur `main` ; leur correctif attend sur `origin/SOF-Dev`
- la régression `make_classOfRelation` de `6c19193` est toujours sur `main` (voir
  `P0a-rebaseline-c085461.md` §8)

---

*Mesuré le 2026-12-09 sur `origin/main` = `890a5f0`, dans un worktree détaché, hors de tout
répertoire de travail de l'utilisateur.*
