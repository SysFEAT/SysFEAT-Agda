{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Resource Process: 
A Business Resource Process is a Resource Process which is conducted by Business Agent Types (physical resources such as Org-Unit Type, System of Resources ,Business Systems) and which describes how these entities act to produce and consume Business Outcome Events.Business Resource Processes include Business Processes and System Processes,

Documentation : https://framework.sysfeat.com/pages/7c40c3c85527466b.htm

External references:
  OMG - UAF - Function: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Function
  OMG - BACM - CapabilityBehavior: https://www.omg.org/spec/BACM/1.0/PDF#page=49
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.7c40c3c85527466b where -- ========== BusinessResourceProcess

open import Agda.Primitive
open import SysFEAT.R-SOF.b4ebbf3e5ffdccdf public -- BusinessBehavior
open import SysFEAT.R-SOF.e2ef095b62147bf9 public -- ResourceActionProcessType
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset
open import SysFEAT.R-SOF.9dcea4535ec76e6c public -- BusinessOutcomeEvent
open import SysFEAT.SOF.24ae31d75ed1c747 public -- BehavioralEvent
open import SysFEAT.C-SOF.57dfc5f555093444 public -- ValueStream

BusinessResourceProcess : ResourceBehaviorMetaClass
BusinessResourceProcess = ResourceBehaviorType


--  BusinessResourceProcess is subTypeOf BusinessBehavior
st-7c40c3c85527466b-b4ebbf3e5ffdccdf : BusinessResourceProcess ⊏ₑ BusinessBehavior
st-7c40c3c85527466b-b4ebbf3e5ffdccdf = polySubTypeOf-identity

--  BusinessResourceProcess is subTypeOf ResourceActionProcessType
st-7c40c3c85527466b-e2ef095b62147bf9 : BusinessResourceProcess ⊏ₑ ResourceActionProcessType
st-7c40c3c85527466b-e2ef095b62147bf9 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Participant Business Agent: 
A Participant Business Agent is a Resource Behavior Participant indicating the role of an Agent actively engaged as a Business Agent Type within a Business Resource Process!
-}
-- Aggregate Member : Participant Business Agent
ParticipantBusinessAgent : IndividualMetaClass
ParticipantBusinessAgent = ClassOfIndividual



--  ParticipantBusinessAgent is subTypeOf ResourceBehaviorParticipant
st-b4ebbe325ffdca40-e0e87af46578a950 : ParticipantBusinessAgent ⊏ₑ ResourceBehaviorParticipant
st-b4ebbe325ffdca40-e0e87af46578a950 = polySubTypeOf-identity

--  ParticipantBusinessAgent is subTypeOf ParticipantResourceAgent
st-b4ebbe325ffdca40-f8e61ffd621dbebc : ParticipantBusinessAgent ⊏ₑ ParticipantResourceAgent
st-b4ebbe325ffdca40-f8e61ffd621dbebc = polySubTypeOf-identity

-- Membership relation
membershipOfParticipantBusinessAgent :  Linkage BusinessResourceProcess ParticipantBusinessAgent
membershipOfParticipantBusinessAgent = make_upwardNestingRelation "participantBusinessAgent membership" "nested participantBusinessAgent"

-- Aggregation relation
aggregationOfBusinessOperatingAssetParticipantBusinessAgent :  Linkage ParticipantBusinessAgent BusinessOperatingAsset
aggregationOfBusinessOperatingAssetParticipantBusinessAgent = make_Relation "BusinessOperatingAsset aggregation" "aggregated BusinessOperatingAsset"

{- participantBusinessAgent : derived relation obtained by composing
   membershipOfParticipantBusinessAgent and aggregationOfBusinessOperatingAssetParticipantBusinessAgent
   It directly links an Business Resource Process to the final aggregated BusinessOperatingAsset
   hiding the reifying ParticipantBusinessAgent
-}
participantBusinessAgent : Linkage BusinessResourceProcess BusinessOperatingAsset
participantBusinessAgent = membershipOfParticipantBusinessAgent  ∘  aggregationOfBusinessOperatingAssetParticipantBusinessAgent



-- -------------------------------------------------------------------------------------------- 
{- Business Resource Process Step: -}
-- Aggregate Member : Business Resource Process Step
BusinessResourceProcessStep : IndividualMetaClass
BusinessResourceProcessStep = ClassOfIndividual



--  BusinessResourceProcessStep is subTypeOf ResourceProcessStep
st-b4ebbe6b5ffdcb19-f8e62045621dbffb : BusinessResourceProcessStep ⊏ₑ ResourceProcessStep
st-b4ebbe6b5ffdcb19-f8e62045621dbffb = polySubTypeOf-identity

--  BusinessResourceProcessStep is subTypeOf BusinessBehaviorPart
st-b4ebbe6b5ffdcb19-b777c1de68b07336 : BusinessResourceProcessStep ⊏ₑ BusinessBehaviorPart
st-b4ebbe6b5ffdcb19-b777c1de68b07336 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessResourceProcessStep :  Linkage BusinessResourceProcess BusinessResourceProcessStep
membershipOfBusinessResourceProcessStep = make_upwardNestingRelation "businessResourceProcessStep membership" "nested businessResourceProcessStep"

