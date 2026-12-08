{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Value Stream: 
Value Streams are used to frame the Conceptual Operating Model of the enterprise: they describe how the enterprise shall operate, at the conceptual level, and helps chunking responsibilities between Conceptual Agents (Operating Domain or Business Function) .In the EA context, a Value Stream is a conceptual Action Process Type that represents an overarching perspective of the organizations processes aiming at producing Conceptual Outcome Events. The focus is on shaping and understanding the functional relationships and roles within the enterprise : its functional division of labor. This is not to be confused with Value Stream Mapping (VSM) which is focused on Lean optimization and is addressed with the concept of  Business Process (see the Organization &amp; Processes domain).A Value Stream is performed by Conceptual Agents who produce Conceptual Outcome Events. It is depicted as a sequence of Value Stream Stages, controlled by events and conditions.Value Stream Activitys are carried out by the involvment of Conceptual Agents as participants in the Value Stream.During its course of action, a Value Stream consumes, produces or stores Business Objects.1) It may read or write Domain Assets in its Value Stream Store.2) It may receive Domain Assets at its boundary:  reacted to Business Outcome Events.3) It may produce Domain Assets at its boundary:  produced Business Outcome Events.The course of actions of a Value Stream is constrained by the application of rules (Conceptual Rule Enforcement) that define what is allowed and not allowed to do.There are traditionnaly two kinds of Value Streams:1) Development development Value Streams define all of the actions, both value-creating and nonvalue-creating, required to bring a Product from concept to launch.2)  Operational Value Streams define define all of the actions, both value-creating and nonvalue-creating, required from order to delivery. These include actions to process information from the Customer and actions to transform the product on its way to the Customer.

Documentation : https://framework.sysfeat.com/pages/57dfc5f555093444.htm

External references:
  OMG - BACM - ValueStream: https://www.omg.org/spec/BACM/1.0/PDF#page=65
  OpenGroup - ArchiMate - Value-Stream: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Strategy-Layer.html#sec-Value-Stream
  OpenGroup - TOGAF - Definition - Value Stream: https://pubs.opengroup.org/togaf-standard/introduction/chap04.html#tag_04_84
  OMG - BPMN - Process: https://www.omg.org/spec/BPMN/2.0.2/PDF#page=173
  OMG - UAF - OperationalActivity: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#OperationalActivity
  OMG - UAF - Operational Activity: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#OperationalActivity
  SAFe© - Value Stream: https://www.scaledagileframework.com/value-streams/
  Wikipedia - Value Stream: https://en.wikipedia.org/wiki/Value_stream
  Lean.org - Value Stream: https://www.lean.org/lexicon-terms/value-stream/
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.57dfc5f555093444 where -- ========== ValueStream

open import Agda.Primitive
open import SysFEAT.C-SOF.f97e3119632b25f8 public -- ConceptualBehavior
open import SysFEAT.SOF.d682ef5e56144e77 public -- ActionProcessType
open import SysFEAT.C-SOF.21916383678642d1 public -- ConceptualOutcomeEvent
open import SysFEAT.C-SOF.dd268f2868a08150 public -- BusinessCapability
open import SysFEAT.C-SOF.9810b060551137d0 public -- OperatingDomain
open import SysFEAT.C-SOF.7c4094d2552717db public -- BusinessFunction
open import SysFEAT.C-SOF.203b8ff05a5f43fe public -- ConceptDomain

ValueStream : BehaviorMetaClass
ValueStream = BehaviorType


--  ValueStream is subTypeOf ConceptualBehavior
st-57dfc5f555093444-f97e3119632b25f8 : ValueStream ⊏ₑ ConceptualBehavior
st-57dfc5f555093444-f97e3119632b25f8 = polySubTypeOf-identity

--  ValueStream is subTypeOf ActionProcessType
st-57dfc5f555093444-d682ef5e56144e77 : ValueStream ⊏ₑ ActionProcessType
st-57dfc5f555093444-d682ef5e56144e77 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Specialized Value Stream: -}
specializedValueStream :  Linkage ValueStream ValueStream
specializedValueStream = make_subTypeOf "Specialized Value Stream" "Specialized Value Stream"

postulate -- specializedValueStream is subTypeOf specializedConceptualAsset
  st-325a376d66f34577-325a376066f34181  : specializedValueStream  ⊏⋆ᵣ  specializedConceptualAsset
postulate -- specializedValueStream is subTypeOf specializedProcess
  st-325a376d66f34577-325a376e66f345e2  : specializedValueStream  ⊏⋆ᵣ  specializedProcess

-- -------------------------------------------------------------------------------------------- 
{- Value Stream Flow: 
Flow of resource or information between stages of a Value Stream.
-}
-- Aggregate Member : Value Stream Flow
ValueStreamFlow : ClassOfClassOfIndividual
ValueStreamFlow = ClassOfIndividual



