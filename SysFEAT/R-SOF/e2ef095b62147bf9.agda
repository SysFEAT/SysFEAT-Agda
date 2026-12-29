{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Action Process Type: 
A Resource Action Process Type is a Action Process Type that describes a typical course of action intended to produce and react to Resource Outcome Events, through the involvement of Resource Agent Types (Participant Resource Agent).During its course of action, a Resource Action Process Type consumes or produces Resource Assets.1) It may memorize or access Resource Assets to and from its Process Stores.2) It may receive Resource Assets at its boundary: Resource Outcome Consumptions.3) It may signal the production of Resource Assets at its boundary: Resource Outcome Productions.The course of actions of an Resource Action Process Type is constrained by the application of rules (Resource Rule Enforcement) that define what is allowed and not allowed to do.Within SysFEAT, we can examine Resource Action Process Typees from two distinct perspectives:a) An operations business perspective is offered by Business Processes.c) An automated viewpoint is provided by System Processes.

Documentation : https://framework.sysfeat.com/pages/e2ef095b62147bf9.htm

External references:
  OMG - UAF - Function: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Function
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.e2ef095b62147bf9 where -- ========== ResourceActionProcessType

open import Agda.Primitive
open import SysFEAT.R-SOF.0185cd936221bd72 public -- ResourceBehaviorType
open import SysFEAT.SOF.d682ef5e56144e77 public -- ActionProcessType
open import SysFEAT.EA.0185cc626221bb37 public -- BusinessEvent
open import SysFEAT.R-SOF.f8e61da0621db6fa public -- ResourceOperatingAssetType
open import SysFEAT.R-SOF.6a70c0b36787698c public -- ResourceOutcomeEvent
open import SysFEAT.SOF.d6cd116d5ab97525 public -- InformationDomainClass

ResourceActionProcessType : ResourceBehaviorMetaClass
ResourceActionProcessType = ResourceBehaviorType


--  ResourceActionProcessType is subTypeOf ResourceBehaviorType
st-e2ef095b62147bf9-0185cd936221bd72 : ResourceActionProcessType ⊏ₑ ResourceBehaviorType
st-e2ef095b62147bf9-0185cd936221bd72 = polySubTypeOf-identity

--  ResourceActionProcessType is subTypeOf ActionProcessType
st-e2ef095b62147bf9-d682ef5e56144e77 : ResourceActionProcessType ⊏ₑ ActionProcessType
st-e2ef095b62147bf9-d682ef5e56144e77 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Specialized Resource Process: -}
specializedResourceProcess :  Linkage ResourceActionProcessType ResourceActionProcessType
specializedResourceProcess = make_subTypeOf "Specialized Resource Process" "Specialized Resource Process"

postulate -- specializedResourceProcess is subTypeOf specializedProcess
  st-325a39d966f353be-325a376e66f345e2  : specializedResourceProcess  ⊏⋆ᵣ  specializedProcess
postulate -- specializedResourceProcess is subTypeOf specializedResourceBehavior
  st-325a39d966f353be-325a376866f343d3  : specializedResourceProcess  ⊏⋆ᵣ  specializedResourceBehavior

-- -------------------------------------------------------------------------------------------- 
{- Realized Operating Process: -}
realizedOperatingProcess :  Linkage ResourceActionProcessType ResourceActionProcessType
realizedOperatingProcess = make_subTypeOf "Realized Operating Process" "Realized Operating Process"

postulate -- realizedOperatingProcess is subTypeOf realizedProces
  st-325a3a1666f35c35-325a3a1466f35b22  : realizedOperatingProcess  ⊏⋆ᵣ  realizedProces

-- -------------------------------------------------------------------------------------------- 
{- Sequence Flow: -}
-- Aggregate Member : Sequence Flow
SequenceFlow : IndividualMetaClass
SequenceFlow = ClassOfIndividual



