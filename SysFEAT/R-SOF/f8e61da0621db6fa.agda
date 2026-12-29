{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Operating Asset Type: 
Resource Operating Asset Types comprise all resources which contributes to the production of and reaction to Resource Outcome Events of the enterprise.Resource Operating Asset Types are subject to Operational Risks.

Documentation : https://framework.sysfeat.com/pages/f8e61da0621db6fa.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.f8e61da0621db6fa where -- ========== ResourceOperatingAssetType

open import Agda.Primitive
open import SysFEAT.SOF.a371a43b5b865817 public -- OperatingAssetType
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType
open import SysFEAT.EA.07b60b4168a50438 public -- ResourceRule
open import SysFEAT.R-SOF.1e25543e6b303283 public -- ResourceOperatingConnectionType
open import SysFEAT.R-SOF.dd265414689f5987 public -- ResourceCapability

ResourceOperatingAssetType : BoundedIndividualMetaClass
ResourceOperatingAssetType = ClassOfBoundedIndividual


--  ResourceOperatingAssetType is subTypeOf OperatingAssetType
st-f8e61da0621db6fa-a371a43b5b865817 : ResourceOperatingAssetType ⊏ₑ OperatingAssetType
st-f8e61da0621db6fa-a371a43b5b865817 = polySubTypeOf-identity

--  ResourceOperatingAssetType is subTypeOf ResourceAssetType
st-f8e61da0621db6fa-9bec9fbf66fb0d6f : ResourceOperatingAssetType ⊏ₑ ResourceAssetType
st-f8e61da0621db6fa-9bec9fbf66fb0d6f = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Resource Rule Enforcement: -}
-- Aggregate Member : Resource Rule Enforcement
ResourceRuleEnforcement : PropertyType
ResourceRuleEnforcement = Property



--  ResourceRuleEnforcement is subTypeOf RuleEnforcement
st-07b60bd468a50731-7bc2d4c26897a1c4 : ResourceRuleEnforcement ⊏ₑ RuleEnforcement
st-07b60bd468a50731-7bc2d4c26897a1c4 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceRuleEnforcement :  Linkage ResourceOperatingAssetType ResourceRuleEnforcement
membershipOfResourceRuleEnforcement = make_upwardNestingRelation "resourceRuleEnforcement membership" "nested resourceRuleEnforcement"

-- Aggregation relation
aggregationOfResourceRuleResourceRuleEnforcement :  Linkage ResourceRuleEnforcement ResourceRule
aggregationOfResourceRuleResourceRuleEnforcement = make_Relation "ResourceRule aggregation" "aggregated ResourceRule"

{- resourceRuleEnforcement : derived relation obtained by composing
   membershipOfResourceRuleEnforcement and aggregationOfResourceRuleResourceRuleEnforcement
   It directly links an Resource Operating Asset Type to the final aggregated ResourceRule
   hiding the reifying ResourceRuleEnforcement
-}
resourceRuleEnforcement : Linkage ResourceOperatingAssetType ResourceRule
resourceRuleEnforcement = membershipOfResourceRuleEnforcement  ∘  aggregationOfResourceRuleResourceRuleEnforcement



-- -------------------------------------------------------------------------------------------- 
{- Resource Operating Connector: -}
-- Aggregate Member : Resource Operating Connector
ResourceOperatingConnector : IndividualMetaClass
ResourceOperatingConnector = ClassOfIndividual



--  ResourceOperatingConnector is subTypeOf OperatingAssetConnector
st-1e25543f6b3032db-11441a416b1f40cc : ResourceOperatingConnector ⊏ₑ OperatingAssetConnector
st-1e25543f6b3032db-11441a416b1f40cc = polySubTypeOf-identity

-- Membership relation
membershipOfResourceOperatingConnector :  Linkage ResourceOperatingAssetType ResourceOperatingConnector
membershipOfResourceOperatingConnector = make_upwardNestingRelation "resourceOperatingConnector membership" "nested resourceOperatingConnector"

