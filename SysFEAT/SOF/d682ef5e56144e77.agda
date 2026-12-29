{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Action Process Type: 
An Action Process Type is a Behavior Type that describes a typical course of action intended to produce Outcomes, through the involvement of Agent Types as Active Participant Types.During its course of action, a process consumes or produces Functional Assets, including Information Assets.1) It may memorize or access Information Assets from and to its Process Stores.2) It may receive Functional Assets at its boundary: Outcome Consumptions.3) It may signal the production of Functional Assets at its boundary: Outcome Productions.The course of actions of a Action Process Type is constrained (Rule Enforcement) by the application of Behavioral Rules that define what is allowed and not allowed to do.Within SysFEAT, we can examine Action Process Typees from two distinct perspectives:a) A conceptual standpoint is provided by Value Streams.b) A concrete implementation standpoint is provided by Resource Action Process Typees.

Documentation : https://framework.sysfeat.com/pages/d682ef5e56144e77.htm

External references:
  OpenGroup - ArchiMate - Process: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Specializations-of-Structure-and-Behavior-Elements
  OMG - UML - Activity: https://www.omg.org/spec/UML/2.5.1/PDF#page=415
  ISO 9000 - 3.4.1 - Process: https://www.iso.org/obp/ui/#iso:std:iso:9000:ed-4:v1:en3.4.1.Process
  OMG - BPMN - Process: https://www.omg.org/spec/BPMN/2.0.2/PDF#page=173
  Russell Ackoff - System of Concepts - Process: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#Process
  ISO 15926 - ClassOfActivity: https://15926.blog/topics/data-model/index.htm#ClassOfActivity
  WordNet - Process: https://en-word.net/ili/i40766
  Merriam Webster - Process: https://www.merriam-webster.com/dictionary/process
  OMG - UAF - Process: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Process
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.d682ef5e56144e77 where -- ========== ActionProcessType

open import Agda.Primitive
open import SysFEAT.SOF.986cd4ec5ffca3ac public -- BehaviorType
open import SysFEAT.SOF.24ae31d75ed1c747 public -- BehavioralEvent
open import SysFEAT.SOF.30223b5c5ec90c01 public -- OutcomeEvent
open import SysFEAT.UpperOntology.60876d5c68de82f2 public -- BoundedIndividualMetaClass
open import SysFEAT.SOF.a371a43b5b865817 public -- OperatingAssetType
open import SysFEAT.SOF.d6cd116d5ab97525 public -- InformationDomainClass

ActionProcessType : BehaviorMetaClass
ActionProcessType = BehaviorType


--  ActionProcessType is subTypeOf BehaviorType
st-d682ef5e56144e77-986cd4ec5ffca3ac : ActionProcessType ⊏ₑ BehaviorType
st-d682ef5e56144e77-986cd4ec5ffca3ac = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Sequence Flow: 
A Sequence Flow is used to show the order in which steps of a process will be performed. Each sequence flow has only one source and only one target. 
-}
-- Aggregate Member : Sequence Flow
SequenceFlow : IndividualMetaClass
SequenceFlow = ClassOfIndividual



--  SequenceFlow is subTypeOf BehaviorOrdering
st-40d5416b5ee36739-1144aedf6b1f49ca : SequenceFlow ⊏ₑ BehaviorOrdering
st-40d5416b5ee36739-1144aedf6b1f49ca = polySubTypeOf-identity

-- Membership relation
membershipOfSequenceFlow :  Linkage ActionProcessType SequenceFlow
membershipOfSequenceFlow = make_upwardNestingRelation "sequenceFlow membership" "nested sequenceFlow"

-- Aggregation relation
aggregationOfBehavioralEventSequenceFlow :  Linkage SequenceFlow BehavioralEvent
aggregationOfBehavioralEventSequenceFlow = make_Relation "BehavioralEvent aggregation" "aggregated BehavioralEvent"

{- sequenceFlow : derived relation obtained by composing
   membershipOfSequenceFlow and aggregationOfBehavioralEventSequenceFlow
   It directly links an Action Process Type to the final aggregated BehavioralEvent
   hiding the reifying SequenceFlow
-}
sequenceFlow : Linkage ActionProcessType BehavioralEvent
sequenceFlow = membershipOfSequenceFlow  ∘  aggregationOfBehavioralEventSequenceFlow



-- -------------------------------------------------------------------------------------------- 
{- Object Flow: 
Object Flow is a Sequence Flow that convey from its source 
-}
-- Aggregate Member : Object Flow
ObjectFlow : IndividualMetaClass
ObjectFlow = ClassOfIndividual



--  ObjectFlow is subTypeOf SequenceFlow
st-e4c0fff75ed0ec45-40d5416b5ee36739 : ObjectFlow ⊏ₑ SequenceFlow
st-e4c0fff75ed0ec45-40d5416b5ee36739 = polySubTypeOf-identity

-- Membership relation
membershipOfObjectFlow :  Linkage ActionProcessType ObjectFlow
membershipOfObjectFlow = make_upwardNestingRelation "objectFlow membership" "nested objectFlow"

-- Aggregation relation
aggregationOfOutcomeEventObjectFlow :  Linkage ObjectFlow OutcomeEvent
aggregationOfOutcomeEventObjectFlow = make_Relation "OutcomeEvent aggregation" "aggregated OutcomeEvent"

{- objectFlow : derived relation obtained by composing
   membershipOfObjectFlow and aggregationOfOutcomeEventObjectFlow
   It directly links an Action Process Type to the final aggregated OutcomeEvent
   hiding the reifying ObjectFlow
-}
objectFlow : Linkage ActionProcessType OutcomeEvent
objectFlow = membershipOfObjectFlow  ∘  aggregationOfOutcomeEventObjectFlow