--  SequenceFlow is subTypeOf SequenceFlow
st-018518ea6222cfa8-40d5416b5ee36739 : SequenceFlow ⊏ₑ SequenceFlow
st-018518ea6222cfa8-40d5416b5ee36739 = polySubTypeOf-identity

-- Membership relation
membershipOfSequenceFlow :  Linkage ResourceActionProcessType SequenceFlow
membershipOfSequenceFlow = make_upwardNestingRelation "sequenceFlow membership" "nested sequenceFlow"

-- Aggregation relation
aggregationOfBusinessEventSequenceFlow :  Linkage SequenceFlow BusinessEvent
aggregationOfBusinessEventSequenceFlow = make_Relation "BusinessEvent aggregation" "aggregated BusinessEvent"

{- sequenceFlow : derived relation obtained by composing
   membershipOfSequenceFlow and aggregationOfBusinessEventSequenceFlow
   It directly links an Resource Action Process Type to the final aggregated BusinessEvent
   hiding the reifying SequenceFlow
-}
sequenceFlow : Linkage ResourceActionProcessType BusinessEvent
sequenceFlow = membershipOfSequenceFlow  ∘  aggregationOfBusinessEventSequenceFlow



-- -------------------------------------------------------------------------------------------- 
{- Participant Resource Agent: -}
-- Aggregate Member : Participant Resource Agent
ParticipantResourceAgent : IndividualMetaClass
ParticipantResourceAgent = ClassOfIndividual



--  ParticipantResourceAgent is subTypeOf ResourceBehaviorParticipant
st-f8e61ffd621dbebc-e0e874626578a341 : ParticipantResourceAgent ⊏ₑ ResourceBehaviorParticipant
st-f8e61ffd621dbebc-e0e874626578a341 = polySubTypeOf-identity

--  ParticipantResourceAgent is subTypeOf ActiveParticipantType
st-f8e61ffd621dbebc-004b041f5ebd1119 : ParticipantResourceAgent ⊏ₑ ActiveParticipantType
st-f8e61ffd621dbebc-004b041f5ebd1119 = polySubTypeOf-identity

-- Membership relation
membershipOfParticipantResourceAgent :  Linkage ResourceActionProcessType ParticipantResourceAgent
membershipOfParticipantResourceAgent = make_upwardNestingRelation "participantResourceAgent membership" "nested participantResourceAgent"

-- Aggregation relation
aggregationOfResourceOperatingAssetTypeParticipantResourceAgent :  Linkage ParticipantResourceAgent ResourceOperatingAssetType
aggregationOfResourceOperatingAssetTypeParticipantResourceAgent = make_Relation "ResourceOperatingAssetType aggregation" "aggregated ResourceOperatingAssetType"

{- participantResourceAgent : derived relation obtained by composing
   membershipOfParticipantResourceAgent and aggregationOfResourceOperatingAssetTypeParticipantResourceAgent
   It directly links an Resource Action Process Type to the final aggregated ResourceOperatingAssetType
   hiding the reifying ParticipantResourceAgent
-}
participantResourceAgent : Linkage ResourceActionProcessType ResourceOperatingAssetType
participantResourceAgent = membershipOfParticipantResourceAgent  ∘  aggregationOfResourceOperatingAssetTypeParticipantResourceAgent



-- -------------------------------------------------------------------------------------------- 
{- Resource Object Flow: -}
-- Aggregate Member : Resource Object Flow
ResourceObjectFlow : IndividualMetaClass
ResourceObjectFlow = ClassOfIndividual



--  ResourceObjectFlow is subTypeOf ObjectFlow
st-0185194e6222d13a-e4c0fff75ed0ec45 : ResourceObjectFlow ⊏ₑ ObjectFlow
st-0185194e6222d13a-e4c0fff75ed0ec45 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceObjectFlow :  Linkage ResourceActionProcessType ResourceObjectFlow
membershipOfResourceObjectFlow = make_upwardNestingRelation "resourceObjectFlow membership" "nested resourceObjectFlow"

