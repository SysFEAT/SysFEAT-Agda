{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Business System: 
A Individual Business System is a man made Individual Business Agent that delivers business outcomes.

Documentation : https://framework.sysfeat.com/pages/3642454f6007e80e.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.3642454f6007e80e where -- ========== IndividualBusinessSystem

open import Agda.Primitive
open import SysFEAT.R-SOF.66f8685a620b1440 public -- IndividualBusinessAgent
open import SysFEAT.R-SOF.278675d65b252f4d public -- BusinessSystem

IndividualBusinessSystem : BusinessSystem
IndividualBusinessSystem = IndividualBusinessAgent


--  IndividualBusinessSystem is subTypeOf IndividualBusinessAgent
st-3642454f6007e80e-66f8685a620b1440 : IndividualBusinessSystem ⊏ₑ IndividualBusinessAgent
st-3642454f6007e80e-66f8685a620b1440 = polySubTypeOf-identity

postulate -- IndividualBusinessSystem is PowerInstanceOf Business System
  pi-7991104f6b2485a6 : IndividualBusinessSystem ∷ₚₑ BusinessSystem

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Individual System Component: -}
-- Aggregate Member : Individual System Component
IndividualSystemComponent : AgentTypePart
IndividualSystemComponent = AgentPart



--  IndividualSystemComponent is subTypeOf IndividualBusinessAgentPart
st-9d38a3d061c41a2b-66f868de620b14e6 : IndividualSystemComponent ⊏ₑ IndividualBusinessAgentPart
st-9d38a3d061c41a2b-66f868de620b14e6 = polySubTypeOf-identity

-- Membership relation
membershipOfIndividualSystemComponent :  Linkage IndividualBusinessSystem IndividualSystemComponent
membershipOfIndividualSystemComponent = make_upwardNestingRelation "individualSystemComponent membership" "nested individualSystemComponent"

-- Aggregation relation
aggregationOfIndividualBusinessSystemIndividualSystemComponent :  Linkage IndividualSystemComponent IndividualBusinessSystem
aggregationOfIndividualBusinessSystemIndividualSystemComponent = make_Relation "IndividualBusinessSystem aggregation" "aggregated IndividualBusinessSystem"

{- individualSystemComponent : derived relation obtained by composing
   membershipOfIndividualSystemComponent and aggregationOfIndividualBusinessSystemIndividualSystemComponent
   It directly links an Individual Business System to the final aggregated IndividualBusinessSystem
   hiding the reifying IndividualSystemComponent
-}
individualSystemComponent : Linkage IndividualBusinessSystem IndividualBusinessSystem
individualSystemComponent = membershipOfIndividualSystemComponent  ∘  aggregationOfIndividualBusinessSystemIndividualSystemComponent


