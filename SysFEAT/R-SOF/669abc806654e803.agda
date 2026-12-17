{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Technology Asset Type: 
Technology Asset Types encompasse all Resource Asset Types used to describe why and how specify technologies function to support  Business Systems. This includes the purposes of Technology Systems (Technology Capability) and the way these system operates: their  Behaviors (Technology Behavior).Technology Asset Types include:1. Assets defining results of Technology Behavior that benefit to it internal or external Business Systems : Technology Outcome Event,2. Assets used to describe the capabilities of Technology Operating Asset: Technology Capabilitys,3. Assets used to describe how technologies operates: Technology Operating Assets (Technology Systems, Technology Processes, Technology Interfaces).All Technology Asset Types are constrained by Policys and are exposed to Technology Risk Types.

Documentation : https://framework.sysfeat.com/pages/669abc806654e803.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.669abc806654e803 where -- ========== TechnologyAssetType

open import Agda.Primitive
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType
open import SysFEAT.R-SOF.5d4e752066f27329 public -- TechnologyRiskType

TechnologyAssetType : IndividualMetaClass
TechnologyAssetType = ClassOfIndividual


--  TechnologyAssetType is subTypeOf ResourceAssetType
st-669abc806654e803-9bec9fbf66fb0d6f : TechnologyAssetType ⊏ₑ ResourceAssetType
st-669abc806654e803-9bec9fbf66fb0d6f = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Technology Risk: -}
-- Aggregate Member : Technology Risk
TechnologyRisk : ThirdOrderClass
TechnologyRisk = SecondOrderClass



--  TechnologyRisk is subTypeOf Risk
st-5d4e755966f27379-0e55219466f11fd7 : TechnologyRisk ⊏⋆ₑ Risk
st-5d4e755966f27379-0e55219466f11fd7 = polySubTypeOf-identity

-- Membership relation
membershipOfTechnologyRisk :  Linkage TechnologyAssetType TechnologyRisk
membershipOfTechnologyRisk = make_upwardNestingRelation "technologyRisk membership" "nested technologyRisk"

-- Aggregation relation
aggregationOfTechnologyRiskTypeTechnologyRisk :  Linkage TechnologyRisk TechnologyRiskType
aggregationOfTechnologyRiskTypeTechnologyRisk = make_Relation "TechnologyRiskType aggregation" "aggregated TechnologyRiskType"

{- technologyRisk : derived relation obtained by composing
   membershipOfTechnologyRisk and aggregationOfTechnologyRiskTypeTechnologyRisk
   It directly links an Technology Asset Type to the final aggregated TechnologyRiskType
   hiding the reifying TechnologyRisk
-}
technologyRisk : Linkage TechnologyAssetType TechnologyRiskType
technologyRisk = membershipOfTechnologyRisk  ∘  aggregationOfTechnologyRiskTypeTechnologyRisk



-- -------------------------------------------------------------------------------------------- 
{- Specialized Technology Asset: -}
specializedTechnologyAsset :  Linkage TechnologyAssetType TechnologyAssetType
specializedTechnologyAsset = make_subTypeOf "Specialized Technology Asset" "Specialized Technology Asset"

postulate -- specializedTechnologyAsset is subTypeOf specializedAsset
  st-7e1a9a4f66f54f71-12b0287266e936d5  : specializedTechnologyAsset  ⊏⋆ᵣ  specializedAsset
