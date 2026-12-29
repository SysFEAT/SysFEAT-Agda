# Bilan des décisions à prendre

État : `origin/main` = `1ff4966`, branche de travail `optionB-p0a-recovered`.
Mesures de référence : [P0a-main-1ff4966.md](P0a-main-1ff4966.md).

Quinze décisions, en cinq familles. Chacune est posée avec ce qui est mesuré,
les options réelles, et une recommandation. Trois seulement sont des décisions de
fond ; les autres sont des arbitrages de périmètre, de vocabulaire ou d'outillage
qui n'attendent qu'un oui.

---

## A — Fondation

### A1. Russell ou Tarski ? *(la décision qui commande les autres)*

**Mesuré.** Le noyau actuel pose `Element u = Set u` et
`ClassOfElement u = Element (lsuc u)` : une classe **est** un univers, et
l'appartenance est un jugement de typage. C'est un univers à la Russell. Un type
n'a pas d'identité au-delà de ses habitants, donc `Car ≡ Engine` est **nécessaire**,
pas accidentel. Le rapport 407 alias contre 2 caractéristiques est le même fait
mesuré globalement, et le dépôt l'encode désormais lui-même dans
`Test/MustFail/ConceptIsBareSet.agda`.

Les sondes Tarski type-checkent toutes contre l'ontologie réelle : les deux
effondrements sont rejetés, l'apex survit comme `fst`, `⊑-refl` / `⊑-trans` /
`⊑-coerce` sont **prouvés et non postulés**, le porteur se paramètre, la tour
multiniveau se construit avec descente. Deux résultats que la proposition
n'annonçait pas : `Linkage` accepte les codes de classe **sans modification du
noyau**, et l'arithmétique de niveaux se dégonfle au lieu de s'enfler.

**Options.**
1. Rester en Russell et documenter l'effondrement comme accepté.
2. Migrer le noyau vers Tarski.
3. Cohabitation des deux noyaux.

**L'option 3 est écartée par la mesure** : les trois sondes ont heurté des noms
déjà pris dans l'ontologie vivante (`_∷ₑ_`, `MetaClass`, `classOfHolonymy`). La
migration est un remplacement de noyau, pas une addition.

**Recommandation : option 2, par étapes, et le pilote d'abord.** Prendre une
seule branche de l'`UpperOntology` — celle de `ClassOfElement` — la réécrire en
codes de classe, et faire passer `Sample-Car.agda` et les sept tests
`MustFail` dessus avant d'engager le générateur. Le point de non-retour n'est pas
le noyau, c'est le générateur HOPEX : tant qu'il émet du Russell, la migration
se fait contre le flux.

### A2. Les deux régimes d'identité de `cmt-10`

**Mesuré.** `cmt-10` répond à la question `isProp` par **deux régimes** :
identité extensionnelle pour les classes, identité par définition pour les
classes sans instances propres. Le noyau actuel n'en réalise **aucun des deux
distinctement** : `AbstractEntity ≡ MixedOrderEntity lzero` passe par `refl`
(`tarski-probes/Probe-Cmt10.agda`), donc les classes sans instances propres n'ont
pas d'identité distincte — elles ont la même.

**Options.** (a) Un seul régime, extensionnel, et `cmt-10` est amendé.
(b) Deux régimes, et il faut un noyau qui puisse les porter.

**Recommandation : (b), ce qui est un argument de plus pour A1** — la forme à la
Tarski est la seule des deux examinées qui puisse porter deux régimes, le code de
classe étant distinct de son extension. Mais c'est une décision à prendre
*avant* A1, pas après : si un seul régime suffit, l'argument principal en faveur
de Tarski tombe.

### A3. `COMMITMENTS.md` : amender le texte ou renforcer le noyau ?

**Mesuré.** Deux engagements affirment plus que l'Agda ne réalise.

| | ce que le texte dit | ce que le corpus fait |
|---|---|---|
| `cmt-07` | non-bonne-fondation de la classification | décalage strict d'un niveau avec `Lift` explicite (`20702b2568e9694d:227`), jamais `X : X` |
| `cmt-10` | deux régimes d'identité, avec exception | aucune identité distincte : `refl` les identifie |

