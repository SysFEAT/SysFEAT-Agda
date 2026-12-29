{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Agent Type: 
A Resource Agent Type is an entity type which instance belongs to the physical space, and comprises Human Agent Types, Hardware System Types, Software System Types and Natural Resource Types. Resource Agent Type is the supertype of all types of Agent Types that produce and react to Resource Outcome Events.This includes:1) Business Agent Types which represent  physical resources that produce and react to Business Outcome Events of the enterprise.2) Technology Systems which represents enabling systems that produce and react to  Technology Outcome Events.

Documentation : https://framework.sysfeat.com/pages/e2ef091962147ad7.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.e2ef091962147ad7 where -- ========== ResourceAgentType

open import Agda.Primitive
open import SysFEAT.R-SOF.f8e61da0621db6fa public -- ResourceOperatingAssetType
open import SysFEAT.SOF.79368381561716a6 public -- AgentType
open import SysFEAT.R-SOF.7d337d67628134c5 public -- ResourceInteractionProcess
open import SysFEAT.R-SOF.325c32165eb02a4a public -- DataDomainClass
open import SysFEAT.R-SOF.6a70c21067876cd8 public -- ResourceServiceInterface
open import SysFEAT.R-SOF.e2ef095b62147bf9 public -- ResourceActionProcessType
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- ResourceAgentMetaClass

ResourceAgentType : ResourceAgentMetaClass
ResourceAgentType = ResourceOperatingAssetType


--  ResourceAgentType is subTypeOf ResourceOperatingAssetType
st-e2ef091962147ad7-f8e61da0621db6fa : ResourceAgentType ⊏ₑ ResourceOperatingAssetType
st-e2ef091962147ad7-f8e61da0621db6fa = polySubTypeOf-identity

--  ResourceAgentType is subTypeOf AgentType
st-e2ef091962147ad7-79368381561716a6 : ResourceAgentType ⊏ₑ AgentType
st-e2ef091962147ad7-79368381561716a6 = polySubTypeOf-identity

postulate -- ResourceAgentType is PowerInstanceOf Resource Agent MetaClass
  pi-7991a26a6b234b99 : ResourceAgentType ∷ₚₑ ResourceAgentMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Performed Resource Scenario: 
A Performed Resource Scenario is a Resource Interaction Process operated by a Resource Agent Type.
-}
-- Aggregate Member : Performed Resource Scenario
PerformedResourceScenario : IndividualMetaClass
PerformedResourceScenario = ClassOfIndividual



--  PerformedResourceScenario is subTypeOf PerformedInteraction
st-7d330fcd62824acd-07e737925eccd8f1 : PerformedResourceScenario ⊏ₑ PerformedInteraction
st-7d330fcd62824acd-07e737925eccd8f1 = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedResourceScenario :  Linkage ResourceAgentType PerformedResourceScenario
membershipOfPerformedResourceScenario = make_upwardNestingRelation "performedResourceScenario membership" "nested performedResourceScenario"

-- Aggregation relation
aggregationOfResourceInteractionProcessPerformedResourceScenario :  Linkage PerformedResourceScenario ResourceInteractionProcess
aggregationOfResourceInteractionProcessPerformedResourceScenario = make_Relation "ResourceInteractionProcess aggregation" "aggregated ResourceInteractionProcess"

{- performedResourceScenario : derived relation obtained by composing
   membershipOfPerformedResourceScenario and aggregationOfResourceInteractionProcessPerformedResourceScenario
   It directly links an Resource Agent Type to the final aggregated ResourceInteractionProcess
   hiding the reifying PerformedResourceScenario
-}
performedResourceScenario : Linkage ResourceAgentType ResourceInteractionProcess
performedResourceScenario = membershipOfPerformedResourceScenario  ∘  aggregationOfResourceInteractionProcessPerformedResourceScenario



-- -------------------------------------------------------------------------------------------- 
{- Resource Agent Part: -}
-- Aggregate Member : Resource Agent Part
ResourceAgentPart : IndividualMetaClass
ResourceAgentPart = ClassOfIndividual



--  ResourceAgentPart is subTypeOf AgentPartType
st-e2ef09de62147eb7-1da6216a5ebc65f7 : ResourceAgentPart ⊏ₑ AgentPartType
st-e2ef09de62147eb7-1da6216a5ebc65f7 = polySubTypeOf-identity

--  ResourceAgentPart is subTypeOf ResourceOperatingAssetPart
st-e2ef09de62147eb7-b776bf0868b0fbb3 : ResourceAgentPart ⊏ₑ ResourceOperatingAssetPart
st-e2ef09de62147eb7-b776bf0868b0fbb3 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceAgentPart :  Linkage ResourceAgentType ResourceAgentPart
membershipOfResourceAgentPart = make_upwardNestingRelation "resourceAgentPart membership" "nested resourceAgentPart"

-- Aggregation relation
aggregationOfResourceAgentTypeResourceAgentPart :  Linkage ResourceAgentPart ResourceAgentType
aggregationOfResourceAgentTypeResourceAgentPart = make_Relation "ResourceAgentType aggregation" "aggregated ResourceAgentType"

{- resourceAgentPart : derived relation obtained by composing
   membershipOfResourceAgentPart and aggregationOfResourceAgentTypeResourceAgentPart
   It directly links an Resource Agent Type to the final aggregated ResourceAgentType
   hiding the reifying ResourceAgentPart
-}
resourceAgentPart : Linkage ResourceAgentType ResourceAgentType
resourceAgentPart = membershipOfResourceAgentPart  ∘  aggregationOfResourceAgentTypeResourceAgentPart



-- -------------------------------------------------------------------------------------------- 
{- Resource Data Store: 
The information store of a Resource Agent Type.
-}
-- Aggregate Member : Resource Data Store
ResourceDataStore : IndividualMetaClass
ResourceDataStore = ClassOfIndividual