--  ValueStreamFlow is subTypeOf ValueStreamSequence
st-2188e56d5ec84356-fd70bbb75fd93566 : ValueStreamFlow ⊏ₑ ValueStreamSequence
st-2188e56d5ec84356-fd70bbb75fd93566 = polySubTypeOf-identity

--  ValueStreamFlow is subTypeOf ObjectFlow
st-2188e56d5ec84356-e4c0fff75ed0ec45 : ValueStreamFlow ⊏ₑ ObjectFlow
st-2188e56d5ec84356-e4c0fff75ed0ec45 = polySubTypeOf-identity

-- Membership relation
membershipOfValueStreamFlow :  Linkage ValueStream ValueStreamFlow
membershipOfValueStreamFlow = make_upwardNestingRelation "valueStreamFlow membership" "nested valueStreamFlow"

-- Aggregation relation
aggregationOfConceptualOutcomeEventValueStreamFlow :  Linkage ValueStreamFlow ConceptualOutcomeEvent
aggregationOfConceptualOutcomeEventValueStreamFlow = make_Relation "ConceptualOutcomeEvent aggregation" "aggregated ConceptualOutcomeEvent"

{- valueStreamFlow : derived relation obtained by composing
   membershipOfValueStreamFlow and aggregationOfConceptualOutcomeEventValueStreamFlow
   It directly links an Value Stream to the final aggregated ConceptualOutcomeEvent
   hiding the reifying ValueStreamFlow
-}
valueStreamFlow : Linkage ValueStream ConceptualOutcomeEvent
valueStreamFlow = membershipOfValueStreamFlow  ∘  aggregationOfConceptualOutcomeEventValueStreamFlow



-- -------------------------------------------------------------------------------------------- 
{- Required Capability: -}
-- Aggregate Member : Required Capability
RequiredCapability : PropertyType
RequiredCapability = Property



--  RequiredCapability is subTypeOf AggregateQualification
st-dd2698e068a092ff-b83e30bc696f51e5 : RequiredCapability ⊏ₑ AggregateQualification
st-dd2698e068a092ff-b83e30bc696f51e5 = polySubTypeOf-identity

-- Membership relation
membershipOfRequiredCapability :  Linkage ValueStream RequiredCapability
membershipOfRequiredCapability = make_upwardNestingRelation "requiredCapability membership" "nested requiredCapability"

-- Aggregation relation
aggregationOfBusinessCapabilityRequiredCapability :  Linkage RequiredCapability BusinessCapability
aggregationOfBusinessCapabilityRequiredCapability = make_Relation "BusinessCapability aggregation" "aggregated BusinessCapability"

{- requiredCapability : derived relation obtained by composing
   membershipOfRequiredCapability and aggregationOfBusinessCapabilityRequiredCapability
   It directly links an Value Stream to the final aggregated BusinessCapability
   hiding the reifying RequiredCapability
-}
requiredCapability : Linkage ValueStream BusinessCapability
requiredCapability = membershipOfRequiredCapability  ∘  aggregationOfBusinessCapabilityRequiredCapability



-- -------------------------------------------------------------------------------------------- 
{- Activity Domain Participant: 
Participation of a Operating Domain in a Value Stream.
-}
-- Aggregate Member : Activity Domain Participant
ActivityDomainParticipant : ClassOfClassOfIndividual
ActivityDomainParticipant = ClassOfIndividual



--  ActivityDomainParticipant is subTypeOf ValueStreamParticipant
st-3b4b3fd85ebc29bb-3b4b3d365ebc2856 : ActivityDomainParticipant ⊏ₑ ValueStreamParticipant
st-3b4b3fd85ebc29bb-3b4b3d365ebc2856 = polySubTypeOf-identity

-- Membership relation
membershipOfActivityDomainParticipant :  Linkage ValueStream ActivityDomainParticipant
membershipOfActivityDomainParticipant = make_upwardNestingRelation "activityDomainParticipant membership" "nested activityDomainParticipant"

-- Aggregation relation
3B4B3FD85EBC29BF :  Linkage ActivityDomainParticipant OperatingDomain
3B4B3FD85EBC29BF = make_Relation "OperatingDomain aggregation" "aggregated OperatingDomain"

{- activityDomainParticipant : derived relation obtained by composing
   membershipOfActivityDomainParticipant and 3B4B3FD85EBC29BF
   It directly links an Value Stream to the final aggregated OperatingDomain
   hiding the reifying ActivityDomainParticipant
-}
activityDomainParticipant : Linkage ValueStream OperatingDomain
activityDomainParticipant = membershipOfActivityDomainParticipant  ∘  3B4B3FD85EBC29BF



