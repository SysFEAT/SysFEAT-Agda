{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Transformation Stage: 


Documentation : https://framework.sysfeat.com/pages/8c56963a6b227296.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.8c56963a6b227296 where -- ========== TransformationStage

open import Agda.Primitive
open import SysFEAT.SOF.299e882b68488d2c public -- OperationalTransformation
open import SysFEAT.SOF.e78c5eb0661989f9 public -- InitiativeStage
open import SysFEAT.SOF.515c13db68953887 public -- Capability

TransformationStage : ClassOfInitiativeStage
TransformationStage = InitiativeStage


--  TransformationStage is stateOf OperationalTransformation
st-8c56963a6b227296-299e882b68488d2c : TransformationStage ⊏ₑ OperationalTransformation
st-8c56963a6b227296-299e882b68488d2c = polySubTypeOf-identity

--  TransformationStage is subTypeOf InitiativeStage
st-8c56963a6b227296-e78c5eb0661989f9 : TransformationStage ⊏ₑ InitiativeStage
st-8c56963a6b227296-e78c5eb0661989f9 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Target Capability: -}
-- Aggregate Member : Target Capability
TargetCapability : PropertyType
TargetCapability = Property



--  TargetCapability is subTypeOf AggregateQualification
st-d94f25806b1cac15-b83e30bc696f51e5 : TargetCapability ⊏ₑ AggregateQualification
st-d94f25806b1cac15-b83e30bc696f51e5 = polySubTypeOf-identity

--  TargetCapability is subTypeOf StageObjective
st-d94f25806b1cac15-a56ba723689c4c95 : TargetCapability ⊏⋆ₑ StageObjective
st-d94f25806b1cac15-a56ba723689c4c95 = polySubTypeOf-identity

-- Membership relation
membershipOfTargetCapability :  Linkage TransformationStage TargetCapability
membershipOfTargetCapability = make_upwardNestingRelation "targetCapability membership" "nested targetCapability"

-- Aggregation relation
aggregationOfCapabilityTargetCapability :  Linkage TargetCapability Capability
aggregationOfCapabilityTargetCapability = make_Relation "Capability aggregation" "aggregated Capability"

{- targetCapability : derived relation obtained by composing
   membershipOfTargetCapability and aggregationOfCapabilityTargetCapability
   It directly links an Transformation Stage to the final aggregated Capability
   hiding the reifying TargetCapability
-}
targetCapability : Linkage TransformationStage Capability
targetCapability = membershipOfTargetCapability  ∘  aggregationOfCapabilityTargetCapability