Les deux écarts vont dans le même sens, et c'est le sens de Tarski. Mais tant
qu'ils ne sont pas consignés, le document sera cité pour des propriétés que le
corpus ne porte pas.

**Recommandation : consigner l'écart dans `COMMITMENTS.md` maintenant**, sous la
forme d'une colonne « réalisé / visé » par engagement, et laisser A1 décider
lequel des deux bouge. C'est bon marché et cela empêche une dette de doctrine.

---

## B — Périmètre

### B1. `R-SOF` dans `scripts/scope.txt` ?

**Mesuré.** 54 fichiers cette vague, 98 la précédente : deux fois de suite le
périmètre le plus modifié du dépôt, et il n'est ni type-checké ni recensé.
Recensé à part : 95 modules, 190 concepts, 353 témoins, **190 alias / 0
caractéristique**, 12 concepts définis dans plus d'un module.

L'effondrement y est donc **total**, là où le périmètre mesuré garde deux
exceptions — et la §4 du rapport montre que les doublons ne sont pas cosmétiques :
quatre des vingt-quatre échecs actuels en viennent.

**Coût.** Le type-check passerait de ~25 à ~33 minutes.

**Recommandation : oui, ajouter `R-SOF`.** Le mesurer coûte huit minutes et
révélera vraisemblablement une dizaine d'échecs de la famille
`ClashingDefinition` déjà connue.

### B2. `S-SOF`, `H-SOF`, `SOPAS`, `EA` ?

`EA` 183 modules, `S-SOF` 90, `SOPAS` 68, `H-SOF` 23. `EA` porte à lui seul 80
des 82 occurrences restantes du motif `ClassOfMixedOrderEntity` sans argument.

**Recommandation : non, pas maintenant.** Ajouter `EA` ferait exploser le budget
de type-check pour re-mesurer un défaut déjà diagnostiqué et déjà corrigé en
amont. À reconsidérer quand le SOF sera à zéro échec.

---

## C — Vocabulaire et API du noyau

### C1. Geler le tableau 3×2 des opérateurs et l'écrire

**Mesuré.** 18 opérateurs ; cinq portent 754 des 832 témoins. La famille
sous-typage est une table 3×2 **voulue** — {base, même univers, aspect} ×
{concepts, relations} — dont quatre cellules sur six sont remplies : `⊏⋆ₑ` 109,
`⊏ₑ` 345, `⊏ₐₑ` 79, `⊏⋆ᵣ` 214, et deux attendues (`⊏ᵣ`, `⊏ₐᵣ`).

**Décision demandée.** Écrire cette table dans `docs/keyword-kernel-API.md` et la
geler. Elle n'existe nulle part aujourd'hui : elle n'a été reconstituée qu'après
une erreur de lecture de ma part.

**Recommandation : oui.** C'est la pièce manquante la plus bon marché du dossier.

### C2. Les libellés ne portent pas la distinction

**Mesuré.** `subTypeOf` et `polySubTypeOf` déclarent tous deux le libellé
`"Polymorphic Subtyping"` (`0eb93b276855b2c1:46` et `:54`). Or `Linkage.label`
est une **donnée** que les exports lisent : deux opérateurs fonctionnellement
distincts s'exportent sous le même nom. S'ajoute `"Aspect Subtyping"` vs
`"Aspect SubTyping"`, une divergence de casse.

**Recommandation : corriger les libellés** en même temps que C1. Changement
local, sans effet sur les types.

### C3. L'échafaudage : un kit de 4, et des noms lisibles

**Mesuré.** 14 noms de lemmes distincts portent les 562 implémentations
dégénérées (`polySubTypeOf-identity`, `trivialPolySubTypeOfEntity`, et consorts).
Ils se réduisent à un kit de quatre — `⊑-refl`, `⊑-trans`, `⊑-byEntailment`,
`⊑-coerce` — dont **trois sont déjà prouvés** dans les sondes Tarski.

Tu as précisé que ce sont des solutions temporaires pour passer du postulat au
début de preuve, et que les dénominations sont trop absconses.

**Décision demandée.** Reconstruire le kit maintenant, ou après A1 ?

**Recommandation : après A1.** Les quatre lemmes sont prouvés dans la forme
Tarski et postulés-par-identité dans la forme Russell : les reconstruire deux
fois serait du travail perdu. Mais **figer les quatre noms maintenant**, dans
`docs/keyword-kernel-API.md`, pour que le générateur puisse déjà les émettre.

