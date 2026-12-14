# P0.a — `main` après la fusion de SOF-Dev (`4f8999e`)

**Base :** `4f8999e` (merge PR #122), `origin/main` au 2026-12-09
**Périmètre :** `scripts/scope.txt` — `UpperOntology` + `SOF` + `C-SOF`
**Référence précédente :** `890a5f0` (`P0a-perimeter-890a5f0.md`)

`origin/SOF-Dev` est désormais entièrement fusionné : `ff967ec` (« Temporal fixing of dependency
loop between Process & Agent ») **et** `d4c26e4` (« Adding ServiceInterchange to IndividualAgent »)
sont dans `main`, qui n'a plus aucun commit de retard sur la branche.

---

## 1. Le pronostic de la fusion d'essai se vérifie au chiffre près

`P0a-perimeter-890a5f0.md` §10 annonçait, depuis une fusion d'essai locale de `ff967ec` dans
`890a5f0`, ce que la fusion réelle donnerait. Mesure sur `main` :

| | prévu (fusion d'essai) | mesuré (`4f8999e`) |
|---|---:|---:|
| passed | 186 | **186** |
| failed | 92 | **92** |
| skipped | 30 | **30** |
| `UnequalTerms` | 37 | 37 |
| `ClashingDefinition` | 23 | 23 |
| `UnsolvedMetaVariables` | 15 | 15 |
| `CyclicModuleDependency` | 6 | 6 |
| `NotInScope` | 5 | 5 |
| `UnsolvedConstraints` | 3 | 3 |
| `UnequalSorts` | 3 | 3 |
| échecs `SOF` / `C-SOF` / `UO` | 54 / 31 / 7 | 54 / 31 / 7 |

Identique sur chaque ligne. `d4c26e4` est donc **neutre pour le type-check** : il ajoute un module
et une arête d'agrégateur sans rien changer au résultat.

Contre `890a5f0` : **161 → 186 passed, 124 → 92 failed.**

## 2. Le cycle du SOF est réglé, celui de C-SOF est intact

5 cycles au lieu de 6.

| cycle | `890a5f0` | `4f8999e` |
|---|---|---|
| `AgentType ↔ BehaviorType ↔ ActionProcessType ↔ InteractionProcessType ↔ ServiceInterface` (SOF) | présent | **réglé** |
| `ConceptualAgent ↔ ConceptualBehavior ↔ ValueStream ↔ BusinessFunction ↔ OperatingDomain ↔ ConceptualServiceInterface ↔ ConceptualInteractionScenario` (C-SOF) | présent | présent |
| `InformationDomainGroup ↔ InformationDomainFamily` (SOF) | présent | présent |
| `ConceptDomainGroup ↔ ConceptDomainFamily` (C-SOF) | présent | présent |
| 9 modules agrégateurs, UO ↔ SOF | présent | présent |
| `Enterprise Glossary ↔ Terminology` | présent | présent |

C'est l'observation et non plus la déduction : **le contournement n'a traité qu'un niveau, la
déclinaison garde sa copie.**

### La correction analogue dans C-SOF

Les sept concepts du cycle C-SOF sont des alias de **deux** concepts du SOF :

```agda
ConceptualAgent  = BusinessFunction = OperatingDomain                = AgentType
ConceptualBehavior = ValueStream
   = ConceptualServiceInterface = ConceptualInteractionScenario      = BehaviorType
```

Sept concepts, deux types. Le miroir exact de `ff967ec` : les trois modules qui importent
`ConceptualAgent` — `BusinessFunction` (`7c4094d2552717db`), `OperatingDomain`
(`9810b060551137d0`) et `ConceptualBehavior` (`f97e3119632b25f8`) — devraient importer `AgentType`
du SOF à la place. `ConceptualAgent = AgentType`, donc rien ne change sémantiquement et le cycle
tombe.

Et c'est bien l'objection : il faudra le refaire à chaque déclinaison, et la manœuvre cessera de
fonctionner dès l'étape 2.c, puisqu'elle repose entièrement sur l'égalité définitionnelle des alias.

## 3. Trois défauts fermés, un ouvert

| défaut | statut sur `4f8999e` |
|---|---|
| `ConceptualizationLevel = Unknown` (`SOF/5d5461906ae84234`) | **fermé** |
| `SystemicLevelFamily = Unknown` (`SOF/855a946b6ae392c1`) | **fermé** (module supprimé) |
| `parentAssetScheme` déclaré nulle part (35 échecs) | **fermé** — déclaré en `SOF/4efc6b346ae48db7.agda:39` |
| régression `make_classOfRelation` (`6c19193`, 3 échecs) | **ouvert** |

La régression reste le seul défaut identifié qui n'ait pas bougé : `d2b1093d6ab87cad`,
`d2b109d66ab87e76` et `d2b1d3fd6ab779a3` appellent toujours `make_classOfRelation` sur des relations
déclarées en `Element` (voir `P0a-rebaseline-c085461.md` §8).

Concepts définis dans plus d'un module : **17 → 13**.

## 4. Les doublons sont devenus le blocage dominant

Avec le cycle du SOF rompu, Agda atteint la vérification de portée et les doublons latents
remontent : **23 `ClashingDefinition`**, soit le premier poste d'échec après `UnequalTerms`.

**10 des 13 concepts dupliqués ont un module qui clashe :**

| concept | modules |
|---|---|
| `ActiveParticipant` | `a273b4f465b7a81f` + `d682ef5e56144e77` |
| `BusinessFunctionParticipant` | `57dfc5f555093444` + `f97e3146632b266e` |
| `BusinessPartner` | `08d17cde678a2b47` + `f97e4315632b38d5` |
| `Customer` | `08d181af678a2d51` + `7c4097c855271c8e` |
| `ObjectFlow` | `ca3513af5fc59413` + `d682ef5e56144e77` |
| `PartnerAgent` | `ca3513af5fc59413` + `d6cd0fd95ab9744b` |
| `PerformedInteraction` | `79368381561716a6` + `d6cd0fd95ab9744b` |
| `ScenarioParticipant` | `333f35ee5dde0c8c` + `ca3513af5fc59413` |
| `SubjectActivityDomain` | `7c4097c855271c8e` + `f97e4315632b38d5` |
| `SubjectAgent` | `ca3513af5fc59413` + `d6cd0fd95ab9744b` |

Les 9 modules directement en cause entraînent les 14 autres par cascade, principalement les modules
du cycle Process/Agent de C-SOF.

### C-SOF n'hérite plus seulement

À `890a5f0`, les 31 échecs de C-SOF étaient **tous** signalés dans des fichiers du SOF. À `4f8999e`,
ils se répartissent **20 dans C-SOF, 11 dans le SOF** : le correctif `parentAssetScheme` a dégagé la
cascade, et C-SOF a maintenant ses propres échecs. Les deux premiers sont
`C-SOF/cb94ec53681855c2` (`ConceptualAsset`, 14 échecs) et `C-SOF/346a3677655b5325`
(`ConceptualIndividual`, 3), tous deux en `ClashingDefinition` sur une ligne d'import — donc des
sites de cascade des doublons ci-dessus.

### Modules fautifs les plus cités

| module | échecs | erreur |
|---|---:|---|
| `SOF/83f8933a67407206` (`GovernancePropertyType`) | 25 | `UnequalTerms` — défaut n°2, argument de niveau |
| `SOF/0eb95db46855bdd5` (`ModelLexicalScope`) | 15 | `UnsolvedMetaVariables` — défaut n°3, implicite manquant |
| `C-SOF/cb94ec53681855c2` (`ConceptualAsset`) | 14 | `ClashingDefinition` |
| `SOF/e6f250185f772ee1` (`InformationAsset`) | 10 | `UnequalTerms` |
| `SOF/00330ec96ae27ee9` (`InformationDomainGroup`) | 5 | cycle |
| `UpperOntology/cd90d8756ae17cc9` (`ConceptClassPartition`) | 3 | `UnequalSorts` — bug amont connu |

## 5. Mesures

| | `890a5f0` | `4f8999e` |
|---|---:|---:|
| modules analysés | 290 | 283 |
| concepts | 396 | 388 |
| témoins | 801 | 790 |
| **alias / set** | 394 / 2 | **386 / 2** |
| dont implémentés dégénérés | 535 | 530 |
| dont postulés | 225 | 219 |
| dont cible == porteur | 135 | 144 |
| multi-parents | 62 | 60 |
| — définitionnellement égaux | 47 | 52 |
| — égaux après décalage de niveau | 15 | 8 |
| — **réellement distincts** | **0** | **0** |
| ADR-8d : powertyping / nommés | 48 / 52 | **44 / 48** |
| cycles d'import | 6 | **5** |
| `safe-audit` violations | 32 | 33 |

Les deux invariants tiennent : mêmes quatre exceptions réflexives sous `∷`, et toujours aucun
concept dont le vérificateur sache distinguer deux parents.

## 6. Ordre recommandé

1. **L'encodage de la console** (`P0a-perimeter-890a5f0.md` §9) — Agda ne peut écrire ni `→` ni `⊔`
   sur cette page de code, ce qui tronque chaque message. `--transliterate` ou page 65001.
2. **Les 13 doublons**, puisque la rupture du cycle les a mis au jour et qu'ils pèsent 23 échecs.
3. **La régression `make_classOfRelation`**, seul défaut identifié encore ouvert.
4. **Les défauts n°2 et n°3 du générateur** (40 échecs à eux deux).
5. **Le cycle C-SOF**, par la correction analogue du §2 — en sachant que c'est un report, pas une
   solution.

---

*Mesuré le 2026-12-09 sur `origin/main` = `4f8999e`, dans un worktree détaché, hors de tout
répertoire de travail de l'utilisateur.*
