{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Process: 
Individual Process is the root instance of Action Process Type.Examples:. The first Plinian phase of the Mount Vesuvius eruption (18 to 20 hour, Aug. 24 A.D. 79), that projected a column of volcanic debris and hot gases.

Documentation : https://framework.sysfeat.com/pages/a273b4f465b7a81f.htm

External references:
  OpenGroup - ArchiMate - Process: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Specializations-of-Structure-and-Behavior-Elements
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.a273b4f465b7a81f where -- ========== IndividualProcess

open import Agda.Primitive
open import SysFEAT.SOF.e9af119866e86785 public -- IndividualBehavior
open import SysFEAT.SOF.d682ef5e56144e77 public -- ActionProcessType
open import SysFEAT.SOF.9f61cf9166833fb7 public -- IndividualOperatingAsset

IndividualProcess : ActionProcessType
IndividualProcess = IndividualBehavior


--  IndividualProcess is subTypeOf IndividualBehavior
st-a273b4f465b7a81f-e9af119866e86785 : IndividualProcess ⊏ₑ IndividualBehavior
st-a273b4f465b7a81f-e9af119866e86785 = polySubTypeOf-identity

postulate -- IndividualProcess is PowerInstanceOf Action Process Type
  pi-a44facab6749d875 : IndividualProcess ∷ₚₑ ActionProcessType

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Active Participant: 
An Active Participant is the Bounded Member Individual of an Individual Agent that indicates that the aggregated Individual Agent is an active participant of the Individual Process.
-}
-- Aggregate Member : Active Participant
ActiveParticipant : ActiveParticipantType
ActiveParticipant = IndividualParticipant



--  ActiveParticipant is subTypeOf IndividualParticipant
st-e9af10cd66e865ee-ffb9014568d36d76 : ActiveParticipant ⊏ₑ IndividualParticipant
st-e9af10cd66e865ee-ffb9014568d36d76 = polySubTypeOf-identity

-- Membership relation
membershipOfActiveParticipant :  Linkage IndividualProcess ActiveParticipant
membershipOfActiveParticipant = make_upwardNestingRelation "activeParticipant membership" "nested activeParticipant"

-- Aggregation relation
aggregationOfIndividualOperatingAssetActiveParticipant :  Linkage ActiveParticipant IndividualOperatingAsset
aggregationOfIndividualOperatingAssetActiveParticipant = make_Relation "IndividualOperatingAsset aggregation" "aggregated IndividualOperatingAsset"

{- activeParticipant : derived relation obtained by composing
   membershipOfActiveParticipant and aggregationOfIndividualOperatingAssetActiveParticipant
   It directly links an Individual Process to the final aggregated IndividualOperatingAsset
   hiding the reifying ActiveParticipant
-}
activeParticipant : Linkage IndividualProcess IndividualOperatingAsset
activeParticipant = membershipOfActiveParticipant  ∘  aggregationOfIndividualOperatingAssetActiveParticipant



-- -------------------------------------------------------------------------------------------- 
{- Individual Process Step: -}
-- Aggregate Member : Individual Process Step
IndividualProcessStep : ProcessStepType
IndividualProcessStep = IndividualBehaviorPart



--  IndividualProcessStep is subTypeOf IndividualBehaviorPart
st-ffb903ac68d37181-ffb9011b68d36c96 : IndividualProcessStep ⊏ₑ IndividualBehaviorPart
st-ffb903ac68d37181-ffb9011b68d36c96 = polySubTypeOf-identity

-- Membership relation
membershipOfIndividualProcessStep :  Linkage IndividualProcess IndividualProcessStep
membershipOfIndividualProcessStep = make_upwardNestingRelation "individualProcessStep membership" "nested individualProcessStep"

-- Aggregation relation
aggregationOfIndividualProcessIndividualProcessStep :  Linkage IndividualProcessStep IndividualProcess
aggregationOfIndividualProcessIndividualProcessStep = make_Relation "IndividualProcess aggregation" "aggregated IndividualProcess"

{- individualProcessStep : derived relation obtained by composing
   membershipOfIndividualProcessStep and aggregationOfIndividualProcessIndividualProcessStep
   It directly links an Individual Process to the final aggregated IndividualProcess
   hiding the reifying IndividualProcessStep
-}
individualProcessStep : Linkage IndividualProcess IndividualProcess
individualProcessStep = membershipOfIndividualProcessStep  ∘  aggregationOfIndividualProcessIndividualProcessStep


