{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Initiative Stage: 
An Initiative Stage is a past, current or future state of an Enduring Initiative. The set of all Initiative Stages of an Enduring Initiative defines its Roadmap.

Documentation : https://framework.sysfeat.com/pages/e78c5eb0661989f9.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.e78c5eb0661989f9 where -- ========== InitiativeStage

open import Agda.Primitive
open import SysFEAT.SOF.0ffeec41600be08a public -- Initiative
open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- IndividualState
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty
open import SysFEAT.SOF.e52ce92c6b24852c public -- ClassOfInitiativeStage

InitiativeStage : ClassOfInitiativeStage
InitiativeStage = Initiative


--  InitiativeStage is stateOf Initiative
st-e78c5eb0661989f9-0ffeec41600be08a : InitiativeStage ⊏ₑ Initiative
st-e78c5eb0661989f9-0ffeec41600be08a = polySubTypeOf-identity

--  InitiativeStage is subTypeOf IndividualState
st-e78c5eb0661989f9-29cd2db0661546c4 : InitiativeStage ⊏ₑ IndividualState
st-e78c5eb0661989f9-29cd2db0661546c4 = polySubTypeOf-identity

postulate -- InitiativeStage is PowerInstanceOf Class of Initiative Stage
  pi-e52ce9456b2485e2 : InitiativeStage ∷ₚₑ ClassOfInitiativeStage

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Stage Objective: 
A Desired Result is a statement about a state or condition of Initiative Subjects of an Initiative Stage that can be obtained within this specified stage.
-}
-- Aggregate Member : Stage Objective
StageObjective : PropertyType
StageObjective = Property



--  StageObjective is subTypeOf DesiredResult
st-a56ba723689c4c95-a56ba5d1689c4ba1 : StageObjective ⊏⋆ₑ DesiredResult
st-a56ba723689c4c95-a56ba5d1689c4ba1 = polySubTypeOf-identity

-- Membership relation
membershipOfStageObjective :  Linkage InitiativeStage StageObjective
membershipOfStageObjective = make_upwardNestingRelation "stageObjective membership" "nested stageObjective"

-- Aggregation relation
aggregationOfAssetPropertyStageObjective :  Linkage StageObjective AssetProperty
aggregationOfAssetPropertyStageObjective = make_Relation "AssetProperty aggregation" "aggregated AssetProperty"

{- stageObjective : derived relation obtained by composing
   membershipOfStageObjective and aggregationOfAssetPropertyStageObjective
   It directly links an Initiative Stage to the final aggregated AssetProperty
   hiding the reifying StageObjective
-}
stageObjective : Linkage InitiativeStage AssetProperty
stageObjective = membershipOfStageObjective  ∘  aggregationOfAssetPropertyStageObjective


