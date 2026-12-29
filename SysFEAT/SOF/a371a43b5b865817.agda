{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Operating Asset Type: 
An Operating Asset Type is a Functional Asset that describes the way Outcome Events are produced and consumed: how (Behavior Types) and by whom (Agent Types).Operating Asset Types fulfill Capability(ies) (Fulfilled Capability).As any Functional Architecture Asset, Operating Asset Types are subject to Policy Conformances. In addition, they define Rule Enforcements to indicate how Policy Conformances are met.Examples:. A type of building such as a skycraper.. A type of person such as a philosopher.. A type of activity such as a volcanic eruption.. A type of facility such as a Hospital

Documentation : https://framework.sysfeat.com/pages/a371a43b5b865817.htm

External references:
  OMG - KerML - Class: https://www.omg.org/spec/KerML/1.0/PDF#page=67
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.a371a43b5b865817 where -- ========== OperatingAssetType

open import Agda.Primitive
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType
open import SysFEAT.UpperOntology.3492c53e619642ed public -- ClassOfBoundedIndividual
open import SysFEAT.SOF.0c4559c86a033792 public -- OperatingAsset
open import SysFEAT.SOF.190c74f868966584 public -- BehavioralRule
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType
open import SysFEAT.SOF.515c13db68953887 public -- Capability

OperatingAssetType : BoundedIndividualMetaClass
OperatingAssetType = ClassOfBoundedIndividual


--  OperatingAssetType is subTypeOf AssetType
st-a371a43b5b865817-a4a5b3f855585ce1 : OperatingAssetType ⊏ₑ AssetType
st-a371a43b5b865817-a4a5b3f855585ce1 = polySubTypeOf-identity

--  OperatingAssetType is subTypeOf ClassOfBoundedIndividual
st-a371a43b5b865817-3492c53e619642ed : OperatingAssetType ⊏ₑ ClassOfBoundedIndividual
st-a371a43b5b865817-3492c53e619642ed = polySubTypeOf-identity

--  OperatingAssetType is aspectSubTypeOf OperatingAsset
st-a371a43b5b865817-0c4559c86a033792 : OperatingAssetType ⊏ₐₑ OperatingAsset (lsuc( lzero))
st-a371a43b5b865817-0c4559c86a033792 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Specialized Operating Asset: -}
specializedOperatingAsset :  Linkage OperatingAssetType OperatingAssetType
specializedOperatingAsset = make_subTypeOf "Specialized Operating Asset" "Specialized Operating Asset"

postulate -- specializedOperatingAsset is subTypeOf specializedAsset
  st-6a70772167873276-12b0287266e936d5  : specializedOperatingAsset  ⊏⋆ᵣ  specializedAsset
postulate -- specializedOperatingAsset is subTypeOf specializedClassOfBoundedIndividual
  st-6a70772167873276-e53a627766e4b4cd  : specializedOperatingAsset  ⊏⋆ᵣ  specializedClassOfBoundedIndividual

-- -------------------------------------------------------------------------------------------- 
{- Rule Enforcement: 
A Rule Enforcementt is the application of a Behavioral Rule in an Operating Asset Type.In an Action Process Type, a Rule Enforcement is a guide to Process Step Types.In an Agent Type, a Rule Enforcement is a guide to its structure: Agent Part Types, Information Stores, Performed Processes.
-}
-- Aggregate Member : Rule Enforcement
RuleEnforcement : PropertyType
RuleEnforcement = Property



--  RuleEnforcement is subTypeOf AggregateQualification
st-7bc2d4c26897a1c4-b83e30bc696f51e5 : RuleEnforcement ⊏ₑ AggregateQualification
st-7bc2d4c26897a1c4-b83e30bc696f51e5 = polySubTypeOf-identity

-- Membership relation
membershipOfRuleEnforcement :  Linkage OperatingAssetType RuleEnforcement
membershipOfRuleEnforcement = make_upwardNestingRelation "ruleEnforcement membership" "nested ruleEnforcement"

-- Aggregation relation
aggregationOfBehavioralRuleRuleEnforcement :  Linkage RuleEnforcement BehavioralRule
aggregationOfBehavioralRuleRuleEnforcement = make_Relation "BehavioralRule aggregation" "aggregated BehavioralRule"

{- ruleEnforcement : derived relation obtained by composing
   membershipOfRuleEnforcement and aggregationOfBehavioralRuleRuleEnforcement
   It directly links an Operating Asset Type to the final aggregated BehavioralRule
   hiding the reifying RuleEnforcement
-}
ruleEnforcement : Linkage OperatingAssetType BehavioralRule
ruleEnforcement = membershipOfRuleEnforcement  ∘  aggregationOfBehavioralRuleRuleEnforcement



-- -------------------------------------------------------------------------------------------- 
{- Realized Operating Asset: -}
realizedOperatingAsset :  Linkage OperatingAssetType OperatingAssetType
realizedOperatingAsset = make_subTypeOf "Realized Operating Asset" "Realized Operating Asset"

