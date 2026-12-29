{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Agent Type: 
A Business Agent Type is a Resource Agent Type which produces and reacts to Business Outcome Events of the enterprise.A Business Agent Type can be a Human Resource (Organizational Position or Department Type), a Business System (Business Software System or Concrete Hardware System) or a Capability Configuration (an assembly of Org-Unit Types and Business Systems.

Documentation : https://framework.sysfeat.com/pages/bcebd31f5491302c.htm

External references:
  OMG - UAF - ResourcePerformer: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#resourceperformer
  OpenGroup - TOGAF - Definition - Business System: https://pubs.opengroup.org/togaf-standard/introduction/apdxb.html#tag_06_03
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.bcebd31f5491302c where -- ========== BusinessAgentType

open import Agda.Primitive
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.C-SOF.7c40987055271d04 public -- ConceptualAgent
open import SysFEAT.R-SOF.9dcea2655ec768ee public -- BusinessServiceInterface
open import SysFEAT.R-SOF.7c40c3c85527466b public -- BusinessResourceProcess
open import SysFEAT.R-SOF.230b35b461d8884d public -- BusinessResourceInteractionProcess
open import SysFEAT.R-SOF.325c32165eb02a4a public -- DataDomainClass

BusinessAgentType : ResourceAgentMetaClass
BusinessAgentType = ResourceAgentType


--  BusinessAgentType is subTypeOf BusinessOperatingAsset
st-bcebd31f5491302c-62466ea661b80d09 : BusinessAgentType ⊏ₑ BusinessOperatingAsset
st-bcebd31f5491302c-62466ea661b80d09 = polySubTypeOf-identity

--  BusinessAgentType is subTypeOf ResourceAgentType
st-bcebd31f5491302c-e2ef091962147ad7 : BusinessAgentType ⊏ₑ ResourceAgentType
st-bcebd31f5491302c-e2ef091962147ad7 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Realized Business Function: -}
realizedBusinessFunction :  Linkage BusinessAgentType ConceptualAgent
realizedBusinessFunction = make_subTypeOf "Realized Business Function" "Realized Business Function"

postulate -- realizedBusinessFunction is subTypeOf realizedLogicalOperatingAsset
  st-332c460366f1783a-332c47ab66f17a2e  : realizedBusinessFunction  ⊏⋆ᵣ  realizedLogicalOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Specialized Resource Agent: -}
specializedResourceAgent :  Linkage BusinessAgentType BusinessAgentType
specializedResourceAgent = make_subTypeOf "Specialized Resource Agent" "Specialized Resource Agent"

postulate -- specializedResourceAgent is subTypeOf specializedBusinessOperatingAgent
  st-52c3540066f226f4-325a377166f3470f  : specializedResourceAgent  ⊏⋆ᵣ  specializedBusinessOperatingAgent
postulate -- specializedResourceAgent is subTypeOf specializedResourceAsset
  st-52c3540066f226f4-325a380e66f351f6  : specializedResourceAgent  ⊏⋆ᵣ  specializedResourceAsset

-- -------------------------------------------------------------------------------------------- 
{- Business Connection: -}
-- Aggregate Member : Business Connection
BusinessConnection : IndividualMetaClass
BusinessConnection = ClassOfIndividual



--  BusinessConnection is subTypeOf ResourceInteractionChannel
st-1f942587622764f8-e2c5927d61dee3e7 : BusinessConnection ⊏ₑ ResourceInteractionChannel
st-1f942587622764f8-e2c5927d61dee3e7 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessConnection :  Linkage BusinessAgentType BusinessConnection
membershipOfBusinessConnection = make_upwardNestingRelation "businessConnection membership" "nested businessConnection"

-- Aggregation relation
aggregationOfBusinessServiceInterfaceBusinessConnection :  Linkage BusinessConnection BusinessServiceInterface
aggregationOfBusinessServiceInterfaceBusinessConnection = make_Relation "BusinessServiceInterface aggregation" "aggregated BusinessServiceInterface"

{- businessConnection : derived relation obtained by composing
   membershipOfBusinessConnection and aggregationOfBusinessServiceInterfaceBusinessConnection
   It directly links an Business Agent Type to the final aggregated BusinessServiceInterface
   hiding the reifying BusinessConnection
-}
businessConnection : Linkage BusinessAgentType BusinessServiceInterface
businessConnection = membershipOfBusinessConnection  ∘  aggregationOfBusinessServiceInterfaceBusinessConnection



-- -------------------------------------------------------------------------------------------- 
{- Performed Business Resource Process: -}
-- Aggregate Member : Performed Business Resource Process
PerformedBusinessResourceProcess : IndividualMetaClass
PerformedBusinessResourceProcess = ClassOfIndividual



--  PerformedBusinessResourceProcess is subTypeOf PerformedResourceProcess
st-240353b45fc7a13f-f8e61c7f621db43d : PerformedBusinessResourceProcess ⊏ₑ PerformedResourceProcess
st-240353b45fc7a13f-f8e61c7f621db43d = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedBusinessResourceProcess :  Linkage BusinessAgentType PerformedBusinessResourceProcess
membershipOfPerformedBusinessResourceProcess = make_upwardNestingRelation "performedBusinessResourceProcess membership" "nested performedBusinessResourceProcess"

-- Aggregation relation
aggregationOfBusinessResourceProcessPerformedBusinessResourceProcess :  Linkage PerformedBusinessResourceProcess BusinessResourceProcess
aggregationOfBusinessResourceProcessPerformedBusinessResourceProcess = make_Relation "BusinessResourceProcess aggregation" "aggregated BusinessResourceProcess"

