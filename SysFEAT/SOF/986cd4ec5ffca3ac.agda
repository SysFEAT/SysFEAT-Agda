{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Behavior Type: 
A Behavior Type is an Operating Asset Type that describes any action or reaction of an Agent Type to external or internal Behavioral Events. Behavior Types include Action Process Typees (action), Interaction Process Types (stories) or interactions (Service Interface).The course of actions of a Behavior Type is constrained (Rule Enforcement) by the application of Behavioral Rules that define what is allowed and not allowed to do.

Documentation : https://framework.sysfeat.com/pages/986cd4ec5ffca3ac.htm

External references:
  OpenGroup - ArchiMate - Behavior-Elements: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Behavior-Elements
  OMG - UML - Behavior: https://www.omg.org/spec/UML/2.5.1/PDF#page=328
  OMG - KerML - Behavior: https://www.omg.org/spec/KerML/1.0/PDF#page=73
  WordNet - Behavior and Activity: https://en-word.net/ili/i41782
  ISO 15926 - ClassOfActivity: https://15926.blog/topics/data-model/index.htm#ClassOfActivity
  Russell Ackoff - System of Concepts - Behavior: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#SystemBehavior
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.986cd4ec5ffca3ac where -- ========== BehaviorType

open import Agda.Primitive
open import SysFEAT.SOF.a371a43b5b865817 public -- OperatingAssetType
open import SysFEAT.SOF.24ae31d75ed1c747 public -- BehavioralEvent
open import SysFEAT.SOF.a881197c6ad97047 public -- BehaviorMetaClass

BehaviorType : BehaviorMetaClass
BehaviorType = OperatingAssetType


--  BehaviorType is subTypeOf OperatingAssetType
st-986cd4ec5ffca3ac-a371a43b5b865817 : BehaviorType ⊏ₑ OperatingAssetType
st-986cd4ec5ffca3ac-a371a43b5b865817 = polySubTypeOf-identity

postulate -- BehaviorType is PowerInstanceOf Behavior MetaClass
  pi-a88119b66ad972ff : BehaviorType ∷ₚₑ BehaviorMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Behavior Ordering: 
Ordering of Behavior Part Types.
-}
-- Aggregate Member : Behavior Ordering
BehaviorOrdering : IndividualMetaClass
BehaviorOrdering = ClassOfIndividual



--  BehaviorOrdering is subTypeOf OperatingAssetConnector
st-1144aedf6b1f49ca-11441a416b1f40cc : BehaviorOrdering ⊏ₑ OperatingAssetConnector
st-1144aedf6b1f49ca-11441a416b1f40cc = polySubTypeOf-identity

--  BehaviorOrdering is subTypeOf TemporalOrderingType
st-1144aedf6b1f49ca-2557481f6758a91a : BehaviorOrdering ⊏ₑ TemporalOrderingType
st-1144aedf6b1f49ca-2557481f6758a91a = polySubTypeOf-identity

-- Membership relation
membershipOfBehaviorOrdering :  Linkage BehaviorType BehaviorOrdering
membershipOfBehaviorOrdering = make_upwardNestingRelation "behaviorOrdering membership" "nested behaviorOrdering"

-- Aggregation relation
aggregationOfBehavioralEventBehaviorOrdering :  Linkage BehaviorOrdering BehavioralEvent
aggregationOfBehavioralEventBehaviorOrdering = make_Relation "BehavioralEvent aggregation" "aggregated BehavioralEvent"

{- behaviorOrdering : derived relation obtained by composing
   membershipOfBehaviorOrdering and aggregationOfBehavioralEventBehaviorOrdering
   It directly links an Behavior Type to the final aggregated BehavioralEvent
   hiding the reifying BehaviorOrdering
-}
behaviorOrdering : Linkage BehaviorType BehavioralEvent
behaviorOrdering = membershipOfBehaviorOrdering  ∘  aggregationOfBehavioralEventBehaviorOrdering