--  ResourceDataStore is subTypeOf InformationStore
st-f8e7df39621f14b6-f4bee5925ee1be5b : ResourceDataStore ⊏ₑ InformationStore
st-f8e7df39621f14b6-f4bee5925ee1be5b = polySubTypeOf-identity

-- Membership relation
membershipOfResourceDataStore :  Linkage ResourceAgentType ResourceDataStore
membershipOfResourceDataStore = make_upwardNestingRelation "resourceDataStore membership" "nested resourceDataStore"

-- Aggregation relation
aggregationOfDataDomainClassResourceDataStore :  Linkage ResourceDataStore DataDomainClass
aggregationOfDataDomainClassResourceDataStore = make_Relation "DataDomainClass aggregation" "aggregated DataDomainClass"

{- resourceDataStore : derived relation obtained by composing
   membershipOfResourceDataStore and aggregationOfDataDomainClassResourceDataStore
   It directly links an Resource Agent Type to the final aggregated DataDomainClass
   hiding the reifying ResourceDataStore
-}
resourceDataStore : Linkage ResourceAgentType DataDomainClass
resourceDataStore = membershipOfResourceDataStore  ∘  aggregationOfDataDomainClassResourceDataStore



-- -------------------------------------------------------------------------------------------- 
{- Resource Interaction Channel: -}
-- Aggregate Member : Resource Interaction Channel
ResourceInteractionChannel : IndividualMetaClass
ResourceInteractionChannel = ClassOfIndividual



--  ResourceInteractionChannel is subTypeOf ResourceOperatingConnector
st-e2c5927d61dee3e7-1e25543f6b3032db : ResourceInteractionChannel ⊏ₑ ResourceOperatingConnector
st-e2c5927d61dee3e7-1e25543f6b3032db = polySubTypeOf-identity

--  ResourceInteractionChannel is subTypeOf InteractionChannelType
st-e2c5927d61dee3e7-24ae34bb5ed1cb17 : ResourceInteractionChannel ⊏ₑ InteractionChannelType
st-e2c5927d61dee3e7-24ae34bb5ed1cb17 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceInteractionChannel :  Linkage ResourceAgentType ResourceInteractionChannel
membershipOfResourceInteractionChannel = make_upwardNestingRelation "resourceInteractionChannel membership" "nested resourceInteractionChannel"

-- Aggregation relation
aggregationOfResourceServiceInterfaceResourceInteractionChannel :  Linkage ResourceInteractionChannel ResourceServiceInterface
aggregationOfResourceServiceInterfaceResourceInteractionChannel = make_Relation "ResourceServiceInterface aggregation" "aggregated ResourceServiceInterface"

{- resourceInteractionChannel : derived relation obtained by composing
   membershipOfResourceInteractionChannel and aggregationOfResourceServiceInterfaceResourceInteractionChannel
   It directly links an Resource Agent Type to the final aggregated ResourceServiceInterface
   hiding the reifying ResourceInteractionChannel
-}
resourceInteractionChannel : Linkage ResourceAgentType ResourceServiceInterface
resourceInteractionChannel = membershipOfResourceInteractionChannel  ∘  aggregationOfResourceServiceInterfaceResourceInteractionChannel



-- -------------------------------------------------------------------------------------------- 
{- Performed Resource Process: 
A Performed Resource Process is a Resource Action Process Type operated by a Resource Agent Type.
-}
-- Aggregate Member : Performed Resource Process
PerformedResourceProcess : IndividualMetaClass
PerformedResourceProcess = ClassOfIndividual



--  PerformedResourceProcess is subTypeOf PerformedProcessType
st-f8e61c7f621db43d-004b03b15ebd0fdb : PerformedResourceProcess ⊏ₑ PerformedProcessType
st-f8e61c7f621db43d-004b03b15ebd0fdb = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedResourceProcess :  Linkage ResourceAgentType PerformedResourceProcess
membershipOfPerformedResourceProcess = make_upwardNestingRelation "performedResourceProcess membership" "nested performedResourceProcess"

-- Aggregation relation
aggregationOfResourceActionProcessTypePerformedResourceProcess :  Linkage PerformedResourceProcess ResourceActionProcessType
aggregationOfResourceActionProcessTypePerformedResourceProcess = make_Relation "ResourceActionProcessType aggregation" "aggregated ResourceActionProcessType"

{- performedResourceProcess : derived relation obtained by composing
   membershipOfPerformedResourceProcess and aggregationOfResourceActionProcessTypePerformedResourceProcess
   It directly links an Resource Agent Type to the final aggregated ResourceActionProcessType
   hiding the reifying PerformedResourceProcess
-}
performedResourceProcess : Linkage ResourceAgentType ResourceActionProcessType
performedResourceProcess = membershipOfPerformedResourceProcess  ∘  aggregationOfResourceActionProcessTypePerformedResourceProcess



-- -------------------------------------------------------------------------------------------- 
{- Specialized Business Operating Agent: -}
specializedBusinessOperatingAgent :  Linkage ResourceAgentType ResourceAgentType
specializedBusinessOperatingAgent = make_subTypeOf "Specialized Business Operating Agent" "Specialized Business Operating Agent"

postulate -- specializedBusinessOperatingAgent is subTypeOf specializedAgent
  st-325a377166f3470f-2b5b440b66ed56d4  : specializedBusinessOperatingAgent  ⊏⋆ᵣ  specializedAgent
postulate -- specializedBusinessOperatingAgent is subTypeOf specializedResourceOperatingAsset
  st-325a377166f3470f-82a9879766ec3a29  : specializedBusinessOperatingAgent  ⊏⋆ᵣ  specializedResourceOperatingAsset
