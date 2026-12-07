# Prompt P0.b — Session de conception : ADR Option B (Projet claude.ai « SysFEAT Ontology »)

Joindre : `00-plan-option-B.md`, `Keyword.agda`, `Keyword-SOF-Sample.agda`, `reports/inventory-baseline.csv`
(dès que P0.a l'a produit).

---
Nous préparons la migration de SysFEAT vers l'option B (Σ-raffinement de l'Apex). Rédige avec moi un ADR
unique, `docs/ADR-001-option-B.md`, qui fige les décisions ci-dessous. Pour chacune : énoncé, alternatives,
décision, conséquences (sur les modules manuels et sur le générateur), statut épistémique induit.
Vérifie chaque affirmation contre le dépôt (dernière version sur GitHub) et signale tout désaccord avant
de conclure. Une décision à la fois ; attends ma validation avant de passer à la suivante.

1. **ADR-1 Frontière identité / raffinement.** Liste exacte des « mots-clés structurels » qui gardent `=`
   (tour réflexive). Statut de Ordered / Mixed-Order : caractéristique `Char`, ou discipline de niveau
   (famille ancrée `K lzero` vs famille quantifiée `∀ u`), éventuellement nommée par des prédicats
   `IsLevelAnchored` / `IsLevelTransversal`. Recommandation de départ : discipline de niveau.
2. **ADR-2 Parents secondaires et aspects.** Un seul support (l'Apex = premier sur-type mot-clé ; règle
   de départage si plusieurs). Parents secondaires et `⊏ₐₑ` via champs mixin de `Char` sur la racine, avec
   vue fibrée `K u ≃ Σ (Entity u) Fib` dans le record `Keyword`. Faut-il conserver le symbole `⊏ₐₑ`
   distinct de `⊏ₑ` (ils ont aujourd'hui le même type de témoin) ?
3. **ADR-3 Relations.** Constructeurs sur racine ; forme canonique des extension maps ; sort des
   `make_holonymyRelation` / `make_nestingRelation` / `make_upwardNestingRelation`. Report (ou non) des
   powertypes de relations (`∷ᵣₚ`, `classOfHolonymy`) à une phase ultérieure.
4. **ADR-4 Prédicats de sous-typage conservés.** Proposition : `⊏ₑ` (même niveau), `⊏ₐₑ` (aspect,
   ponctuel), `reflexiveEdge` ; suppression de `⊏⋆ₑ` inter-niveaux trivial, de `⊏ₘₑ` générique, de `∷ₚₑ`,
   de `powerInstanceOfEntity`. Reclassement des 4 `⊏ₘₑ` non-powertype.
5. **ADR-5 Nettoyage du substrat.** Module dupliqué `0eb93b276855b2c1` ; quarantaine `SysFEAT/Model/`
   des `trivial*` et `liftLinkage` ; sort de `∷ₘ` / `metaInstanceOf` / `ClassOfElement-isInstanceOf-itself`
   (dégénéré : vrai de toute classe par identité) ; `⊏ₘ` ; postulat `OrderedElement`.
6. **ADR-6 Politique des postulats.** Étiquettes `[CHAR] [REFLECT] [RELSUB] [LEGACY]` ; caractéristiques
   postulées (modules non-`--safe`) vs paramètres de module (tout `--safe`, coût générateur).
   Recommandation : postulats étiquetés, `--safe` réservé au substrat et au noyau.
7. **ADR-7 Statut de Packaging** (manuel ou généré) et liste définitive des modules « golden ».
8. **ADR-8 Forme générée d'un concept ordinaire** : déclaration `X : PT K lzero` (terme `(support , témoin)`,
   notation `∣ X ∣ = proj₁ X`) vs famille `(u : Level) → …` pour tout concept.

Sortie attendue : l'ADR complet + un paragraphe « API du noyau à geler » (signatures exactes attendues
de P0.c).
