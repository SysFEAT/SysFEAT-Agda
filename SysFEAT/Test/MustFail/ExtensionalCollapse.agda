{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- Two distinct concepts of the Individual branch are today definitionally
-- equal, because every concept is a bare `Set u` instead of a `Σ (Apex u) Char`
-- built with `refine` (Option B invariant 1). Once each concept carries its own
-- characteristic, `refl` can no longer identify them and this module must be
-- rejected by Agda.
module SysFEAT.Test.MustFail.ExtensionalCollapse where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State
open import SysFEAT.UpperOntology.342f74b166156e02 public -- Whole Life Individual

collapse : IndividualState ≡ WholeLifeIndividual
collapse = refl
