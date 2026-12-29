{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Agent: 
An Individual Agent is an Individual Operating Asset that exists in space/time and that is able to participate actively to Action Process Typees and/or to conduct Action Process Types.Examples:. The state of the Eiffel tower during the 1900 World Fair, with its improved elevators and electric illuminations (Apr 14, 1900 - Nov 12, 1900).. William Shakespeare in its early theatrical career (1592-1600).. Confucius in its early childhood.. Oackland digital hospital after its renovation (2022 - ...).

Documentation : https://framework.sysfeat.com/pages/9e3837e46192fcad.htm

External references:
  OpenGroup - ArchiMate - Internal Active Structure Element: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Active-Structure-Elements
  OMG - KerML - Object: https://www.omg.org/spec/KerML/1.0/PDF#page=338
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.9e3837e46192fcad where -- ========== IndividualAgent

open import Agda.Primitive
open import SysFEAT.SOF.9f61cf9166833fb7 public -- IndividualOperatingAsset
open import SysFEAT.SOF.0ce825456b186602 public -- ServiceInterchange
open import SysFEAT.SOF.a273b4f465b7a81f public -- IndividualProcess
open import SysFEAT.SOF.79368381561716a6 public -- AgentType

IndividualAgent : AgentType
IndividualAgent = IndividualOperatingAsset


--  IndividualAgent is subTypeOf IndividualOperatingAsset
st-9e3837e46192fcad-9f61cf9166833fb7 : IndividualAgent ⊏ₑ IndividualOperatingAsset
st-9e3837e46192fcad-9f61cf9166833fb7 = polySubTypeOf-identity

postulate -- IndividualAgent is PowerInstanceOf Agent Type
  pi-64ad81da68ce5cb9 : IndividualAgent ∷ₚₑ AgentType

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Interaction Channel: -}
-- Aggregate Member : Interaction Channel
InteractionChannel : TemporalOrderingType
InteractionChannel = TemporalOrdering



--  InteractionChannel is subTypeOf TemporalOrdering
st-86a58f456b3312e8-255744cb6758a69e : InteractionChannel ⊏ₑ TemporalOrdering
st-86a58f456b3312e8-255744cb6758a69e = polySubTypeOf-identity

-- Membership relation
membershipOfInteractionChannel :  Linkage IndividualAgent InteractionChannel
membershipOfInteractionChannel = make_upwardNestingRelation "interactionChannel membership" "nested interactionChannel"

-- Aggregation relation
aggregationOfServiceInterchangeInteractionChannel :  Linkage InteractionChannel ServiceInterchange
aggregationOfServiceInterchangeInteractionChannel = make_Relation "ServiceInterchange aggregation" "aggregated ServiceInterchange"

{- interactionChannel : derived relation obtained by composing
   membershipOfInteractionChannel and aggregationOfServiceInterchangeInteractionChannel
   It directly links an Individual Agent to the final aggregated ServiceInterchange
   hiding the reifying InteractionChannel
-}
interactionChannel : Linkage IndividualAgent ServiceInterchange
interactionChannel = membershipOfInteractionChannel  ∘  aggregationOfServiceInterchangeInteractionChannel



-- -------------------------------------------------------------------------------------------- 
{- Agent Part: 
An Agent Part is an Individual Operating Part whose spatio-temporal extent coincides exactly with that of its part Agent Part.The spatio-temporal extent of the whole Individual Agent encompasses at least the mereological sum of its Agent Parts, as connected by its Interaction Channel.
-}
-- Aggregate Member : Agent Part
AgentPart : AgentPartType
AgentPart = IndividualOperatingPart



--  AgentPart is subTypeOf IndividualOperatingPart
st-9d389f6761c4127d-d8ee780d68d224c2 : AgentPart ⊏ₑ IndividualOperatingPart
st-9d389f6761c4127d-d8ee780d68d224c2 = polySubTypeOf-identity

-- Membership relation
membershipOfAgentPart :  Linkage IndividualAgent AgentPart
membershipOfAgentPart = make_upwardNestingRelation "agentPart membership" "nested agentPart"

-- Aggregation relation
aggregationOfIndividualAgentAgentPart :  Linkage AgentPart IndividualAgent
aggregationOfIndividualAgentAgentPart = make_Relation "IndividualAgent aggregation" "aggregated IndividualAgent"

{- agentPart : derived relation obtained by composing
   membershipOfAgentPart and aggregationOfIndividualAgentAgentPart
   It directly links an Individual Agent to the final aggregated IndividualAgent
   hiding the reifying AgentPart
-}
agentPart : Linkage IndividualAgent IndividualAgent
agentPart = membershipOfAgentPart  ∘  aggregationOfIndividualAgentAgentPart



-- -------------------------------------------------------------------------------------------- 
{- Performed Process: -}
-- Aggregate Member : Performed Process
PerformedProcess : ClassOfBoundedIndividualPart
PerformedProcess = BoundedIndividualPart



--  PerformedProcess is subTypeOf IndividualOperatingPart
st-f6e6bc086b273166-d8ee780d68d224c2 : PerformedProcess ⊏ₑ IndividualOperatingPart
st-f6e6bc086b273166-d8ee780d68d224c2 = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedProcess :  Linkage IndividualAgent PerformedProcess
membershipOfPerformedProcess = make_upwardNestingRelation "performedProcess membership" "nested performedProcess"

-- Aggregation relation
aggregationOfIndividualProcessPerformedProcess :  Linkage PerformedProcess IndividualProcess
aggregationOfIndividualProcessPerformedProcess = make_Relation "IndividualProcess aggregation" "aggregated IndividualProcess"

{- performedProcess : derived relation obtained by composing
   membershipOfPerformedProcess and aggregationOfIndividualProcessPerformedProcess
   It directly links an Individual Agent to the final aggregated IndividualProcess
   hiding the reifying PerformedProcess
-}
performedProcess : Linkage IndividualAgent IndividualProcess
performedProcess = membershipOfPerformedProcess  ∘  aggregationOfIndividualProcessPerformedProcess


