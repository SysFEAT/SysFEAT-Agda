{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.Test.Collapse where

open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- Individual State
open import SysFEAT.UpperOntology.342f74b166156e02 public -- Whole Life Individual

-- (1) Extensional collapse: every class of the Individual branch IS Set₀
c1 : BoundedIndividual ≡ Set
c1 = refl

c2 : IndividualState ≡ WholeLifeIndividual
c2 = refl

c3 : ClassOfBoundedIndividual ≡ Set₁
c3 = refl

c4 : StateClass ≡ ClassOfBoundedIndividual
c4 = refl

-- (2) Relational collapse: ⊏ₘₑ and ⊏⋆ₑ have the same witness type
r1 : ∀ {u v} {c : ClassOfEntity u} {d : ClassOfEntity v} → (c ⊏⋆ₑ d) ≡ (c ⊏ₘₑ d)
r1 = refl

-- (3) Self meta-instantiation by identity holds for ANY class
selfAny : ∀ {v} {T : ClassOfElement v} → T ∷ₘ T
selfAny = metaInstanceOf-fromCoercion (λ x → x)

bi-self : BoundedIndividual ∷ₘ BoundedIndividual
bi-self = selfAny

-- (4) Levels of the reflexive-powertype postulate: downward crossing
lv : ClassOfBoundedIndividual ⊏ₘₑ BoundedIndividual
   ≡ _⊏ₘₑ_ {lsuc lzero} {lzero} ClassOfBoundedIndividual BoundedIndividual
lv = refl

-- (5) The upward re-indexed version holds FAITHFULLY (by identity) thanks to collapse
up : ClassOfBoundedIndividual ⊏ₑ Entity (lsuc lzero)
up = subTypeOfEntity-identity
