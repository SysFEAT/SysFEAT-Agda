# SysFEAT — Option B (Σ-raffinement de l'Apex) : plan de travail

Base : dépôt `alonjon-sysfeat/SysFEAT-Agda`, commit `e2f99c2` (22/09/2026), périmètre UpperOntology + SOF (EA hors périmètre).
Chaîne vérifiée : Agda 2.8.0 + cubical `master` @ `af1f88a` (cubical v0.9 échoue : `Lift` à niveau explicite).

## 1. Conséquences structurelles de l'option B

Les comptes portent sur UpperOntology + SOF.

| # | Conséquence | Ampleur | Où se décide |
|---|---|---|---|
| C1 | Frontière identité / raffinement : la tour réflexive (Element, ClassOfElement, Entity, ClassOfEntity, MetaClass, First/Second/Third Order Class) garde l'identité définitionnelle ; tout concept doté d'une caractéristique devient `Σ (Apex u) Char`. | décision | ADR-1 |
| C2 | Les instances d'un concept raffiné sont des paires `(X , preuves)`, plus des types. Les constructeurs de relations typés sur `Entity u` ne typent plus sur les concepts raffinés : il faut des constructeurs « sur racine » (évidence `HomRelation (root x) (root y)`). Faisabilité vérifiée (extension map réelle). | ≈ 360 appels `make_*` | noyau P0.c |
| C3 | Les témoins `polySubTypeOf-identity` entre concepts distincts deviennent des projections (Apex) ou des coercions composées. Les `trivialPolySubTypeOfEntity` inter-niveaux deviennent des sous-typages ponctuels `∀ {u} → A u ⊏ₑ B u`. | 336 + 66 | T2, T3, générateur |
| C4 | Héritage multiple et aspects : Σ n'a qu'un support. Les parents secondaires et les aspects (`⊏ₐₑ`) passent par des champs « mixin » de `Char`, évalués sur la racine (vue fibrée `K u ≃ Σ (Entity u) Fib`). | 79 `⊏ₐₑ` + parents secondaires | ADR-2, P0.c |
| C5 | `∷ₚₑ` sans clôture et `powerInstanceOfEntity` sont remplacés par `PowerType` (clôture prouvée). Les `⊏ₘₑ` descendants sont supprimés et remplacés par une obligation `reflect` par mot-clé ; les usages non-powertype sont reclassés. | 24 `∷ₚₑ` ; 12 + 4 `⊏ₘₑ` | T2, générateur |
| C6 | La partition Ordered / Mixed-Order (aujourd'hui `OrderedEntity u ≡ MixedOrderEntity u ≡ Entity u`) devient une discipline de niveau (famille ancrée vs quantifiée) plutôt qu'une caractéristique. | décision | ADR-1 |
| C7 | Nettoyage : module Linkage dupliqué (`0eb93b27` redéfinit Element/ClassOfElement/Linkage), `trivial*` mis en quarantaine, `∷ₘ` / `metaInstanceOf` et `ClassOfElement-isInstanceOf-itself` (dégénéré), `⊏ₘ`, postulat `OrderedElement`. | ≈ 30 sites | T1 |
| C8 | Cycle d'imports SOF (`AgentType → ServiceInterface → BehaviorType → AgentType`) : défaut du générateur, bloquant pour la vérification. | 1 cycle connu | T4, T5 |

## 2. Couches de dépendance (ordre d'import cible)

```
Substrate (manuel) → Entity/ClassOfEntity core (manuel, RKG)
   → Keyword kernel (Patterns/Keyword)
   → reste du RKG (manuel)
   → Packaging / Compositionality (manuel*)
   → domaines générés UO (4D Composite KG, Abstract KG) → SOF (généré)
```
\* Statut manuel ou généré de Packaging : à confirmer dans l'ADR.

## 3. Séquencement

```
Vague 0  ─ P0.a Baseline & harnais (CC-A) ═══════╗      ─ P0.b ADR (Projet claude.ai) ─┐
Vague 1  ─                                        ║      ─ P0.c Noyau Keyword (CC-B) ◄──┘   ► GEL API
Vague 2  ─ T1 Substrate (CC-A) ─┐   T2 RKG (CC-B) ─┐    T4a Spéc. générateur (CC-C)
            merge T1 ───────────┴──► merge T2 ─────┤
Vague 3  ─                          T3 Compositionality (CC-B)   T4b Gabarits + golden tests (CC-C)
Vague 4  ─ T5 Régénération : pilote Agent (CC-C) → fan-out sous-agents par domaine SOF
Vague 5  ─ T6 Validation & rapport épistémique ; T7 alignement ConceptFamily / docs
```

**Chemin critique : P0.b → P0.c → T2 → T3 → T4b → T5.**

- Le harnais (T6) court du début à la fin, en parallèle de tout le reste.
- T1 et T2 se développent en parallèle, mais T1 est fusionné en premier.

## 4. Portes de fusion (toutes branches)

1. Le domaine concerné type-checke intégralement, via `scripts/check.sh`.
2. Aucun `trivial*` hors `SysFEAT/Model/`.
3. Les tests négatifs d'effondrement échouent comme attendu. Par exemple, `K IndividualAgentKW 0 ≡ K IndividualProcessKW 0` par `refl` doit être rejeté.
4. L'inventaire des postulats est à jour : chaque postulat porte une étiquette `[CHAR] [REFLECT] [RELSUB] [LEGACY]`, et le compte `[LEGACY]` ne croît jamais.
5. Pour les modules manuels, la revue d'Antoine est obligatoire : Claude rédige, Antoine possède.

## 5. Répartition selon l'architecture Claude

| Rôle | Outil | Usage |
|---|---|---|
| Autorité de conception | Projet claude.ai « SysFEAT Ontology » | ADR, arbitrages inter-pistes, revue des branches des modules manuels ; déposer ADR et API du noyau en connaissance du projet |
| Pistes d'implémentation | Claude Code, une session par piste dans son propre git worktree (`claude -w <piste>` ou une session de l'app de bureau) | P0.a, P0.c, T1–T5 |
| Mémoire partagée des sessions | `CLAUDE.md` à la racine du dépôt | invariants, commandes, interdits, format de compte rendu |
| Parallélisme fin | sous-agents Claude Code (isolation worktree) | inventaires, T5 fan-out par domaine SOF après le pilote |

Au plus 3 sessions simultanées sur les pistes manuelles : chaque module manuel passe par la revue d'Antoine, qui est le goulot réel.
