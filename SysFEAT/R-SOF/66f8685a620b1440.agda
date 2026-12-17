{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Business Agent: 
An Individual Business Agent is an Individual Resource Agent which produces Business Outcome Events of the enterprise.

Documentation : https://framework.sysfeat.com/pages/66f8685a620b1440.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.66f8685a620b1440 where -- ========== IndividualBusinessAgent

open import Agda.Primitive
open import SysFEAT.R-SOF.62ff75f363765899 public -- IndividualBusinessAsset
open import SysFEAT.R-SOF.fe1c231267880201 public -- IndividualResourceAgent
open import SysFEAT.R-SOF.bcebd31f5491302c public -- BusinessAgentType

IndividualBusinessAgent : BusinessAgentType
IndividualBusinessAgent = IndividualBusinessAsset


--  IndividualBusinessAgent is subTypeOf IndividualBusinessAsset
st-66f8685a620b1440-62ff75f363765899 : IndividualBusinessAgent ⊏ₑ IndividualBusinessAsset
st-66f8685a620b1440-62ff75f363765899 = polySubTypeOf-identity

--  IndividualBusinessAgent is subTypeOf IndividualResourceAgent
st-66f8685a620b1440-fe1c231267880201 : IndividualBusinessAgent ⊏ₑ IndividualResourceAgent
st-66f8685a620b1440-fe1c231267880201 = polySubTypeOf-identity

postulate -- IndividualBusinessAgent is PowerInstanceOf Business Agent Type
  pi-4e5651f568de499f : IndividualBusinessAgent ∷ₚₑ BusinessAgentType

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Individual Business Agent Part: -}
-- Aggregate Member : Individual Business Agent Part
IndividualBusinessAgentPart : AgentTypePart
IndividualBusinessAgentPart = AgentPart



--  IndividualBusinessAgentPart is subTypeOf IndividualResourceAgentPart
st-66f868de620b14e6-fe1c2ae667880c06 : IndividualBusinessAgentPart ⊏ₑ IndividualResourceAgentPart
st-66f868de620b14e6-fe1c2ae667880c06 = polySubTypeOf-identity

-- Membership relation
membershipOfIndividualBusinessAgentPart :  Linkage IndividualBusinessAgent IndividualBusinessAgentPart
membershipOfIndividualBusinessAgentPart = make_upwardNestingRelation "individualBusinessAgentPart membership" "nested individualBusinessAgentPart"

-- Aggregation relation
aggregationOfIndividualBusinessAgentIndividualBusinessAgentPart :  Linkage IndividualBusinessAgentPart IndividualBusinessAgent
aggregationOfIndividualBusinessAgentIndividualBusinessAgentPart = make_Relation "IndividualBusinessAgent aggregation" "aggregated IndividualBusinessAgent"

{- individualBusinessAgentPart : derived relation obtained by composing
   membershipOfIndividualBusinessAgentPart and aggregationOfIndividualBusinessAgentIndividualBusinessAgentPart
   It directly links an Individual Business Agent to the final aggregated IndividualBusinessAgent
   hiding the reifying IndividualBusinessAgentPart
-}
individualBusinessAgentPart : Linkage IndividualBusinessAgent IndividualBusinessAgent
individualBusinessAgentPart = membershipOfIndividualBusinessAgentPart  ∘  aggregationOfIndividualBusinessAgentIndividualBusinessAgentPart