-- -------------------------------------------------------------------------------------------- 
{- Behavior Part Type: 
A composed Behavior Type that is a part of a parent Behavior Type.
-}
-- Aggregate Member : Behavior Part Type
BehaviorPartType : IndividualMetaClass
BehaviorPartType = ClassOfIndividual



--  BehaviorPartType is subTypeOf OperatingAssetPartType
st-b776b92668b04c85-b776b8c668b04b35 : BehaviorPartType ⊏ₑ OperatingAssetPartType
st-b776b92668b04c85-b776b8c668b04b35 = polySubTypeOf-identity

-- Membership relation
membershipOfBehaviorPartType :  Linkage BehaviorType BehaviorPartType
membershipOfBehaviorPartType = make_upwardNestingRelation "behaviorPartType membership" "nested behaviorPartType"

-- Aggregation relation
aggregationOfBehaviorTypeBehaviorPartType :  Linkage BehaviorPartType BehaviorType
aggregationOfBehaviorTypeBehaviorPartType = make_Relation "BehaviorType aggregation" "aggregated BehaviorType"

{- behaviorPartType : derived relation obtained by composing
   membershipOfBehaviorPartType and aggregationOfBehaviorTypeBehaviorPartType
   It directly links an Behavior Type to the final aggregated BehaviorType
   hiding the reifying BehaviorPartType
-}
behaviorPartType : Linkage BehaviorType BehaviorType
behaviorPartType = membershipOfBehaviorPartType  ∘  aggregationOfBehaviorTypeBehaviorPartType



-- -------------------------------------------------------------------------------------------- 
{- Behavior Participant Type: 
A Behavior Participant Type is the temporal extent type of an Agent Types involvement in a Behavior Type.
-}
-- Aggregate Member : Behavior Participant Type
BehaviorParticipantType : IndividualMetaClass
BehaviorParticipantType = ClassOfIndividual



--  BehaviorParticipantType is subTypeOf UnboundedMemberClassOfIndividual
st-e0e86fad65789c43-f6e6dfef6b2e77c7 : BehaviorParticipantType ⊏ₑ UnboundedMemberClassOfIndividual
st-e0e86fad65789c43-f6e6dfef6b2e77c7 = polySubTypeOf-identity

-- Membership relation
membershipOfBehaviorParticipantType :  Linkage BehaviorType BehaviorParticipantType
membershipOfBehaviorParticipantType = make_upwardNestingRelation "behaviorParticipantType membership" "nested behaviorParticipantType"

-- Aggregation relation
aggregationOfOperatingAssetTypeBehaviorParticipantType :  Linkage BehaviorParticipantType OperatingAssetType
aggregationOfOperatingAssetTypeBehaviorParticipantType = make_Relation "OperatingAssetType aggregation" "aggregated OperatingAssetType"

{- behaviorParticipantType : derived relation obtained by composing
   membershipOfBehaviorParticipantType and aggregationOfOperatingAssetTypeBehaviorParticipantType
   It directly links an Behavior Type to the final aggregated OperatingAssetType
   hiding the reifying BehaviorParticipantType
-}
behaviorParticipantType : Linkage BehaviorType OperatingAssetType
behaviorParticipantType = membershipOfBehaviorParticipantType  ∘  aggregationOfOperatingAssetTypeBehaviorParticipantType



-- -------------------------------------------------------------------------------------------- 
{- Realized Behavior: -}
realizedBehavior :  Linkage BehaviorType BehaviorType
realizedBehavior = make_subTypeOf "Realized Behavior" "Realized Behavior"

postulate -- realizedBehavior is subTypeOf realizedOperatingAsset
  st-2b5b45a466ed5920-7dc193da6849536c  : realizedBehavior  ⊏⋆ᵣ  realizedOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Specialized Behavior: -}
specializedBehavior :  Linkage BehaviorType BehaviorType
specializedBehavior = make_subTypeOf "Specialized Behavior" "Specialized Behavior"

postulate -- specializedBehavior is subTypeOf specializedOperatingAsset
  st-2b5b452d66ed5855-6a70772167873276  : specializedBehavior  ⊏⋆ᵣ  specializedOperatingAsset
