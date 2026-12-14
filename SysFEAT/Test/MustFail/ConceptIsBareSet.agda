{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- A named concept is today *definitionally* the ambient universe: the ontology
-- adds no content whatsoever. Under invariant 1 a concept is a refinement
-- `Σ (Apex u) Char`, which is never equal to `Set` by `refl`.
module SysFEAT.Test.MustFail.ConceptIsBareSet where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State

concept-is-Set : BoundedIndividual ≡ Set
concept-is-Set = refl

classOfConcept-is-Set₁ : ClassOfBoundedIndividual ≡ Set₁
classOfConcept-is-Set₁ = refl
