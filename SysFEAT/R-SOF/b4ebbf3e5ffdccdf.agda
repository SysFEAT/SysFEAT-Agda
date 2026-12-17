{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Behavior: 
A Business Behavior is a Business Operating Asset that describes any action or reaction of a Business Agent Type to external or internal circumstances. This includes Business Resource Processes (actions), Business Resource Interaction Processs (stories) or service interactions (Business Service Interface).

Documentation : https://framework.sysfeat.com/pages/b4ebbf3e5ffdccdf.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.b4ebbf3e5ffdccdf where -- ========== BusinessBehavior

open import Agda.Primitive
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset
open import SysFEAT.R-SOF.0185cd936221bd72 public -- ResourceBehaviorType
open import SysFEAT.R-SOF.82a9892166ec3b89 public -- ProcessFamily
open import SysFEAT.R-SOF.bcebd31f5491302c public -- BusinessAgentType
open import SysFEAT.R-SOF.325c32165eb02a4a public -- DataDomainClass

BusinessBehavior : ResourceBehaviorMetaClass
BusinessBehavior = ResourceBehaviorType


--  BusinessBehavior is subTypeOf BusinessOperatingAsset
st-b4ebbf3e5ffdccdf-62466ea661b80d09 : BusinessBehavior ⊏ₑ BusinessOperatingAsset
st-b4ebbf3e5ffdccdf-62466ea661b80d09 = polySubTypeOf-identity

--  BusinessBehavior is subTypeOf ResourceBehaviorType
st-b4ebbf3e5ffdccdf-0185cd936221bd72 : BusinessBehavior ⊏ₑ ResourceBehaviorType
st-b4ebbf3e5ffdccdf-0185cd936221bd72 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Supported Process Family: -}
supportedProcessFamily :  Linkage BusinessBehavior ProcessFamily
supportedProcessFamily = make_instanceOf "Supported Process Family" "Supported Process Family"


-- -------------------------------------------------------------------------------------------- 
{- Business Behavior Part: -}
-- Aggregate Member : Business Behavior Part
BusinessBehaviorPart : IndividualMetaClass
BusinessBehaviorPart = ClassOfIndividual



--  BusinessBehaviorPart is subTypeOf BusinessOperatingAssetPart
st-b777c1de68b07336-b777c10368b071b8 : BusinessBehaviorPart ⊏ₑ BusinessOperatingAssetPart
st-b777c1de68b07336-b777c10368b071b8 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessBehaviorPart :  Linkage BusinessBehavior BusinessBehaviorPart
membershipOfBusinessBehaviorPart = make_upwardNestingRelation "businessBehaviorPart membership" "nested businessBehaviorPart"

-- Aggregation relation
aggregationOfBusinessBehaviorBusinessBehaviorPart :  Linkage BusinessBehaviorPart BusinessBehavior
aggregationOfBusinessBehaviorBusinessBehaviorPart = make_Relation "BusinessBehavior aggregation" "aggregated BusinessBehavior"

{- businessBehaviorPart : derived relation obtained by composing
   membershipOfBusinessBehaviorPart and aggregationOfBusinessBehaviorBusinessBehaviorPart
   It directly links an Business Behavior to the final aggregated BusinessBehavior
   hiding the reifying BusinessBehaviorPart
-}
businessBehaviorPart : Linkage BusinessBehavior BusinessBehavior
businessBehaviorPart = membershipOfBusinessBehaviorPart  ∘  aggregationOfBusinessBehaviorBusinessBehaviorPart



-- -------------------------------------------------------------------------------------------- 
{- Specialized Business Resource Behavior: -}
specializedBusinessResourceBehavior :  Linkage BusinessBehavior BusinessBehavior
specializedBusinessResourceBehavior = make_subTypeOf "Specialized Business Resource Behavior" "Specialized Business Resource Behavior"

postulate -- specializedBusinessResourceBehavior is subTypeOf specializedResourceBehavior
  st-325a37b666f34b83-325a376866f343d3  : specializedBusinessResourceBehavior  ⊏⋆ᵣ  specializedResourceBehavior
postulate -- specializedBusinessResourceBehavior is subTypeOf specializedResourceAsset
  st-325a37b666f34b83-325a380e66f351f6  : specializedBusinessResourceBehavior  ⊏⋆ᵣ  specializedResourceAsset

-- -------------------------------------------------------------------------------------------- 
{- Resource Behavior Participant: 
A Resource Behavior Participant refers to the participation of a Business Agent Type in a Business Behavior as an actor of the Business Behavior.
-}
-- Aggregate Member : Resource Behavior Participant
ResourceBehaviorParticipant : IndividualMetaClass
ResourceBehaviorParticipant = ClassOfIndividual



--  ResourceBehaviorParticipant is subTypeOf ResourceBehaviorParticipant
st-e0e87af46578a950-e0e874626578a341 : ResourceBehaviorParticipant ⊏ₑ ResourceBehaviorParticipant
st-e0e87af46578a950-e0e874626578a341 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceBehaviorParticipant :  Linkage BusinessBehavior ResourceBehaviorParticipant
membershipOfResourceBehaviorParticipant = make_upwardNestingRelation "resourceBehaviorParticipant membership" "nested resourceBehaviorParticipant"

-- Aggregation relation
aggregationOfBusinessAgentTypeResourceBehaviorParticipant :  Linkage ResourceBehaviorParticipant BusinessAgentType
aggregationOfBusinessAgentTypeResourceBehaviorParticipant = make_Relation "BusinessAgentType aggregation" "aggregated BusinessAgentType"

{- resourceBehaviorParticipant : derived relation obtained by composing
   membershipOfResourceBehaviorParticipant and aggregationOfBusinessAgentTypeResourceBehaviorParticipant
   It directly links an Business Behavior to the final aggregated BusinessAgentType
   hiding the reifying ResourceBehaviorParticipant
-}
resourceBehaviorParticipant : Linkage BusinessBehavior BusinessAgentType
resourceBehaviorParticipant = membershipOfResourceBehaviorParticipant  ∘  aggregationOfBusinessAgentTypeResourceBehaviorParticipant



-- -------------------------------------------------------------------------------------------- 
{- Business Data Store: -}
-- Aggregate Member : Business Data Store
BusinessDataStore : IndividualMetaClass
BusinessDataStore = ClassOfIndividual



--  BusinessDataStore is subTypeOf OperatingProcessStore
st-b4ebd0e45ffdef12-d69196306228f16e : BusinessDataStore ⊏ₑ OperatingProcessStore
st-b4ebd0e45ffdef12-d69196306228f16e = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessDataStore :  Linkage BusinessBehavior BusinessDataStore
membershipOfBusinessDataStore = make_upwardNestingRelation "businessDataStore membership" "nested businessDataStore"

-- Aggregation relation
aggregationOfDataDomainClassBusinessDataStore :  Linkage BusinessDataStore DataDomainClass
aggregationOfDataDomainClassBusinessDataStore = make_Relation "DataDomainClass aggregation" "aggregated DataDomainClass"

{- businessDataStore : derived relation obtained by composing
   membershipOfBusinessDataStore and aggregationOfDataDomainClassBusinessDataStore
   It directly links an Business Behavior to the final aggregated DataDomainClass
   hiding the reifying BusinessDataStore
-}
businessDataStore : Linkage BusinessBehavior DataDomainClass
businessDataStore = membershipOfBusinessDataStore  ∘  aggregationOfDataDomainClassBusinessDataStore