-- Aggregation relation
aggregationOfResourceOperatingConnectionTypeResourceOperatingConnector :  Linkage ResourceOperatingConnector ResourceOperatingConnectionType
aggregationOfResourceOperatingConnectionTypeResourceOperatingConnector = make_Relation "ResourceOperatingConnectionType aggregation" "aggregated ResourceOperatingConnectionType"

{- resourceOperatingConnector : derived relation obtained by composing
   membershipOfResourceOperatingConnector and aggregationOfResourceOperatingConnectionTypeResourceOperatingConnector
   It directly links an Resource Operating Asset Type to the final aggregated ResourceOperatingConnectionType
   hiding the reifying ResourceOperatingConnector
-}
resourceOperatingConnector : Linkage ResourceOperatingAssetType ResourceOperatingConnectionType
resourceOperatingConnector = membershipOfResourceOperatingConnector  ∘  aggregationOfResourceOperatingConnectionTypeResourceOperatingConnector



-- -------------------------------------------------------------------------------------------- 
{- Resource Operating Asset Part: -}
-- Aggregate Member : Resource Operating Asset Part
ResourceOperatingAssetPart : IndividualMetaClass
ResourceOperatingAssetPart = ClassOfIndividual



--  ResourceOperatingAssetPart is subTypeOf OperatingAssetPartType
st-b776bf0868b0fbb3-b776b8c668b04b35 : ResourceOperatingAssetPart ⊏ₑ OperatingAssetPartType
st-b776bf0868b0fbb3-b776b8c668b04b35 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceOperatingAssetPart :  Linkage ResourceOperatingAssetType ResourceOperatingAssetPart
membershipOfResourceOperatingAssetPart = make_upwardNestingRelation "resourceOperatingAssetPart membership" "nested resourceOperatingAssetPart"

-- Aggregation relation
aggregationOfResourceOperatingAssetTypeResourceOperatingAssetPart :  Linkage ResourceOperatingAssetPart ResourceOperatingAssetType
aggregationOfResourceOperatingAssetTypeResourceOperatingAssetPart = make_Relation "ResourceOperatingAssetType aggregation" "aggregated ResourceOperatingAssetType"

{- resourceOperatingAssetPart : derived relation obtained by composing
   membershipOfResourceOperatingAssetPart and aggregationOfResourceOperatingAssetTypeResourceOperatingAssetPart
   It directly links an Resource Operating Asset Type to the final aggregated ResourceOperatingAssetType
   hiding the reifying ResourceOperatingAssetPart
-}
resourceOperatingAssetPart : Linkage ResourceOperatingAssetType ResourceOperatingAssetType
resourceOperatingAssetPart = membershipOfResourceOperatingAssetPart  ∘  aggregationOfResourceOperatingAssetTypeResourceOperatingAssetPart



-- -------------------------------------------------------------------------------------------- 
{- Fulfilled Resource Capability: 
Resource Capability(ies) fulfilled by a Resource Operating Asset Type.
-}
fulfilledResourceCapability :  Linkage ResourceOperatingAssetType ResourceCapability
fulfilledResourceCapability = make_subTypeOf "Fulfilled Resource Capability" "Fulfilled Resource Capability"

postulate -- fulfilledResourceCapability is subTypeOf fulfilledCapability
  st-dd265468689f5a22-190c72c368966198  : fulfilledResourceCapability  ⊏⋆ᵣ  fulfilledCapability

-- -------------------------------------------------------------------------------------------- 
{- Specialized Resource Operating Asset: -}
specializedResourceOperatingAsset :  Linkage ResourceOperatingAssetType ResourceOperatingAssetType
specializedResourceOperatingAsset = make_subTypeOf "Specialized Resource Operating Asset" "Specialized Resource Operating Asset"

postulate -- specializedResourceOperatingAsset is subTypeOf specializedOperatingAsset
  st-82a9879766ec3a29-6a70772167873276  : specializedResourceOperatingAsset  ⊏⋆ᵣ  specializedOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Realized Business Operating Asset: -}
realizedBusinessOperatingAsset :  Linkage ResourceOperatingAssetType ResourceOperatingAssetType
realizedBusinessOperatingAsset = make_subTypeOf "Realized Business Operating Asset" "Realized Business Operating Asset"

