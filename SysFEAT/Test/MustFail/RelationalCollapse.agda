{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- Subtyping (⊏⋆ₑ) and meta-instantiation (⊏ₘₑ) are today the SAME witness type,
-- so the two relations cannot be told apart. Invariant 4 keeps the reflexive
-- powertype edge strictly upward and separate from subtyping; after T2 these
-- two types must differ and `refl` must be rejected.
module SysFEAT.Test.MustFail.RelationalCollapse where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State

sub-is-metaInstance :
  ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → (c ⊏⋆ₑ d) ≡ (c ⊏ₘₑ d)
sub-is-metaInstance = refl
