# P0.a — vérification de `1ff4966` : GovernancePropertyType et consort

Périmètre : `UpperOntology`, `SOF`, `C-SOF` (`scripts/scope.txt`).
Base : `origin/main` = `1ff4966`, quatre commits au-dessus de `f15c3c6`.
Agda 2.8.0, `--transliterate` (sans quoi chaque erreur est tronquée à sa première ligne).

    82658db  Alignement avec le SOF            (R-SOF, 54 fichiers)
    e44e500  Merge PR #156 from R-SOF-Dev
    23f7405  Fixing GovernancePropertyType     (SOF, 36 fichiers)
    1ff4966  Merge PR #157 from SOF-Dev

Aucun fichier hors `SysFEAT/R-SOF/` et `SysFEAT/SOF/`. `COMMITMENTS.md`, `docs/`,
`scripts/`, `SysFEAT/Test/` et `SysFEAT/Samples/` sont inchangés.

---

## 1. Verdict : oui, et au-delà de ce que le titre annonce

    -- passed: 263   failed: 24   pending: 0   skipped: 31

| | `a1fe6b8` | `f15c3c6` | `1ff4966` |
|---|---:|---:|---:|
| passés | 212 | 237 | **263** |
| échecs | 65 | 50 | **24** |
| ignorés | 30 | 31 | 31 |
| `UnsolvedMetaVariables` | 15 | 0 | 0 |
| `UnequalTerms` | 27 | 26 | **0** |
| échecs SOF | 47 | 32 | **6** |
| échecs C-SOF | — | 11 | 11 |
| échecs UpperOntology | 7 | 7 | 7 |

Vingt-six modules récupérés, tous dans le SOF, et `UnequalTerms` disparaît
entièrement du corpus : c'était la dernière famille d'erreurs de masse. Le
défaut de générateur n°2, qui valait à lui seul la moitié du budget d'erreurs
il y a quatre commits, est clos.

Les sept échecs de l'`UpperOntology` sont **exactement les mêmes modules**
qu'au 14 décembre, ce que le diff prédisait : aucun fichier de l'UO n'a été
touché.

## 2. Ce que la correction fait, exactement

Huit déclarations retypées, pas une de plus — mesuré en comparant les deux
recensements sur la clé `(scope, module, name)` :

| déclaration | avant | après |
|---|---|---|
| `AppraisalType` | `ClassOfMixedOrderEntity` = `MixedOrderEntity` | `ThirdOrderClass` = `SecondOrderClass` |
| `ArchitectureDecisionType` | idem | idem |
| `AssessmentType` | idem | idem |
| `DecisionType` | idem | idem |
| `GovernancePropertyType` | idem | idem |
| `PolicyDecisionType` | idem | idem |
| `ResolutionType` | idem | idem |
| `Measurement` | idem | `PropertyType` = `Property` |

Le défaut était toujours le même : un alias **paramétré par un niveau**
employé **sans son argument**.

```agda
ClassOfMixedOrderEntity : (u : Level) → MixedOrderMetaClass u   -- 308c3b3868e9141e:31
MixedOrderEntity        : (u : Level) → ClassOfMixedOrderEntity u -- 6ef572f868f1366f:45
```

La correction le remplace par un alias **monomorphe à un ordre fixé** :

```agda
SecondOrderClass : ThirdOrderClass        -- a599a7e46aa370fb:39   = Set₂
SecondOrderClass = MetaClass lzero
ThirdOrderClass  : FourthOrderClass       -- bab6c7346ad70999:31   = Set₃
ThirdOrderClass  = MetaClass (lsuc lzero)
```

`GovernancePropertyType : ThirdOrderClass` / `= SecondOrderClass` se lit donc
`Set₂ : Set₃`. C'est correct, c'est gratuit, et les deux témoins sont conservés,
le niveau étant désormais écrit en toutes lettres :

```agda
st-83f8933a67407206-6662916b68dd5f84 : GovernancePropertyType ⊏ₐₑ GovernanceInstrument (lsuc(lsuc( lzero)))
st-83f8933a67407206-87d3062666e33965 : GovernancePropertyType ⊏ₑ  PropertyType
```

**Il en reste deux.** `Library` (`SOF/3aca3fad6aa639da:23`) et
`ReferenceDictionary` (`SOF/3aca50c46aa63f3b:23`) portent encore
`: ClassOfMixedOrderEntity` / `= MixedOrderEntity`. Ils échouent aujourd'hui pour
une autre raison (§4, cause D), ce qui masque le défaut — il réapparaîtra dès
que cette cause sera levée.

Hors périmètre, le motif subsiste 80 fois, surtout dans `EA`.