-- -------------------------------------------------------------------------------------------- 
{- Specialized Process: -}
specializedProcess :  Linkage ActionProcessType ActionProcessType
specializedProcess = make_subTypeOf "Specialized Process" "Specialized Process"

postulate -- specializedProcess is subTypeOf specializedBehavior
  st-325a376e66f345e2-2b5b452d66ed5855  : specializedProcess  ⊏⋆ᵣ  specializedBehavior

-- -------------------------------------------------------------------------------------------- 
{- Realized Proces: -}
realizedProces :  Linkage ActionProcessType ActionProcessType
realizedProces = make_subTypeOf "Realized Proces" "Realized Proces"

postulate -- realizedProces is subTypeOf realizedBehavior
  st-325a3a1466f35b22-2b5b45a466ed5920  : realizedProces  ⊏⋆ᵣ  realizedBehavior

-- -------------------------------------------------------------------------------------------- 
{- Active Participant Type: 
An Active Participant Type is a Behavior Participant Type indicating the role of an Agent Type actively engaged as an actor within a Action Process Type.
-}
-- Aggregate Member : Active Participant Type
ActiveParticipantType : IndividualMetaClass
ActiveParticipantType = ClassOfIndividual



--  ActiveParticipantType is subTypeOf BehaviorParticipantType
st-004b041f5ebd1119-e0e86fad65789c43 : ActiveParticipantType ⊏ₑ BehaviorParticipantType
st-004b041f5ebd1119-e0e86fad65789c43 = polySubTypeOf-identity

-- Membership relation
membershipOfActiveParticipantType :  Linkage ActionProcessType ActiveParticipantType
membershipOfActiveParticipantType = make_upwardNestingRelation "activeParticipantType membership" "nested activeParticipantType"

-- Aggregation relation
aggregationOfOperatingAssetTypeActiveParticipantType :  Linkage ActiveParticipantType OperatingAssetType
aggregationOfOperatingAssetTypeActiveParticipantType = make_Relation "OperatingAssetType aggregation" "aggregated OperatingAssetType"

{- activeParticipantType : derived relation obtained by composing
   membershipOfActiveParticipantType and aggregationOfOperatingAssetTypeActiveParticipantType
   It directly links an Action Process Type to the final aggregated OperatingAssetType
   hiding the reifying ActiveParticipantType
-}
activeParticipantType : Linkage ActionProcessType OperatingAssetType
activeParticipantType = membershipOfActiveParticipantType  ∘  aggregationOfOperatingAssetTypeActiveParticipantType



-- -------------------------------------------------------------------------------------------- 
{- Process Store: 
An Process Store references an Information Domain Class necessary for activities of the process.
-}
-- Aggregate Member : Process Store
ProcessStore : IndividualMetaClass
ProcessStore = ClassOfIndividual



--  ProcessStore is subTypeOf ClassOfIndividual
st-e4c003255ed1f037-6aa8cbcb65b32971 : ProcessStore ⊏ₑ ClassOfIndividual
st-e4c003255ed1f037-6aa8cbcb65b32971 = polySubTypeOf-identity

--  ProcessStore is aspectSubTypeOf UnboundedMember
st-e4c003255ed1f037-8cfaf71a6852b042 : ProcessStore ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-e4c003255ed1f037-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfProcessStore :  Linkage ActionProcessType ProcessStore
membershipOfProcessStore = make_upwardNestingRelation "processStore membership" "nested processStore"

-- Aggregation relation
aggregationOfInformationDomainClassProcessStore :  Linkage ProcessStore InformationDomainClass
aggregationOfInformationDomainClassProcessStore = make_Relation "InformationDomainClass aggregation" "aggregated InformationDomainClass"

{- processStore : derived relation obtained by composing
   membershipOfProcessStore and aggregationOfInformationDomainClassProcessStore
   It directly links an Action Process Type to the final aggregated InformationDomainClass
   hiding the reifying ProcessStore
-}
processStore : Linkage ActionProcessType InformationDomainClass
processStore = membershipOfProcessStore  ∘  aggregationOfInformationDomainClassProcessStore



-- -------------------------------------------------------------------------------------------- 
{- Process Step Type: 
A Process Step Type is a Process Activity  invoking another Action Process Type
-}
-- Aggregate Member : Process Step Type
ProcessStepType : IndividualMetaClass
ProcessStepType = ClassOfIndividual



--  ProcessStepType is subTypeOf BehaviorPartType
st-8e1390925ebe3db7-b776b92668b04c85 : ProcessStepType ⊏ₑ BehaviorPartType
st-8e1390925ebe3db7-b776b92668b04c85 = polySubTypeOf-identity

-- Membership relation
membershipOfProcessStepType :  Linkage ActionProcessType ProcessStepType
membershipOfProcessStepType = make_upwardNestingRelation "processStepType membership" "nested processStepType"

-- Aggregation relation
aggregationOfActionProcessTypeProcessStepType :  Linkage ProcessStepType ActionProcessType
aggregationOfActionProcessTypeProcessStepType = make_Relation "ActionProcessType aggregation" "aggregated ActionProcessType"

{- processStepType : derived relation obtained by composing
   membershipOfProcessStepType and aggregationOfActionProcessTypeProcessStepType
   It directly links an Action Process Type to the final aggregated ActionProcessType
   hiding the reifying ProcessStepType
-}
processStepType : Linkage ActionProcessType ActionProcessType
processStepType = membershipOfProcessStepType  ∘  aggregationOfActionProcessTypeProcessStepType