{- performedBusinessResourceProcess : derived relation obtained by composing
   membershipOfPerformedBusinessResourceProcess and aggregationOfBusinessResourceProcessPerformedBusinessResourceProcess
   It directly links an Business Agent Type to the final aggregated BusinessResourceProcess
   hiding the reifying PerformedBusinessResourceProcess
-}
performedBusinessResourceProcess : Linkage BusinessAgentType BusinessResourceProcess
performedBusinessResourceProcess = membershipOfPerformedBusinessResourceProcess  ∘  aggregationOfBusinessResourceProcessPerformedBusinessResourceProcess



-- -------------------------------------------------------------------------------------------- 
{- Performed Resource Scenario: 
A Performed Resource Scenario is a Business Resource Interaction Process operated by a Business Agent Type.
-}
-- Aggregate Member : Performed Resource Scenario
PerformedResourceScenario : IndividualMetaClass
PerformedResourceScenario = ClassOfIndividual



--  PerformedResourceScenario is subTypeOf PerformedResourceScenario
st-230b3f9061d8937b-7d330fcd62824acd : PerformedResourceScenario ⊏ₑ PerformedResourceScenario
st-230b3f9061d8937b-7d330fcd62824acd = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedResourceScenario :  Linkage BusinessAgentType PerformedResourceScenario
membershipOfPerformedResourceScenario = make_upwardNestingRelation "performedResourceScenario membership" "nested performedResourceScenario"

-- Aggregation relation
aggregationOfBusinessResourceInteractionProcessPerformedResourceScenario :  Linkage PerformedResourceScenario BusinessResourceInteractionProcess
aggregationOfBusinessResourceInteractionProcessPerformedResourceScenario = make_Relation "BusinessResourceInteractionProcess aggregation" "aggregated BusinessResourceInteractionProcess"

{- performedResourceScenario : derived relation obtained by composing
   membershipOfPerformedResourceScenario and aggregationOfBusinessResourceInteractionProcessPerformedResourceScenario
   It directly links an Business Agent Type to the final aggregated BusinessResourceInteractionProcess
   hiding the reifying PerformedResourceScenario
-}
performedResourceScenario : Linkage BusinessAgentType BusinessResourceInteractionProcess
performedResourceScenario = membershipOfPerformedResourceScenario  ∘  aggregationOfBusinessResourceInteractionProcessPerformedResourceScenario



-- -------------------------------------------------------------------------------------------- 
{- Resource Agent Part: -}
-- Aggregate Member : Resource Agent Part
ResourceAgentPart : IndividualMetaClass
ResourceAgentPart = ClassOfIndividual



--  ResourceAgentPart is subTypeOf ResourceAgentPart
st-24034f6d5fc79c3f-e2ef09de62147eb7 : ResourceAgentPart ⊏ₑ ResourceAgentPart
st-24034f6d5fc79c3f-e2ef09de62147eb7 = polySubTypeOf-identity

--  ResourceAgentPart is subTypeOf BusinessOperatingAssetPart
st-24034f6d5fc79c3f-b777c10368b071b8 : ResourceAgentPart ⊏ₑ BusinessOperatingAssetPart
st-24034f6d5fc79c3f-b777c10368b071b8 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceAgentPart :  Linkage BusinessAgentType ResourceAgentPart
membershipOfResourceAgentPart = make_upwardNestingRelation "resourceAgentPart membership" "nested resourceAgentPart"

-- Aggregation relation
aggregationOfBusinessAgentTypeResourceAgentPart :  Linkage ResourceAgentPart BusinessAgentType
aggregationOfBusinessAgentTypeResourceAgentPart = make_Relation "BusinessAgentType aggregation" "aggregated BusinessAgentType"

{- resourceAgentPart : derived relation obtained by composing
   membershipOfResourceAgentPart and aggregationOfBusinessAgentTypeResourceAgentPart
   It directly links an Business Agent Type to the final aggregated BusinessAgentType
   hiding the reifying ResourceAgentPart
-}
resourceAgentPart : Linkage BusinessAgentType BusinessAgentType
resourceAgentPart = membershipOfResourceAgentPart  ∘  aggregationOfBusinessAgentTypeResourceAgentPart



-- -------------------------------------------------------------------------------------------- 
{- Resource Agent Store: -}
-- Aggregate Member : Resource Agent Store
ResourceAgentStore : IndividualMetaClass
ResourceAgentStore = ClassOfIndividual



--  ResourceAgentStore is subTypeOf ResourceDataStore
st-ca9df5bb5fcf5a75-f8e7df39621f14b6 : ResourceAgentStore ⊏ₑ ResourceDataStore
st-ca9df5bb5fcf5a75-f8e7df39621f14b6 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceAgentStore :  Linkage BusinessAgentType ResourceAgentStore
membershipOfResourceAgentStore = make_upwardNestingRelation "resourceAgentStore membership" "nested resourceAgentStore"

-- Aggregation relation
aggregationOfDataDomainClassResourceAgentStore :  Linkage ResourceAgentStore DataDomainClass
aggregationOfDataDomainClassResourceAgentStore = make_Relation "DataDomainClass aggregation" "aggregated DataDomainClass"

{- resourceAgentStore : derived relation obtained by composing
   membershipOfResourceAgentStore and aggregationOfDataDomainClassResourceAgentStore
   It directly links an Business Agent Type to the final aggregated DataDomainClass
   hiding the reifying ResourceAgentStore
-}
resourceAgentStore : Linkage BusinessAgentType DataDomainClass
resourceAgentStore = membershipOfResourceAgentStore  ∘  aggregationOfDataDomainClassResourceAgentStore


