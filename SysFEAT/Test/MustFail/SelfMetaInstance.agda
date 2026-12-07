{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- Meta-instantiation is today witnessed by the identity coercion, so EVERY
-- class is a meta-instance of itself and of anything else. Invariant 2 requires
-- faithful coercions; `metaInstanceOf-fromCoercion (λ x → x)` between a class
-- and itself must stop being accepted as an ontological witness.
module SysFEAT.Test.MustFail.SelfMetaInstance where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State

selfAny : ∀ {v} {T : ClassOfElement v} → T ∷ₘ T
selfAny = metaInstanceOf-fromCoercion (λ x → x)