-- Aggregation relation
aggregationOfBusinessResourceProcessBusinessResourceProcessStep :  Linkage BusinessResourceProcessStep BusinessResourceProcess
aggregationOfBusinessResourceProcessBusinessResourceProcessStep = make_Relation "BusinessResourceProcess aggregation" "aggregated BusinessResourceProcess"

{- businessResourceProcessStep : derived relation obtained by composing
   membershipOfBusinessResourceProcessStep and aggregationOfBusinessResourceProcessBusinessResourceProcessStep
   It directly links an Business Resource Process to the final aggregated BusinessResourceProcess
   hiding the reifying BusinessResourceProcessStep
-}
businessResourceProcessStep : Linkage BusinessResourceProcess BusinessResourceProcess
businessResourceProcessStep = membershipOfBusinessResourceProcessStep  ∘  aggregationOfBusinessResourceProcessBusinessResourceProcessStep



-- -------------------------------------------------------------------------------------------- 
{- Resource Flow: -}
-- Aggregate Member : Resource Flow
ResourceFlow : IndividualMetaClass
ResourceFlow = ClassOfIndividual



--  ResourceFlow is subTypeOf ResourceObjectFlow
st-4d120c1861b28997-0185194e6222d13a : ResourceFlow ⊏ₑ ResourceObjectFlow
st-4d120c1861b28997-0185194e6222d13a = polySubTypeOf-identity

-- Membership relation
membershipOfResourceFlow :  Linkage BusinessResourceProcess ResourceFlow
membershipOfResourceFlow = make_upwardNestingRelation "resourceFlow membership" "nested resourceFlow"

-- Aggregation relation
aggregationOfBusinessOutcomeEventResourceFlow :  Linkage ResourceFlow BusinessOutcomeEvent
aggregationOfBusinessOutcomeEventResourceFlow = make_Relation "BusinessOutcomeEvent aggregation" "aggregated BusinessOutcomeEvent"

{- resourceFlow : derived relation obtained by composing
   membershipOfResourceFlow and aggregationOfBusinessOutcomeEventResourceFlow
   It directly links an Business Resource Process to the final aggregated BusinessOutcomeEvent
   hiding the reifying ResourceFlow
-}
resourceFlow : Linkage BusinessResourceProcess BusinessOutcomeEvent
resourceFlow = membershipOfResourceFlow  ∘  aggregationOfBusinessOutcomeEventResourceFlow



-- -------------------------------------------------------------------------------------------- 
{- Resource Activity Sequence: -}
-- Aggregate Member : Resource Activity Sequence
ResourceActivitySequence : IndividualMetaClass
ResourceActivitySequence = ClassOfIndividual



--  ResourceActivitySequence is subTypeOf SequenceFlow
st-9d38a85a61c4245a-018518ea6222cfa8 : ResourceActivitySequence ⊏ₑ SequenceFlow
st-9d38a85a61c4245a-018518ea6222cfa8 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceActivitySequence :  Linkage BusinessResourceProcess ResourceActivitySequence
membershipOfResourceActivitySequence = make_upwardNestingRelation "resourceActivitySequence membership" "nested resourceActivitySequence"

-- Aggregation relation
aggregationOfBehavioralEventResourceActivitySequence :  Linkage ResourceActivitySequence BehavioralEvent
aggregationOfBehavioralEventResourceActivitySequence = make_Relation "BehavioralEvent aggregation" "aggregated BehavioralEvent"

{- resourceActivitySequence : derived relation obtained by composing
   membershipOfResourceActivitySequence and aggregationOfBehavioralEventResourceActivitySequence
   It directly links an Business Resource Process to the final aggregated BehavioralEvent
   hiding the reifying ResourceActivitySequence
-}
resourceActivitySequence : Linkage BusinessResourceProcess BehavioralEvent
resourceActivitySequence = membershipOfResourceActivitySequence  ∘  aggregationOfBehavioralEventResourceActivitySequence



-- -------------------------------------------------------------------------------------------- 
{- Specialized Resource Process: -}
specializedResourceProcess :  Linkage BusinessResourceProcess BusinessResourceProcess
specializedResourceProcess = make_subTypeOf "Specialized Resource Process" "Specialized Resource Process"

postulate -- specializedResourceProcess is subTypeOf specializedBusinessResourceBehavior
  st-325a376666f34350-325a37b666f34b83  : specializedResourceProcess  ⊏⋆ᵣ  specializedBusinessResourceBehavior
postulate -- specializedResourceProcess is subTypeOf specializedResourceProcess
  st-325a376666f34350-325a39d966f353be  : specializedResourceProcess  ⊏⋆ᵣ  specializedResourceProcess

-- -------------------------------------------------------------------------------------------- 
{- Realized Value Stream: -}
realizedValueStream :  Linkage BusinessResourceProcess ValueStream
realizedValueStream = make_subTypeOf "Realized Value Stream" "Realized Value Stream"

postulate -- realizedValueStream is subTypeOf realizedLogicalOperatingAsset
  st-332c473666f17994-332c47ab66f17a2e  : realizedValueStream  ⊏⋆ᵣ  realizedLogicalOperatingAsset
postulate -- realizedValueStream is subTypeOf realizedOperatingProcess
  st-332c473666f17994-325a3a1666f35c35  : realizedValueStream  ⊏⋆ᵣ  realizedOperatingProcess