## 3. Le coût de la forme retenue

La correction est juste, mais elle inscrit l'ordre d'un concept comme un
**indice d'univers littéral dans sa déclaration**. 33 déclarations du périmètre
portent maintenant `: ThirdOrderClass`, une `: FourthOrderClass`, et l'échelle
s'arrête là : il n'y a pas de `FifthOrderClass`. Le niveau est une donnée écrite
à la main dans la couche métier, pas une conséquence de ce que le concept
affirme.

C'est précisément ce que la forme à la Tarski retire : le niveau y vient du
prédicat, et la tour `MetaCode` se construit à n'importe quelle hauteur sans
nommer d'échelon (cf. [eval-univers-tarski.md](eval-univers-tarski.md) §4).
La correction est donc la bonne au niveau du générateur et laisse la question de
fond ouverte.

## 4. Les 24 échecs restants : dix causes racines

Chaque échec remonte à l'une de ces dix lignes. La mesure est faite en
rattachant chaque module en échec à la localisation que porte son erreur.

| # | cause | localisation | modules | type |
|---|---|---|---:|---|
| A | `ConceptClassPartition` | `UO/cd90d8756ae17cc9:33.27-45` | 3 | `UnequalSorts` |
| B | régression `make_classOfRelation` | `UO/d2b1093d6ab87cad`, `d2b109d66ab87e76`, `d2b1d3fd6ab779a3` | 3 | `UnsolvedConstraints` |
| C | `CategorizationFamily` introuvable | `UO/f69619236a0f8dcd:24.78-98` | 1 | `NotInScope` |
| D | `importedModelContainer` introuvable | `SOF/0eb95f1b6855bf64:45.97-119` | 3 | `NotInScope` |
| E | `ObjectFlow` déclaré deux fois | `SOF/ca3513af5fc59413:36.1-11` | 4 | `ClashingDefinition` |
| F | `packagedAssetBlock` non importé | `SOF/d745ed256aa38edc:45.86-104` | 2 | `NotInScope` |
| G | `ConceptualIndividual` | `C-SOF/346a3677655b5325:33.40-62` | 3 | `UnequalLevel` |
| H | postulat émis deux fois | `C-SOF/362fc4365b3c39b8:50.3-95` | 1 | `ClashingDefinition` |
| I | témoin émis deux fois | `C-SOF/0626070868b25f1d:31.1-37` | 1 | `ClashingDefinition` |
| J | cycle `ConceptDomainGroup`/`Family` | `C-SOF/855a872c6ae37d5b`, `855a87506ae37dbc` | 3 | `CyclicModuleDependency` |

Deux causes se révèlent être une seule et même erreur de générateur, et elle est
nouvelle dans le diagnostic.

### C, D, F — l'import est déduit du nom du témoin, pas du lieu du concept

Le générateur nomme un témoin `st-<idSource>-<idCible>` et **importe le module
dont le nom est `idCible`**. Cela ne tient que si chaque concept possède son
propre module.

- `UO/f69619236a0f8dcd` importe `220d23706ad71311` parce que le témoin
  s'appelle `st-f69619236a0f8dcd-220d23706ad71311`. Mais ce module définit
  `CategorizationSchema` ; `CategorizationFamily`, la cible réelle, vit dans
  `d85f0b3a6afb699b`.
- `SOF/d745ed256aa38edc` nomme `st-c0ad8c416b168f58-9397bbda687781e0` ; le module
  `9397bbda687781e0` **n'existe pas**, et `packagedAssetBlock` est défini dans
  `SOF/0eb95f1b6855bf64`, qui n'est pas importé.
- `SOF/0eb95f1b6855bf64` postule contre `importedModelContainer`, qui
  **n'est défini nulle part dans le dépôt**. Référence pendante, sans doute un
  reste de la vague de renommages de méréologie.

Portée du phénomène : **277 noms de témoins du périmètre désignent un identifiant
de module absent du dépôt entier**. La plupart sont bénins — la cible est
importée par un autre chemin — mais la convention de nommage ne peut donc pas
servir de trace de provenance, et dans trois cas le générateur s'en est servi
pour décider l'import.

### E — un concept dupliqué qui se télescope par `public`

`ObjectFlow` est déclaré dans `SOF/ca3513af5fc59413:36` *et* dans
`SOF/d682ef5e56144e77:83`, et l'un est atteignable depuis l'autre par la chaîne
d'`open import … public`. C'est l'un des dix doublons que le recensement
signale : la liste n'est donc pas cosmétique, **4 des 24 échecs en viennent**.

