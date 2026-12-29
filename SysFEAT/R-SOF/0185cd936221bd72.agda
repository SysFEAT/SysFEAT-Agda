{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Behavior Type: 
An Resource Behavior Type is an Resource Operating Asset Type that describes any action or reaction of a Resource Agent Type to external or internal circumstances. This includes Resource Action Process Typees (actions), Resource Interaction Processs (stories) or service interactions (Business Service Interface).

Documentation : https://framework.sysfeat.com/pages/0185cd936221bd72.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.0185cd936221bd72 where -- ========== ResourceBehaviorType

open import Agda.Primitive
open import SysFEAT.R-SOF.f8e61da0621db6fa public -- ResourceOperatingAssetType
open import SysFEAT.SOF.986cd4ec5ffca3ac public -- BehaviorType
open import SysFEAT.R-SOF.79910b2f6b2473d5 public -- ResourceBehaviorMetaClass
open import SysFEAT.R-SOF.6a70c0c8678769d3 public -- ResourceEvent
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType

ResourceBehaviorType : ResourceBehaviorMetaClass
ResourceBehaviorType = ResourceOperatingAssetType


--  ResourceBehaviorType is subTypeOf ResourceOperatingAssetType
st-0185cd936221bd72-f8e61da0621db6fa : ResourceBehaviorType ⊏ₑ ResourceOperatingAssetType
st-0185cd936221bd72-f8e61da0621db6fa = polySubTypeOf-identity

--  ResourceBehaviorType is subTypeOf BehaviorType
st-0185cd936221bd72-986cd4ec5ffca3ac : ResourceBehaviorType ⊏ₑ BehaviorType
st-0185cd936221bd72-986cd4ec5ffca3ac = polySubTypeOf-identity

postulate -- ResourceBehaviorType is PowerInstanceOf Resource Behavior MetaClass
  pi-79910b5c6b2474b3 : ResourceBehaviorType ∷ₚₑ ResourceBehaviorMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Specialized Resource Behavior: -}
specializedResourceBehavior :  Linkage ResourceBehaviorType ResourceBehaviorType
specializedResourceBehavior = make_subTypeOf "Specialized Resource Behavior" "Specialized Resource Behavior"

postulate -- specializedResourceBehavior is subTypeOf specializedBehavior
  st-325a376866f343d3-2b5b452d66ed5855  : specializedResourceBehavior  ⊏⋆ᵣ  specializedBehavior
postulate -- specializedResourceBehavior is subTypeOf specializedResourceOperatingAsset
  st-325a376866f343d3-82a9879766ec3a29  : specializedResourceBehavior  ⊏⋆ᵣ  specializedResourceOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Resource Behavior Ordering: -}
-- Aggregate Member : Resource Behavior Ordering
ResourceBehaviorOrdering : IndividualMetaClass
ResourceBehaviorOrdering = ClassOfIndividual



--  ResourceBehaviorOrdering is subTypeOf ResourceOperatingConnector
st-1e2531866b323f1f-1e25543f6b3032db : ResourceBehaviorOrdering ⊏ₑ ResourceOperatingConnector
st-1e2531866b323f1f-1e25543f6b3032db = polySubTypeOf-identity

-- Membership relation
membershipOfResourceBehaviorOrdering :  Linkage ResourceBehaviorType ResourceBehaviorOrdering
membershipOfResourceBehaviorOrdering = make_upwardNestingRelation "resourceBehaviorOrdering membership" "nested resourceBehaviorOrdering"

-- Aggregation relation
aggregationOfResourceEventResourceBehaviorOrdering :  Linkage ResourceBehaviorOrdering ResourceEvent
aggregationOfResourceEventResourceBehaviorOrdering = make_Relation "ResourceEvent aggregation" "aggregated ResourceEvent"

