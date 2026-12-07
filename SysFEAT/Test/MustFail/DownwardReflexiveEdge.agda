{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- LOCKS THE ORIENTATION OF THE REFLEXIVE EDGE (invariant 4, ADR-4).
--
-- Invariant 4 allows only the UPWARD edge, PT u ⊏ K (lsuc u), written ⊏↑ₑ
-- under notation A. The corpus currently postulates eight DOWNWARD edges of
-- the form `ClassOfX ⊏ₘₑ X` -- for instance
-- SysFEAT/UpperOntology/28f07b2354be0d69.agda:43.
--
-- The claim below is not postulated: it is *derived*, which shows the downward
-- direction is freely inhabited today. After the migration ⊏ₘₑ denotes
-- subtyping between mixed-order entities, and a class paired with its own
-- instance is not an instance of that -- so this must be rejected.
--
-- This module therefore fails for either of two independent reasons, and both
-- are wanted: the trivial witness disappears (invariant 5), and the downward
-- orientation stops being expressible (invariant 4).
module SysFEAT.Test.MustFail.DownwardReflexiveEdge where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State

downward-edge : ClassOfBoundedIndividual ⊏ₘₑ BoundedIndividual
downward-edge = trivialPolySubTypeOfEntity
