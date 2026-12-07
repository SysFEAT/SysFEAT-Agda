{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- `trivialPolySubTypeOfEntity` proves that ANY concept is a subtype of ANY
-- other, including two unrelated ones. Invariant 5 confines `trivial*` to
-- SysFEAT/Model/ and forbids ontology modules from importing it; invariant 2
-- requires a faithful coercion instead. This module must stop type-checking.
module SysFEAT.Test.MustFail.TrivialSubType where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State
open import SysFEAT.UpperOntology.342f74b166156e02 public -- Whole Life Individual

anything-subtypes-anything :
  ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → c ⊏⋆ₑ d
anything-subtypes-anything = trivialPolySubTypeOfEntity