### C4. La frontière `Element` / `Entity`

**Mesuré.** `cmt-02` fait de la dualité un étagement documenté, et la mesure le
corrobore : **tous les opérateurs du noyau sont à +0 témoin** sur les 56 commits
mesurés, la façade absorbant toute la croissance. Mais dans l'Agda c'est une
chaîne d'alias définitionnels de profondeur 4 — `Entity u = Element u`,
`ClassOfEntity u = ClassOfElement u`, etc. — sans aucune frontière opposable.

**Décision demandée.** La frontière reste-t-elle documentaire, ou devient-elle un
`record` opaque ?

**Recommandation : documentaire pour l'instant**, et un test `MustFail` qui
constate l'absence de frontière, sur le modèle de `ConceptIsBareSet.agda`. La
rendre opposable coûte un wrapper sur tout le corpus — à faire avec A1, pas avant.

---

## D — Générateur (côté HOPEX)

Les dix causes racines des 24 échecs restants. Aucune n'est une question de
doctrine ; ce sont des décisions d'ordonnancement.

### D1. L'import déduit du nom du témoin *(causes C, D, F — 6 échecs)*

Le générateur nomme un témoin `st-<idSource>-<idCible>` et **importe le module
dont le nom est `idCible`**, ce qui ne tient que si chaque concept a son propre
module. **277 noms de témoins du périmètre désignent un identifiant de module
absent du dépôt entier.**

**Recommandation : la priorité n°1 du générateur.** C'est la seule cause qui soit
un défaut de *méthode* et non un cas d'espèce, et elle continuera de produire des
échecs à chaque renommage.

### D2. Les blocs émis deux fois *(causes H, I — 2 échecs)*

Quatre modules : `C-SOF/0626070868b25f1d`, `C-SOF/0626079a68b25fd6`,
`C-SOF/362fc4365b3c39b8`, `UO/sysfeat-domain-e278fa2568f06541`. Trois échouent.
C'est aussi la source de la fausse falsification d'ADR-2a.

**Recommandation : corriger, c'est mécanique.** Et apprendre au recensement à
dédoublonner avant de conclure (E2), sans quoi le rapport continuera de signaler
une falsification qui n'en est pas une.

### D3. Le concept dupliqué qui se télescope *(cause E — 4 échecs)*

`ObjectFlow` est déclaré dans `SOF/ca3513af5fc59413:36` et
`SOF/d682ef5e56144e77:83`, atteignables l'un depuis l'autre par `public`. Le
commit `23f7405` a déplacé le bloc voisin sans lever le conflit.

**Décision demandée.** Lequel des deux est le bon ? Je ne peux pas trancher
depuis l'Agda : les deux ont le même corps.

### D4. Les deux derniers `ClassOfMixedOrderEntity` du périmètre

`Library` et `ReferenceDictionary`. Ils échouent aujourd'hui pour D1, ce qui
masque le défaut ; il réapparaîtra dès que D1 sera levé.

**Recommandation : les retyper avec la même correction que `GovernancePropertyType`**,
sans attendre.

### D5. La régression `make_classOfRelation` *(cause B — 3 échecs)*

Trois modules de l'UO — `d2b1093d6ab87cad`, `d2b109d66ab87e76`,
`d2b1d3fd6ab779a3` — basculés de `make_Relation` vers `make_classOfRelation` par
le commit `6c19193`, et en échec depuis. Inchangés depuis le 14 décembre.

**Décision demandée.** Le basculement était-il voulu ? Si oui, c'est la signature
de `make_classOfRelation` qu'il faut revoir ; si non, trois lignes à revenir en
arrière.

### D6. Les cycles d'import *(cause J — 3 échecs, et une violation de couche)*

Trois cycles, inchangés depuis le 14 décembre :

| cycle | nature |
|---|---|
| 12 modules UO↔SOF (agrégateurs) | exclu du type-check par `scripts/exclusions.txt` |
| `ConceptDomainGroup` ↔ `ConceptDomainFamily` (C-SOF) | 3 échecs réels |
| `Terminology` (UO) ↔ `Enterprise Glossary` (C-SOF) | **violation de couche sous `cmt-02`** |