-- Aggregation relation
aggregationOfResourceOutcomeEventResourceObjectFlow :  Linkage ResourceObjectFlow ResourceOutcomeEvent
aggregationOfResourceOutcomeEventResourceObjectFlow = make_Relation "ResourceOutcomeEvent aggregation" "aggregated ResourceOutcomeEvent"

{- resourceObjectFlow : derived relation obtained by composing
   membershipOfResourceObjectFlow and aggregationOfResourceOutcomeEventResourceObjectFlow
   It directly links an Resource Action Process Type to the final aggregated ResourceOutcomeEvent
   hiding the reifying ResourceObjectFlow
-}
resourceObjectFlow : Linkage ResourceActionProcessType ResourceOutcomeEvent
resourceObjectFlow = membershipOfResourceObjectFlow  ∘  aggregationOfResourceOutcomeEventResourceObjectFlow



-- -------------------------------------------------------------------------------------------- 
{- Operating Process Store: -}
-- Aggregate Member : Operating Process Store
OperatingProcessStore : IndividualMetaClass
OperatingProcessStore = ClassOfIndividual



--  OperatingProcessStore is subTypeOf ProcessStore
st-d69196306228f16e-e4c003255ed1f037 : OperatingProcessStore ⊏ₑ ProcessStore
st-d69196306228f16e-e4c003255ed1f037 = polySubTypeOf-identity

-- Membership relation
membershipOfOperatingProcessStore :  Linkage ResourceActionProcessType OperatingProcessStore
membershipOfOperatingProcessStore = make_upwardNestingRelation "operatingProcessStore membership" "nested operatingProcessStore"

-- Aggregation relation
aggregationOfInformationDomainClassOperatingProcessStore :  Linkage OperatingProcessStore InformationDomainClass
aggregationOfInformationDomainClassOperatingProcessStore = make_Relation "InformationDomainClass aggregation" "aggregated InformationDomainClass"

{- operatingProcessStore : derived relation obtained by composing
   membershipOfOperatingProcessStore and aggregationOfInformationDomainClassOperatingProcessStore
   It directly links an Resource Action Process Type to the final aggregated InformationDomainClass
   hiding the reifying OperatingProcessStore
-}
operatingProcessStore : Linkage ResourceActionProcessType InformationDomainClass
operatingProcessStore = membershipOfOperatingProcessStore  ∘  aggregationOfInformationDomainClassOperatingProcessStore



-- -------------------------------------------------------------------------------------------- 
{- Resource Process Step: -}
-- Aggregate Member : Resource Process Step
ResourceProcessStep : IndividualMetaClass
ResourceProcessStep = ClassOfIndividual



--  ResourceProcessStep is subTypeOf ProcessStepType
st-f8e62045621dbffb-8e1390925ebe3db7 : ResourceProcessStep ⊏ₑ ProcessStepType
st-f8e62045621dbffb-8e1390925ebe3db7 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceProcessStep :  Linkage ResourceActionProcessType ResourceProcessStep
membershipOfResourceProcessStep = make_upwardNestingRelation "resourceProcessStep membership" "nested resourceProcessStep"

-- Aggregation relation
aggregationOfResourceBehaviorTypeResourceProcessStep :  Linkage ResourceProcessStep ResourceBehaviorType
aggregationOfResourceBehaviorTypeResourceProcessStep = make_Relation "ResourceBehaviorType aggregation" "aggregated ResourceBehaviorType"

{- resourceProcessStep : derived relation obtained by composing
   membershipOfResourceProcessStep and aggregationOfResourceBehaviorTypeResourceProcessStep
   It directly links an Resource Action Process Type to the final aggregated ResourceBehaviorType
   hiding the reifying ResourceProcessStep
-}
resourceProcessStep : Linkage ResourceActionProcessType ResourceBehaviorType
resourceProcessStep = membershipOfResourceProcessStep  ∘  aggregationOfResourceBehaviorTypeResourceProcessStep


