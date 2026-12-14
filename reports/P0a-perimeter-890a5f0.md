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

## 8. Type-check du périmètre

```
scripts/check.sh --each            (scope: UpperOntology SOF C-SOF)
-- passed: 161   failed: 124   pending: 0   skipped: 30
```

Échecs : 86 dans `SOF`, 31 dans `C-SOF`, 7 dans `UpperOntology`. Par type : 40 `NotInScope`,
36 `UnequalTerms`, 22 `CyclicModuleDependency`, 19 `UnsolvedMetaVariables`, 3 `UnsolvedConstraints`,
3 `UnequalSorts`, 1 `UnequalLevel`.

**Les 31 échecs de C-SOF sont tous signalés dans des fichiers du SOF, aucun dans un fichier de
C-SOF.** C-SOF n'est pas cassé : il hérite. C'est le même constat que §5, vu depuis le type-checker.

Ces chiffres portent sur `main`, qui n'a pas encore le correctif de bouclage de `origin/SOF-Dev`.
Sur une fusion d'essai du même correctif dans `c085461`, les échecs du SOF étaient de 54 et les
`CyclicModuleDependency` de 3, contre 86 et 22 ici. **Fusionner `SOF-Dev` est le premier geste
utile.**

### Trois défauts du générateur expliquent 75 des 124 échecs

| module fautif | échecs | erreur |
|---|---:|---|
| `SOF/1a4643fa6afb786e` (`AbstractionCategoryType`) | 35 | `NotInScope` |
| `SOF/83f8933a67407206` (`GovernancePropertyType`) | 25 | `UnequalTerms` |
| `SOF/0eb95db46855bdd5` (`ModelLexicalScope`) | 15 | `UnsolvedMetaVariables` |

**1. Référence pendante** (`1a4643fa6afb786e.agda:38`). Le postulat cible un nom qui n'existe pas :

```agda
postulate -- abstractionSchema is subTypeOf parentAssetScheme
  st-1a4644336afb7927-8d1fa3b46ae827f6 : ∀ {u v} → abstractionSchema {u} {u ⊔ v} ⊏⋆ᵣ parentAssetScheme {u} {u ⊔ v}
```

`abstractionSchema` est déclaré ligne 34 du même module, mais **`parentAssetScheme` n'est déclaré
nulle part dans `SysFEAT/`** — il n'apparaît que dans ce postulat et son commentaire. Une seule
référence pendante coûte 35 échecs.

**2. Argument de niveau manquant** (`83f8933a67407206.agda:21`). La forme

```agda
GovernancePropertyType : ClassOfMixedOrderEntity
GovernancePropertyType = MixedOrderEntity
```

échoue en `UnequalTerms`, Agda rapportant `(u : Level)` : le type attend un argument de niveau que
le corps ne passe pas. Ce n'est pas propre à ce concept — `Outcome` (`30223b5c5ec90c01`) a la même
forme et échoue aussi. **37 concepts partagent cette forme exacte**, dans le SOF et dans C-SOF
(`ConceptDomain`, `ConceptAttribute`, `ConceptRelation`, `EmbeddingMember`, `ReferencingMember`).
À comparer avec `OperatingAsset`, dont le corps est `MixedOrderEntity u` et qui passe.

**3. Implicite manquant** (`0eb95db46855bdd5.agda:50`). Le postulat n'instancie qu'un implicite sur
deux :

```agda
scopedAnnotationBlock : ∀ {u}   → Linkage (ModelLexicalScope u) AnnotationBlock
scopedBuildingBlock   : ∀ {u v} → Linkage (BlockLexicalScope u) (BuildingBlock v)

postulate
  st-… : ∀ {u} → scopedAnnotationBlock {u} ⊏⋆ᵣ scopedBuildingBlock {u}
```

`scopedBuildingBlock` prend `{u v}` ; le postulat ne donne que `{u}`, donc `v` reste non résolu.
Le cas 1 montre la forme correcte, `{u} {u ⊔ v}`.

## 9. Un correctif d'outillage à faire

Agda ne peut pas écrire `→` ni `⊔` sur la page de code de cette console, ce qui **tronque les
messages d'erreur** :

