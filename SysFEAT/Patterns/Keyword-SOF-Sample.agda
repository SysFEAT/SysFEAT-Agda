{- ==============================================================================
   SKETCH — Keyword instantiation : BoundedIndividual ▸ IndividualAgent / AgentType
   ------------------------------------------------------------------------------
   Ontological primitives (characteristics, reflection obligations) are MODULE
   PARAMETERS, not postulates : every result is a CONDITIONAL THEOREM and the
   module stays --safe.  In the repository they become the few named postulates
   that carry the ontological content (epistemic status : ontological declaration).
   ============================================================================ -}

{-# OPTIONS --safe --cubical --guardedness #-}

open import SysFEAT.Patterns.Keyword

module SysFEAT.Patterns.Keyword-SOF-Sample
  -- characteristics (ontological primitives)
  (IsIndividual : ∀ {u} → Entity u → Set u)
  (IsBounded    : ∀ {u} → Σ (Entity u) IsIndividual → Set u)
  (IsAgent      : ∀ {u} → Σ (Σ (Entity u) IsIndividual) IsBounded → Set u)
  (IsProcess    : ∀ {u} → Σ (Σ (Entity u) IsIndividual) IsBounded → Set u)
  where

-- ============================================================================
-- Upper Ontology : Entity ▸ Individual ▸ Bounded Individual
-- ============================================================================
rIndividual : Refinement EntityKW
rIndividual = record { name = "Individual" ; Char = IsIndividual }

-- ONE reflection obligation per keyword = the content of "its PT is reflexive"
module Upper
  (reflect-Individual : ∀ {u} (d : PowerType (Kr rIndividual) u)
                        → IsIndividual {lsuc u} (reflect EntityKW (lift⊏ rIndividual d)))
  where

  IndividualKW : Keyword
  IndividualKW = refine EntityKW rIndividual reflect-Individual

  rBounded : Refinement IndividualKW
  rBounded = record { name = "Bounded Individual" ; Char = IsBounded }

  module Bounded
    (reflect-Bounded : ∀ {u} (d : PowerType (Kr rBounded) u)
                       → IsBounded {lsuc u} (reflect IndividualKW (lift⊏ rBounded d)))
    where

    BoundedIndividualKW : Keyword
    BoundedIndividualKW = refine IndividualKW rBounded reflect-Bounded

    rAgent : Refinement BoundedIndividualKW
    rAgent = record { name = "Individual Agent" ; Char = IsAgent }

    rProcess : Refinement BoundedIndividualKW
    rProcess = record { name = "Individual Process" ; Char = IsProcess }

    -- ========================================================================
    -- SOF : Individual Agent / Individual Process
    -- ========================================================================
    module SOF
      (reflect-Agent   : ∀ {u} (d : PowerType (Kr rAgent) u)
                         → IsAgent {lsuc u} (reflect BoundedIndividualKW (lift⊏ rAgent d)))
      (reflect-Process : ∀ {u} (d : PowerType (Kr rProcess) u)
                         → IsProcess {lsuc u} (reflect BoundedIndividualKW (lift⊏ rProcess d)))
      where

      IndividualAgentKW : Keyword
      IndividualAgentKW = refine BoundedIndividualKW rAgent reflect-Agent

      IndividualProcessKW : Keyword
      IndividualProcessKW = refine BoundedIndividualKW rProcess reflect-Process

      -- ---- DSL surface : "keyConcept : its reflexive PowerType ; = its Apex" --
      ClassOfBoundedIndividual : ClassOfEntity (lsuc lzero)
      ClassOfBoundedIndividual = PT BoundedIndividualKW lzero

      AgentType : ClassOfEntity (lsuc lzero)
      AgentType = PT IndividualAgentKW lzero

      ActionProcessType : ClassOfEntity (lsuc lzero)
      ActionProcessType = PT IndividualProcessKW lzero

      IndividualAgent : AgentType                          -- (a) typed by its own powertype
      IndividualAgent = asDeclaration IndividualAgentKW

      IndividualAgent-apex : proj₁ IndividualAgent ⊏ K BoundedIndividualKW lzero
      IndividualAgent-apex = toApex rAgent                 -- (c) carrier = Apex (projection)

      IndividualAgent-asBounded : ClassOfBoundedIndividual  -- also a declaration of its Apex keyword
      IndividualAgent-asBounded = lift⊏ rAgent IndividualAgent

      -- ---- (b) reflexivity and its consequence : THEOREMS ----------------------
      AgentType-isReflexive : AgentType ⊏ₘₑ K IndividualAgentKW (lsuc lzero)
      AgentType-isReflexive = reflexiveEdge IndividualAgentKW

      AgentType-selfInstance : AgentType ∷ PT IndividualAgentKW (lsuc lzero)
      AgentType-selfInstance = selfInstance IndividualAgentKW

      -- ---- Model level : declaring DIRECTLY as an Individual Agent ------------
      module ResponsibleHuman (IsResponsible : K IndividualAgentKW lzero → Set) where

        ResponsibleHumanEntity : AgentType
        ResponsibleHumanEntity =
          (Σ (K IndividualAgentKW lzero) IsResponsible , subTypeOf-fromCoercion proj₁)

        -- classification by AgentType is DERIVED (powertype closure), not asserted
        ResponsibleHumanEntity-∷-AgentType : proj₁ ResponsibleHumanEntity ∷ AgentType
        ResponsibleHumanEntity-∷-AgentType =
          declared-isInstance IndividualAgentKW ResponsibleHumanEntity

      -- ---- No definitional collapse : this does NOT typecheck -----------------
      --   collapse : K IndividualAgentKW lzero ≡ K IndividualProcessKW lzero
      --   collapse = refl