Le commit `23f7405` a d'ailleurs déplacé le bloc `SubjectAgent` de ce fichier
vers sa fin, sans lever le conflit : la ligne fautive est toujours `36.1-11`.

### H, I — le générateur émet certains blocs deux fois

Trois modules, tous en C-SOF, et un import dupliqué dans un agrégateur de l'UO :

| module | lignes dupliquées |
|---|---|
| `C-SOF/0626070868b25f1d` | l'import, la signature et l'implémentation du témoin `StateConcept ⊏ₑ ConceptualEntity` |
| `C-SOF/0626079a68b25fd6` | idem pour `IndividualStateConcept ⊏ₑ ConceptualIndividual` |
| `C-SOF/362fc4365b3c39b8` | le bloc `postulate` entier de `specializedConcept ⊏⋆ᵣ specializedConceptualEntity` |
| `UO/sysfeat-domain-e278fa2568f06541` | l'import de `308c3b3868e9141e` |

C'est aussi la source de la fausse falsification d'ADR-2a du rapport précédent :
le recensement voit deux axes sur `StateConcept` et
`IndividualStateConcept` parce que le témoin est compté deux fois.

## 5. Mesure du corpus

| | `f15c3c6` | `1ff4966` |
|---|---:|---:|
| modules analysés | 292 | 292 |
| déclarations | 409 | 409 |
| témoins | 833 | **832** |
| alias / caractéristique | 407 / 2 | **407 / 2** |
| implémentation dégénérée | 563 | 562 |
| postulés | 229 | 229 |
| cible == porteur | 169 | 169 |
| concepts en double | 10 | 10 |
| cycles d'import | 3 | 3 |

Par opérateur : `⊏ₐₑ` −2, `⊏⋆ₑ` +1, tout le reste à zéro. La correction est
**un changement de typage, pas de structure** : elle ne crée ni ne supprime
d'axe, et le rapport 407 alias contre 2 caractéristiques ne bouge pas d'un pouce.

Les trois cycles d'import sont inchangés, y compris la violation de couche
`Terminology` (UO) ↔ `Enterprise Glossary` (C-SOF), contraire à `cmt-02`.

## 6. Invariant 8 — `--safe`

    modules: 318
      --safe déjà posé :        30
      bloqués par un postulat : 255
      VIOLATIONS (corrigeables) : 33

`scripts/safe-audit.py` vérifie bien le pragma, contrairement à ce que la liste
d'en-cours du rapport précédent indiquait : ce point est clos.

133 des 318 modules portent leur propre postulat. La répartition est franche :
189 `⊏⋆ᵣ`, 38 `∷ₚₑ`, 2 `⊏⋆ₑ`. Autrement dit, **80 % du périmètre ne peut pas être
`--safe` à cause des axiomes de sous-typage des relations** — ceux-là mêmes que
Sowa justifie de laisser postulés. L'invariant 8 est donc plafonné par
construction tant que les axiomes cohabitent avec les concepts dans le même
module.

## 7. Hors périmètre : R-SOF

`R-SOF` prend encore 54 fichiers cette vague, après 98 la précédente. C'est, pour
la deuxième fois consécutive, le périmètre le plus modifié du dépôt, et il n'est
pas mesuré. Recensé à part :

    files parsed: 95   concepts: 190   witnesses: 353
    alias 190   set 0
    ⊏ₑ 256   ⊏⋆ᵣ 58   ∷ₚₑ 19   ⊏⋆ₑ 14   ⊏ₐₑ 6
    concepts définis dans plus d'un module : 12

**190 alias, zéro caractéristique** : l'effondrement y est total, là où le
périmètre mesuré garde deux exceptions. Et douze doublons, dont la §4 vient de
montrer qu'ils ne sont pas cosmétiques.

## 8. Un troisième angle mort du recensement

Le CSV des concepts porte deux colonnes homonymes : `concept` est le concept
*représentatif du module*, `name` est le nom réellement déclaré. Elles diffèrent
sur **136 des 409 lignes**, et 409 lignes se répartissent sur 288 valeurs de
`concept` seulement. Toute comparaison entre deux recensements doit se faire sur
`name`, pas sur `concept` : sur la clé `concept`, le diff de cette vague annonce
douze concepts retypés, dont quatre faux.

S'ajoute aux deux déjà signalés : les `Linkage` comptés parmi les concepts
(`ConnectionAntecedent`, `ConnectionConsequent`), et l'absence de vérification
que le témoin respecte la contrainte de son opérateur.

---

Artefacts : `census-perimeter-1ff4966-concepts.csv`,
`census-perimeter-1ff4966-witnesses.csv`, `import-cycles-1ff4966.txt`,
`check-1ff4966-each.txt`.