```
error: [UnequalTerms]
(u : Level)
Error when handling error:
<stdout>: commitBuffer: invalid argument (cannot encode character '\8594')
```

`sysfeat_fix_encoding` dans `scripts/common.sh` n'y suffit pas. Passer `--transliterate` à Agda, ou
forcer la page de code 65001, rendrait les diagnostics lisibles. À faire avant d'attaquer les 124
échecs, sinon chaque message est à reconstituer à la main.

## 10. Ce que la fusion de `SOF-Dev` gagne, chiffré

Même périmètre, même commande, sur une fusion d'essai locale et non poussée de `origin/SOF-Dev`
(`ff967ec`) dans `890a5f0` — fusion propre, sans conflit.

| | `890a5f0` | `890a5f0` + `SOF-Dev` |
|---|---:|---:|
| **passed** | 161 | **186** |
| **failed** | 124 | **92** |
| skipped | 30 | 30 |
| `NotInScope` | 40 | **5** |
| `CyclicModuleDependency` | 22 | **6** |
| `UnsolvedMetaVariables` | 19 | 15 |
| `UnequalTerms` | 36 | 37 |
| `UnequalSorts` | 3 | 3 |
| `UnsolvedConstraints` | 3 | 3 |
| `UnequalLevel` | 1 | 0 |
| **`ClashingDefinition`** | **0** | **23** |

Échecs par couche : `SOF` 86 → 54, `UpperOntology` 7 → 7, `C-SOF` 31 → 31.

La fusion règle d'un coup la référence pendante `parentAssetScheme` (§8.1, 35 échecs) et seize des
vingt-deux erreurs de cycle. Elle ne touche ni l'Upper Ontology ni C-SOF, ce qui est cohérent avec
§8 : C-SOF hérite du SOF, donc il faut d'abord que le SOF soit sain.

### Les 23 `ClashingDefinition` ne sont pas créés par la fusion : ils sont révélés

Le cycle les masquait. Tant que le graphe d'imports était cyclique, Agda échouait en
`CyclicModuleDependency` avant d'atteindre la vérification de portée ; le cycle rompu, les doublons
latents remontent. Vérifié :

```
SysFEAT/SOF/ca3513af5fc59413.agda:36 error: [ClashingDefinition]
Multiple definitions of ObjectFlow. Previous definition at
SysFEAT/SOF/d682ef5e56144e77.agda:99
```

Et `ObjectFlow` figure dans l'anomalie « concepts définis dans plus d'un module » que le recensement
signale depuis le début — paire `ca3513af5fc59413 / d682ef5e56144e77`, exactement les deux modules du
clash. Sur les 23 modules qui clashent, 9 appartiennent directement à une paire de doublons du
recensement ; les 14 autres sont surtout les modules du cycle Process/Agent de C-SOF
(`ConceptualAgent`, `ConceptualBehavior`, `BusinessFunction`, `OperatingDomain`,
`ConceptualServiceInterface`), qui cascadent depuis ces 9.

Dix des dix-sept concepts dupliqués sont impliqués : `ActiveParticipant`,
`BusinessFunctionParticipant`, `BusinessPartner`, `Customer`, `ObjectFlow`, `PartnerAgent`,
`PerformedInteraction`, `ScenarioParticipant`, `SubjectActivityDomain`, `SubjectAgent`.

### Ordre recommandé

1. **Corriger l'encodage de la console** (§9), sinon chaque diagnostic est à reconstituer.
2. **Fusionner `main` dans `SOF-Dev`, régénérer, puis fusionner en retour** — et non fusionner
   `SOF-Dev` dans `main` tel quel. `SOF-Dev` a divergé avant l'achèvement de C-SOF ; la fusion
   d'essai est nette, mais la régénération sur un `main` à jour est ce qui permettra de traiter les
   doublons d'un seul geste.
3. **Les doublons**, puisque c'est eux que la rupture du cycle met au jour : 17 concepts définis dans
   plus d'un module.
4. Puis les trois défauts du générateur de §8.

---

*Mesuré le 2026-12-09 sur `origin/main` = `890a5f0`, dans un worktree détaché, hors de tout
répertoire de travail de l'utilisateur.*