{- resourceBehaviorOrdering : derived relation obtained by composing
   membershipOfResourceBehaviorOrdering and aggregationOfResourceEventResourceBehaviorOrdering
   It directly links an Resource Behavior Type to the final aggregated ResourceEvent
   hiding the reifying ResourceBehaviorOrdering
-}
resourceBehaviorOrdering : Linkage ResourceBehaviorType ResourceEvent
resourceBehaviorOrdering = membershipOfResourceBehaviorOrdering  ∘  aggregationOfResourceEventResourceBehaviorOrdering



-- -------------------------------------------------------------------------------------------- 
{- Resource Behavior Participant: 
A Resource Behavior Participant is the participation of a Resource Agent Type in a Resource Behavior Type.
-}
-- Aggregate Member : Resource Behavior Participant
ResourceBehaviorParticipant : IndividualMetaClass
ResourceBehaviorParticipant = ClassOfIndividual



--  ResourceBehaviorParticipant is subTypeOf BehaviorParticipantType
st-e0e874626578a341-e0e86fad65789c43 : ResourceBehaviorParticipant ⊏ₑ BehaviorParticipantType
st-e0e874626578a341-e0e86fad65789c43 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceBehaviorParticipant :  Linkage ResourceBehaviorType ResourceBehaviorParticipant
membershipOfResourceBehaviorParticipant = make_upwardNestingRelation "resourceBehaviorParticipant membership" "nested resourceBehaviorParticipant"

-- Aggregation relation
aggregationOfResourceAgentTypeResourceBehaviorParticipant :  Linkage ResourceBehaviorParticipant ResourceAgentType
aggregationOfResourceAgentTypeResourceBehaviorParticipant = make_Relation "ResourceAgentType aggregation" "aggregated ResourceAgentType"

{- resourceBehaviorParticipant : derived relation obtained by composing
   membershipOfResourceBehaviorParticipant and aggregationOfResourceAgentTypeResourceBehaviorParticipant
   It directly links an Resource Behavior Type to the final aggregated ResourceAgentType
   hiding the reifying ResourceBehaviorParticipant
-}
resourceBehaviorParticipant : Linkage ResourceBehaviorType ResourceAgentType
resourceBehaviorParticipant = membershipOfResourceBehaviorParticipant  ∘  aggregationOfResourceAgentTypeResourceBehaviorParticipant



-- -------------------------------------------------------------------------------------------- 
{- Resource Behavior Part: -}
-- Aggregate Member : Resource Behavior Part
ResourceBehaviorPart : IndividualMetaClass
ResourceBehaviorPart = ClassOfIndividual



--  ResourceBehaviorPart is subTypeOf BehaviorPartType
st-1e2534286b3243ad-b776b92668b04c85 : ResourceBehaviorPart ⊏ₑ BehaviorPartType
st-1e2534286b3243ad-b776b92668b04c85 = polySubTypeOf-identity

--  ResourceBehaviorPart is subTypeOf ResourceOperatingAssetPart
st-1e2534286b3243ad-b776bf0868b0fbb3 : ResourceBehaviorPart ⊏ₑ ResourceOperatingAssetPart
st-1e2534286b3243ad-b776bf0868b0fbb3 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceBehaviorPart :  Linkage ResourceBehaviorType ResourceBehaviorPart
membershipOfResourceBehaviorPart = make_upwardNestingRelation "resourceBehaviorPart membership" "nested resourceBehaviorPart"

-- Aggregation relation
aggregationOfResourceBehaviorTypeResourceBehaviorPart :  Linkage ResourceBehaviorPart ResourceBehaviorType
aggregationOfResourceBehaviorTypeResourceBehaviorPart = make_Relation "ResourceBehaviorType aggregation" "aggregated ResourceBehaviorType"

{- resourceBehaviorPart : derived relation obtained by composing
   membershipOfResourceBehaviorPart and aggregationOfResourceBehaviorTypeResourceBehaviorPart
   It directly links an Resource Behavior Type to the final aggregated ResourceBehaviorType
   hiding the reifying ResourceBehaviorPart
-}
resourceBehaviorPart : Linkage ResourceBehaviorType ResourceBehaviorType
resourceBehaviorPart = membershipOfResourceBehaviorPart  ∘  aggregationOfResourceBehaviorTypeResourceBehaviorPart


