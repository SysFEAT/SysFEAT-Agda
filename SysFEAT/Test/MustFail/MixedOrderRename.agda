{-# OPTIONS --cubical --guardedness #-}
-- PENDING (until end of T2)
--
-- MUST FAIL after the Option B migration.
--
-- LOCKS THE ⊏ₘₑ RENAME (ADR-4, notation A).
--
-- ADR-4 reassigns ⊏ₘₑ from "meta subtyping" to "subtyping between mixed-order
-- entities", and moves the reflexive powertype edge to ⊏↑ₑ. The danger is that
-- the 33 existing ⊏ₘₑ sites keep compiling while silently meaning something
-- else -- the worst possible failure mode.
--
-- What makes that possible today is that ⊏⋆ₑ and ⊏ₘₑ are the SAME type: the
-- identity function below is accepted as a coercion between them. Once the two
-- denote genuinely different relations, it must stop type-checking.
--
-- If this module still type-checks at the end of T2, the "strict reservation"
-- of ⊏ₘₑ is a naming convention with no effect, and the rename has not landed.
module SysFEAT.Test.MustFail.MixedOrderRename where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State

-- The identity typed as a coercion: it checks iff the two types are equal.
polySubType-is-metaSubType :
  ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → (c ⊏⋆ₑ d) → (c ⊏ₘₑ d)
polySubType-is-metaSubType w = w

-- ... and back, so the conflation is locked in both directions.
metaSubType-is-polySubType :
  ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → (c ⊏ₘₑ d) → (c ⊏⋆ₑ d)
metaSubType-is-polySubType w = w
