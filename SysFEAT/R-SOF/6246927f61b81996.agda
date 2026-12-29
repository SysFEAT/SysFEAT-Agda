{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business System Asset: 
A Business System Asset is man made resource that is a means to achieve Business Outcome Events.

Documentation : https://framework.sysfeat.com/pages/6246927f61b81996.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.6246927f61b81996 where -- ========== BusinessSystemAsset

open import Agda.Primitive
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset
open import SysFEAT.R-SOF.23bf9a5368ad2bdd public -- SystemRule
open import SysFEAT.R-SOF.df7ce6c363682f79 public -- Requirement
open import SysFEAT.R-SOF.dd26aa0568a1f939 public -- Functionality

BusinessSystemAsset : IndividualMetaClass
BusinessSystemAsset = ClassOfIndividual


--  BusinessSystemAsset is subTypeOf BusinessOperatingAsset
st-6246927f61b81996-62466ea661b80d09 : BusinessSystemAsset ⊏ₑ BusinessOperatingAsset
st-6246927f61b81996-62466ea661b80d09 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- System Rule Enforcement: -}
-- Aggregate Member : System Rule Enforcement
SystemRuleEnforcement : PropertyType
SystemRuleEnforcement = Property



--  SystemRuleEnforcement is subTypeOf PolicyConformance
st-23bf9c6468ad3095-01f1189f689b641d : SystemRuleEnforcement ⊏ₑ PolicyConformance
st-23bf9c6468ad3095-01f1189f689b641d = polySubTypeOf-identity

-- Membership relation
membershipOfSystemRuleEnforcement :  Linkage BusinessSystemAsset SystemRuleEnforcement
membershipOfSystemRuleEnforcement = make_upwardNestingRelation "systemRuleEnforcement membership" "nested systemRuleEnforcement"

-- Aggregation relation
aggregationOfSystemRuleSystemRuleEnforcement :  Linkage SystemRuleEnforcement SystemRule
aggregationOfSystemRuleSystemRuleEnforcement = make_Relation "SystemRule aggregation" "aggregated SystemRule"

{- systemRuleEnforcement : derived relation obtained by composing
   membershipOfSystemRuleEnforcement and aggregationOfSystemRuleSystemRuleEnforcement
   It directly links an Business System Asset to the final aggregated SystemRule
   hiding the reifying SystemRuleEnforcement
-}
systemRuleEnforcement : Linkage BusinessSystemAsset SystemRule
systemRuleEnforcement = membershipOfSystemRuleEnforcement  ∘  aggregationOfSystemRuleSystemRuleEnforcement



-- -------------------------------------------------------------------------------------------- 
{- Specialized Business System Asset: -}
specializedBusinessSystemAsset :  Linkage BusinessSystemAsset BusinessSystemAsset
specializedBusinessSystemAsset = make_subTypeOf "Specialized Business System Asset" "Specialized Business System Asset"

postulate -- specializedBusinessSystemAsset is subTypeOf specializedResourceAsset
  st-325a37b966f34e1e-325a380e66f351f6  : specializedBusinessSystemAsset  ⊏⋆ᵣ  specializedResourceAsset

-- -------------------------------------------------------------------------------------------- 
{- Fulfilled Requirement: -}
fulfilledRequirement :  Linkage BusinessSystemAsset Requirement
fulfilledRequirement = make_subTypeOf "Fulfilled Requirement" "Fulfilled Requirement"


-- -------------------------------------------------------------------------------------------- 
{- Fulfilled Functionality: -}
fulfilledFunctionality :  Linkage BusinessSystemAsset Functionality
fulfilledFunctionality = make_subTypeOf "Fulfilled Functionality" "Fulfilled Functionality"

postulate -- fulfilledFunctionality is subTypeOf fulfilledBusinessResourceCapability
  st-dd26ab3968a1fa4a-dd2681a968a1b9d1  : fulfilledFunctionality  ⊏⋆ᵣ  fulfilledBusinessResourceCapability

-- -------------------------------------------------------------------------------------------- 
{- Business System Asset Part: -}
-- Aggregate Member : Business System Asset Part
BusinessSystemAssetPart : IndividualMetaClass
BusinessSystemAssetPart = ClassOfIndividual



--  BusinessSystemAssetPart is subTypeOf BusinessOperatingAssetPart
st-9e0fedcf68be6cd9-b777c10368b071b8 : BusinessSystemAssetPart ⊏ₑ BusinessOperatingAssetPart
st-9e0fedcf68be6cd9-b777c10368b071b8 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessSystemAssetPart :  Linkage BusinessSystemAsset BusinessSystemAssetPart
membershipOfBusinessSystemAssetPart = make_upwardNestingRelation "businessSystemAssetPart membership" "nested businessSystemAssetPart"

-- Aggregation relation
aggregationOfBusinessSystemAssetBusinessSystemAssetPart :  Linkage BusinessSystemAssetPart BusinessSystemAsset
aggregationOfBusinessSystemAssetBusinessSystemAssetPart = make_Relation "BusinessSystemAsset aggregation" "aggregated BusinessSystemAsset"

{- businessSystemAssetPart : derived relation obtained by composing
   membershipOfBusinessSystemAssetPart and aggregationOfBusinessSystemAssetBusinessSystemAssetPart
   It directly links an Business System Asset to the final aggregated BusinessSystemAsset
   hiding the reifying BusinessSystemAssetPart
-}
businessSystemAssetPart : Linkage BusinessSystemAsset BusinessSystemAsset
businessSystemAssetPart = membershipOfBusinessSystemAssetPart  ∘  aggregationOfBusinessSystemAssetBusinessSystemAssetPart