Le troisième n'est pas un simple cycle : un agrégateur de l'`UpperOntology`
importe un agrégateur du C-SOF. Sous `cmt-02`, l'UO ne peut pas dépendre d'une
déclinaison.

**Recommandation : traiter le troisième en premier**, c'est le seul qui contredise
un engagement.

### D7. Ségréguer les axiomes de relation

**Mesuré.** 133 des 318 modules du périmètre portent leur propre postulat :
189 `⊏⋆ᵣ`, 38 `∷ₚₑ`, 2 `⊏⋆ₑ`. Résultat, 255 modules sur 318 ne peuvent pas être
`--safe`, pour 30 qui le sont et 33 corrigeables tout de suite.

Les 189 `⊏⋆ᵣ` sont les axiomes de sous-typage des relations, que Sowa justifie de
laisser postulés : la circularité agent/faire/finalité est inhérente, et les
primitives n'admettent qu'une définition implicite par axiomes.

**Décision demandée.** Si les axiomes restent postulés — et ils doivent —
l'invariant 8 est plafonné à ~20 % tant qu'ils cohabitent avec les concepts.
Les sortir dans des modules d'axiomes dédiés rendrait ~120 modules métier
`--safe`.

**Recommandation : oui, mais après A1.** Le découpage dépend de la forme du
noyau.

---

## E — Outillage

### E1. `--transliterate` dans `sysfeat_agda_cmd`

Sans ce drapeau, Agda tronque **chaque** erreur à sa première ligne sur cette page
de code, avec `commitBuffer: invalid argument (cannot encode character '\8594')`.
Toutes les mesures depuis novembre ont été faites avec un patch local.

**Recommandation : à committer, une ligne.** C'est la seule chose qui bloque la
reproductibilité des mesures par quelqu'un d'autre.

### E2. Le recensement : trois angles morts

| | état |
|---|---|
| colonnes `concept` vs `name` | diffèrent sur 136 des 409 lignes ; toute comparaison doit se faire sur `name` |
| `Linkage` comptés comme concepts | `ConnectionAntecedent`, `ConnectionConsequent` |
| contrainte d'opérateur non vérifiée | le recensement ne distingue pas un rétrécissement voulu d'un accident |
| déclarations dupliquées non dédoublonnées | produit la fausse falsification d'ADR-2a |

Le troisième est le seul qui demande du travail : il faut résoudre le type déclaré
de chaque membre pour savoir si `c1 ⊏ₐₑ c2` relie bien une classe ordonnée à une
classe d'ordre mixte.

**Recommandation : les trois premiers maintenant** (une demi-heure), **le
quatrième avec C1** — la vérification n'a de sens qu'une fois la table gelée.

### E3. Points clos

`scripts/safe-audit.py` vérifie bien le pragma `--safe` et non la seule absence
de postulat : **l'item « étape 5.b » de la liste d'en-cours est à retirer.**
Reste la troncature des chemins Windows dans le message `INCONCLUSIVE` de
`check.sh`, cosmétique.

---

## F — Gouvernance

### F1. La PR `optionB-p0a-recovered`

Poussée, non fusionnée. Elle porte les rapports de mesure, les sondes Tarski et
l'outillage de recensement — aucun changement d'ontologie. La fusion te revient.

### F2. Le clone cassé `C:\Temp\Recover`

Intact, jamais touché. Rien n'en dépend.

---

## Ordre proposé

1. **A2** — un ou deux régimes d'identité ? C'est la question dont dépend A1, et
   elle ne demande aucun code.
2. **A1** — sur la réponse à A2, trancher le noyau, puis lancer le pilote sur une
   seule branche de l'UO.
3. **D4, D2, D5, D3** — quatre corrections de générateur qui valent 10 des 24
   échecs restants et ne dépendent de rien.
4. **C1 + C2 + E1 + E2** — la table des opérateurs, les libellés, le drapeau, les
   angles morts : une journée, et la mesure devient reproductible et vérifiante.
5. **B1** — `R-SOF` dans le périmètre, une fois la mesure vérifiante.
6. **D1, D6** — la méthode d'import du générateur et la violation de couche.
7. **A3, C3, C4, D7** — à reprendre une fois A1 tranché.