-- -------------------------------------------------------------------------------------------- 
{- Value Stream Stage: 
Involvment of a Value Stream as a step of a parent Value Stream.
-}
-- Aggregate Member : Value Stream Stage
ValueStreamStage : ClassOfClassOfIndividual
ValueStreamStage = ClassOfIndividual



--  ValueStreamStage is subTypeOf OperatingAssetPart
st-3b4b43635ebc30a5-b776b8c668b04b35 : ValueStreamStage ⊏ₑ OperatingAssetPart
st-3b4b43635ebc30a5-b776b8c668b04b35 = polySubTypeOf-identity

--  ValueStreamStage is subTypeOf ProcessStep
st-3b4b43635ebc30a5-8e1390925ebe3db7 : ValueStreamStage ⊏ₑ ProcessStep
st-3b4b43635ebc30a5-8e1390925ebe3db7 = polySubTypeOf-identity

-- Membership relation
membershipOfValueStreamStage :  Linkage ValueStream ValueStreamStage
membershipOfValueStreamStage = make_upwardNestingRelation "valueStreamStage membership" "nested valueStreamStage"

-- Aggregation relation
aggregationOfValueStreamValueStreamStage :  Linkage ValueStreamStage ValueStream
aggregationOfValueStreamValueStreamStage = make_Relation "ValueStream aggregation" "aggregated ValueStream"

{- valueStreamStage : derived relation obtained by composing
   membershipOfValueStreamStage and aggregationOfValueStreamValueStreamStage
   It directly links an Value Stream to the final aggregated ValueStream
   hiding the reifying ValueStreamStage
-}
valueStreamStage : Linkage ValueStream ValueStream
valueStreamStage = membershipOfValueStreamStage  ∘  aggregationOfValueStreamValueStreamStage



-- -------------------------------------------------------------------------------------------- 
{- Business Function Participant: 
Participation of a Business Function in a Value Stream.
-}
-- Aggregate Member : Business Function Participant
BusinessFunctionParticipant : ClassOfClassOfIndividual
BusinessFunctionParticipant = ClassOfIndividual



--  BusinessFunctionParticipant is subTypeOf ValueStreamParticipant
st-3b4b43c85ebc319d-3b4b3d365ebc2856 : BusinessFunctionParticipant ⊏ₑ ValueStreamParticipant
st-3b4b43c85ebc319d-3b4b3d365ebc2856 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessFunctionParticipant :  Linkage ValueStream BusinessFunctionParticipant
membershipOfBusinessFunctionParticipant = make_upwardNestingRelation "businessFunctionParticipant membership" "nested businessFunctionParticipant"

-- Aggregation relation
aggregationOfBusinessFunctionBusinessFunctionParticipant :  Linkage BusinessFunctionParticipant BusinessFunction
aggregationOfBusinessFunctionBusinessFunctionParticipant = make_Relation "BusinessFunction aggregation" "aggregated BusinessFunction"

{- businessFunctionParticipant : derived relation obtained by composing
   membershipOfBusinessFunctionParticipant and aggregationOfBusinessFunctionBusinessFunctionParticipant
   It directly links an Value Stream to the final aggregated BusinessFunction
   hiding the reifying BusinessFunctionParticipant
-}
businessFunctionParticipant : Linkage ValueStream BusinessFunction
businessFunctionParticipant = membershipOfBusinessFunctionParticipant  ∘  aggregationOfBusinessFunctionBusinessFunctionParticipant



-- -------------------------------------------------------------------------------------------- 
{- Value Stream Store: 
Store of Business Objects that the Value Stream requires for the executing of its activities.
-}
-- Aggregate Member : Value Stream Store
ValueStreamStore : ClassOfClassOfIndividual
ValueStreamStore = ClassOfIndividual



--  ValueStreamStore is subTypeOf ProcessStore
st-48d14ae75ebc11bc-e4c003255ed1f037 : ValueStreamStore ⊏ₑ ProcessStore
st-48d14ae75ebc11bc-e4c003255ed1f037 = polySubTypeOf-identity

-- Membership relation
membershipOfValueStreamStore :  Linkage ValueStream ValueStreamStore
membershipOfValueStreamStore = make_upwardNestingRelation "valueStreamStore membership" "nested valueStreamStore"

-- Aggregation relation
aggregationOfConceptDomainValueStreamStore :  Linkage ValueStreamStore ConceptDomain
aggregationOfConceptDomainValueStreamStore = make_Relation "ConceptDomain aggregation" "aggregated ConceptDomain"

{- valueStreamStore : derived relation obtained by composing
   membershipOfValueStreamStore and aggregationOfConceptDomainValueStreamStore
   It directly links an Value Stream to the final aggregated ConceptDomain
   hiding the reifying ValueStreamStore
-}
valueStreamStore : Linkage ValueStream ConceptDomain
valueStreamStore = membershipOfValueStreamStore  ∘  aggregationOfConceptDomainValueStreamStore


