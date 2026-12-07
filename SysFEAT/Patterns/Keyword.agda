{- ==============================================================================
   Copyright (c) 2026 SysFEAT — Systemic Framework for Enterprise Architecture & Transformation
   MIT License · framework.sysfeat.com

   SKETCH — Keyword : reflexive power-typed, level-indexed concepts (DSL keywords)
   ------------------------------------------------------------------------------
   A Keyword is a MIXED-ORDER family  K : (u : Level) → ClassOfEntity u  such that
     (a) its powertype  PowerType K u  is CANONICAL (the type of declared subclasses)
         and power-classifies K u WITH closure (Element-level ∷ₚ, not ∷ₚₑ);
     (b) the powertype is REFLEXIVE: it re-enters the family ONE ORDER UP,
             PowerType K u  ⊏  K (lsuc u)         (upward re-indexing,
         the exact shape of  ClassOfElement u ⊏ Element (lsuc u));
     (c) a refined keyword is a Σ-refinement of its APEX:
             K u = Σ (Apex u) Char                (carrier = Apex, no collapse).
   Epistemic status: everything in this module is MACHINE-CHECKED (--safe);
   ontological content enters only through the fields supplied by each keyword.
   ============================================================================ -}

{-# OPTIONS --safe --cubical --guardedness #-}

module SysFEAT.Patterns.Keyword where

open import SysFEAT.UpperOntology.e8b2f7c7673d36d1 public   -- Entity (⇒ Element, ClassOfElement, ClassOfEntity)

-- ============================================================================
-- I.  CANONICAL POWERTYPE OF A LEVEL-INDEXED FAMILY
-- ============================================================================
-- The powertype of K at order u : the type of all DECLARED subclasses of K u,
-- each carrying its subtyping witness.  PowerType K u : ClassOfEntity (lsuc u).
PowerType : ((u : Level) → ClassOfEntity u) → (u : Level) → ClassOfEntity (lsuc u)
PowerType K u = Σ (ClassOfEntity u) (λ C → C ⊏ K u)

-- (a) PROVED : K u is a power instance of PowerType K u, with closure.
--   first component : K u is classified at the point (K u , refl-subtyping);
--   closure         : every s ⊏ K u is classified at the point (s , its witness).
powerType-isPowerType : ∀ (K : (u : Level) → ClassOfEntity u) {u}
  → K u ∷ₚ PowerType K u
powerType-isPowerType K {u} =
  (PowerType K u ,
    ( instanceOf-fromCoercion (λ _ → (K u , subTypeOf-identity))
    , (λ {s} s⊏K → instanceOf-fromCoercion (λ _ → (s , s⊏K))) )) , refl

-- ============================================================================
-- II.  KEYWORD
-- ============================================================================
record Keyword : Setω where
  field
    name    : String
    K       : (u : Level) → ClassOfEntity u              -- the keyword at every order
    reflect : ∀ {u} → PowerType K u → K (lsuc u)         -- (b) reflexivity coercion

  PT : (u : Level) → ClassOfEntity (lsuc u)
  PT = PowerType K

  -- (a) powertype, faithful, with closure
  isPowerType : ∀ {u} → K u ∷ₚ PT u
  isPowerType = powerType-isPowerType K

  -- (b) reflexive powertype : upward re-indexed subtyping, FAITHFUL (coercion = reflect)
  isReflexive : ∀ {u} → PT u ⊏ K (lsuc u)
  isReflexive = subTypeOf-fromCoercion reflect

  -- same witness, spelt with the repository's ⊏ₘₑ (at matching levels)
  reflexiveEdge : ∀ {u} → PT u ⊏ₘₑ K (lsuc u)
  reflexiveEdge = isReflexive

  -- THEOREM (mirrors ClassOfElement-isInstanceOf-ClassOfElementAbove):
  -- the powertype is an instance of its own next-order member.
  selfInstance : ∀ {u} → PT u ∷ PT (lsuc u)
  selfInstance {u} = powertype-closure (isPowerType {lsuc u}) (isReflexive {u})

  -- Declaring "directly as this keyword" at order 0 : a term of type PT lzero.
  Declaration : ClassOfEntity (lsuc lzero)
  Declaration = PT lzero

  -- the keyword itself, as its own (top) declaration
  asDeclaration : ∀ {u} → PT u
  asDeclaration {u} = (K u , subTypeOf-identity)

  -- a declaration IS classified by the powertype (derived, not asserted)
  declared-isInstance : ∀ {u} (d : PT u) → proj₁ d ∷ PT u
  declared-isInstance d = powertype-closure isPowerType (proj₂ d)

open Keyword public

-- ============================================================================
-- III.  ROOT KEYWORD  (Entity : the reflexive tower of the substrate itself)
-- ============================================================================
-- reflect forgets the witness : a declared subclass C of Entity u is, as a class,
-- an Entity one order up — exactly  ClassOfEntity u ≡ Entity (lsuc u).
EntityKW : Keyword
EntityKW = record
  { name    = "Entity"
  ; K       = Entity
  ; reflect = λ d → proj₁ d
  }

-- ============================================================================
-- IV.  REFINEMENT OF AN APEX  (c) — no definitional collapse
-- ============================================================================
-- A refined keyword is carved out of its Apex by a characteristic predicate.
-- The reflexivity of the refined keyword reduces to ONE ontological obligation:
-- the characteristic holds, one order up, of the reflected declaration.
record Refinement (apex : Keyword) : Setω where
  field
    name : String
    Char : ∀ {u} → K apex u → Set u
  Kr : (u : Level) → ClassOfEntity u
  Kr u = Σ (K apex u) Char
  -- the Apex is the carrier : projection = FAITHFUL subtyping witness
  toApex : ∀ {u} → Kr u ⊏ K apex u
  toApex = subTypeOf-fromCoercion proj₁
  -- a declared subclass of the refined keyword is a declared subclass of the apex
  lift⊏ : ∀ {u} → PowerType Kr u → PowerType (K apex) u
  lift⊏ (C , p) = (C , subTypeOf-transitive p toApex)

open Refinement public

refine : (apex : Keyword) (r : Refinement apex)
  → (reflectChar : ∀ {u} (d : PowerType (Kr r) u) → Char r (reflect apex (lift⊏ r d)))
  → Keyword
refine apex r reflectChar = record
  { name    = Refinement.name r
  ; K       = Kr r
  ; reflect = λ d → (reflect apex (lift⊏ r d) , reflectChar d)
  }