postulate -- realizedOperatingAsset is subTypeOf realizedAsset
  st-7dc193da6849536c-7dc1907b684951ae  : realizedOperatingAsset  ⊏⋆ᵣ  realizedAsset

-- -------------------------------------------------------------------------------------------- 
{- Operating Asset Connector: -}
-- Aggregate Member : Operating Asset Connector
OperatingAssetConnector : IndividualMetaClass
OperatingAssetConnector = ClassOfIndividual



--  OperatingAssetConnector is subTypeOf TemporalOrderingType
st-11441a416b1f40cc-2557481f6758a91a : OperatingAssetConnector ⊏ₑ TemporalOrderingType
st-11441a416b1f40cc-2557481f6758a91a = polySubTypeOf-identity

-- Membership relation
membershipOfOperatingAssetConnector :  Linkage OperatingAssetType OperatingAssetConnector
membershipOfOperatingAssetConnector = make_upwardNestingRelation "operatingAssetConnector membership" "nested operatingAssetConnector"

-- Aggregation relation
aggregationOfOperatingConnectionTypeOperatingAssetConnector :  Linkage OperatingAssetConnector OperatingConnectionType
aggregationOfOperatingConnectionTypeOperatingAssetConnector = make_Relation "OperatingConnectionType aggregation" "aggregated OperatingConnectionType"

{- operatingAssetConnector : derived relation obtained by composing
   membershipOfOperatingAssetConnector and aggregationOfOperatingConnectionTypeOperatingAssetConnector
   It directly links an Operating Asset Type to the final aggregated OperatingConnectionType
   hiding the reifying OperatingAssetConnector
-}
operatingAssetConnector : Linkage OperatingAssetType OperatingConnectionType
operatingAssetConnector = membershipOfOperatingAssetConnector  ∘  aggregationOfOperatingConnectionTypeOperatingAssetConnector



-- -------------------------------------------------------------------------------------------- 
{- Operating Asset Part Type: 
An Operating Asset Part Type is a Class of Bounded Individual Part whose instances are Individual Operating Parts: the spatio-temporal extent of each instance coincides exactly with that of the instance of its part Operating Asset Type.The spatio-temporal extent of each instance of the whole Operating Asset Type encompasses at least the mereological sum of the instances of its Operating Asset Part Type, as connected by the Operating Asset Part Type of the whole.
-}
-- Aggregate Member : Operating Asset Part Type
OperatingAssetPartType : IndividualMetaClass
OperatingAssetPartType = ClassOfIndividual



--  OperatingAssetPartType is subTypeOf AssetPartType
st-b776b8c668b04b35-e3d093256b2f45d6 : OperatingAssetPartType ⊏ₑ AssetPartType
st-b776b8c668b04b35-e3d093256b2f45d6 = polySubTypeOf-identity

--  OperatingAssetPartType is subTypeOf ClassOfBoundedIndividualPart
st-b776b8c668b04b35-c2f2c83b66ea4d78 : OperatingAssetPartType ⊏ₑ ClassOfBoundedIndividualPart
st-b776b8c668b04b35-c2f2c83b66ea4d78 = polySubTypeOf-identity

-- Membership relation
membershipOfOperatingAssetPartType :  Linkage OperatingAssetType OperatingAssetPartType
membershipOfOperatingAssetPartType = make_upwardNestingRelation "operatingAssetPartType membership" "nested operatingAssetPartType"

-- Aggregation relation
aggregationOfOperatingAssetTypeOperatingAssetPartType :  Linkage OperatingAssetPartType OperatingAssetType
aggregationOfOperatingAssetTypeOperatingAssetPartType = make_Relation "OperatingAssetType aggregation" "aggregated OperatingAssetType"

{- operatingAssetPartType : derived relation obtained by composing
   membershipOfOperatingAssetPartType and aggregationOfOperatingAssetTypeOperatingAssetPartType
   It directly links an Operating Asset Type to the final aggregated OperatingAssetType
   hiding the reifying OperatingAssetPartType
-}
operatingAssetPartType : Linkage OperatingAssetType OperatingAssetType
operatingAssetPartType = membershipOfOperatingAssetPartType  ∘  aggregationOfOperatingAssetTypeOperatingAssetPartType



-- -------------------------------------------------------------------------------------------- 
{- Fulfilled Capability: 
Capability(ies) fulfilled by an Agent Type and its Behavior Types.
-}
fulfilledCapability :  Linkage OperatingAssetType Capability
fulfilledCapability = make_subTypeOf "Fulfilled Capability" "Fulfilled Capability"

postulate -- fulfilledCapability is subTypeOf assetTypeQualification
  st-190c72c368966198-a04ea2346ae7302f  : fulfilledCapability  ⊏⋆ᵣ  assetTypeQualification
