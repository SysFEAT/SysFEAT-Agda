{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Enduring Initiative: 
An Enduring Initiative is a long term Initiative which involves roadmapping and governance. Enterprises and their Management Systems are typical Enduring Initiatives.1. Enduring Initiatives are purpose-oriented. 2. Enduring Initiatives are change management systems: they have objectives regarding the purposes they pursue, maintain and develop.3. Enduring Initiatives are measured to ensure they meet their Goals.4. Enduring Initiatives are organized according to subsidiary levels, ensuring autonomy and ownership at each level of delegation while providing responsibility and accountability in achieving common goals.5. Enduring Initiatives are under the control of an associed Governing Team.6.Governing Teams have instruments used to carry out governance: responsibility assignment, assessments, workflow, decision records, incident records.

Documentation : https://framework.sysfeat.com/pages/d321c226601262ae.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.d321c226601262ae where -- ========== EnduringInitiative

open import Agda.Primitive
open import SysFEAT.UpperOntology.342f74b166156e02 public -- WholeLifeIndividual
open import SysFEAT.SOF.0ffeec41600be08a public -- Initiative
open import SysFEAT.SOF.0eb95dce6855be2e public -- ModelContainer
open import SysFEAT.SOF.e78c5eb0661989f9 public -- InitiativeStage
open import SysFEAT.SOF.01ce05606859794a public -- InitiativeInstrument
open import SysFEAT.SOF.e52ce8da6b248410 public -- ClassOfEnduringInitiative
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty

EnduringInitiative : ClassOfEnduringInitiative
EnduringInitiative = WholeLifeIndividual


--  EnduringInitiative is subTypeOf WholeLifeIndividual
st-d321c226601262ae-342f74b166156e02 : EnduringInitiative ⊏ₑ WholeLifeIndividual
st-d321c226601262ae-342f74b166156e02 = polySubTypeOf-identity

--  EnduringInitiative is subTypeOf Initiative
st-d321c226601262ae-0ffeec41600be08a : EnduringInitiative ⊏ₑ Initiative
st-d321c226601262ae-0ffeec41600be08a = polySubTypeOf-identity

--  EnduringInitiative is aspectSubTypeOf ModelContainer
st-d321c226601262ae-0eb95dce6855be2e : EnduringInitiative ⊏ₐₑ ModelContainer lzero
st-d321c226601262ae-0eb95dce6855be2e = polySubTypeOf-identity

postulate -- EnduringInitiative is PowerInstanceOf Class of Enduring Initiative
  pi-e52ce8f26b2484c8 : EnduringInitiative ∷ₚₑ ClassOfEnduringInitiative

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Roadmap: 
Set of all Initiative Stages of an Enduring Initiative that, along with coordinating Initiative Milestones, forms its roadmap.
-}
roadmap :  Linkage EnduringInitiative InitiativeStage
roadmap = make_holonymyRelation "Roadmap" "Roadmap"

postulate -- roadmap is subTypeOf temporalHolonymy
  st-29df685860086c52-8c56b07e6b22976a  : roadmap  ⊏⋆ᵣ  temporalHolonymy

-- -------------------------------------------------------------------------------------------- 
{- Packaged Initiative Resource: -}
packagedInitiativeResource : ∀ {u} →  Linkage EnduringInitiative (InitiativeInstrument u)
packagedInitiativeResource = make_nestingRelation "Packaged Initiative Resource" "Packaged Initiative Resource"

postulate -- packagedInitiativeResource is subTypeOf packagedModelBlock
  st-01ce058868597974-3346b0ad687846e9  : ∀ {u} → packagedInitiativeResource {u}  ⊏⋆ᵣ  packagedModelBlock {lzero} {u}

-- -------------------------------------------------------------------------------------------- 
{- Dependent Initiative: -}
dependentInitiative :  Linkage EnduringInitiative EnduringInitiative
dependentInitiative = make_holonymyRelation "Dependent Initiative" "Dependent Initiative"

postulate -- dependentInitiative is subTypeOf importedContainer
  st-5b7a0d6361f5633f-0eb94b9b6854a563  : dependentInitiative  ⊏⋆ᵣ  importedContainer {lzero} {lzero}

-- -------------------------------------------------------------------------------------------- 
{- Sub-Initiative: -}
subInitiative :  Linkage EnduringInitiative EnduringInitiative
subInitiative = make_holonymyRelation "Sub-Initiative" "Sub-Initiative"

postulate -- subInitiative is subTypeOf holonymyRelation
  st-5b7a0ecf61f5650a-f626f77b6ad475d4  : subInitiative  ⊏⋆ᵣ  holonymyRelation
postulate -- subInitiative is subTypeOf scopedModelBlock
  st-5b7a0ecf61f5650a-0eb96a306855c816  : subInitiative  ⊏⋆ᵣ  scopedModelBlock {lzero} {lzero}

-- -------------------------------------------------------------------------------------------- 
{- Goal: 
A Goal is a statement about an Asset Property of  Initiative Subjects of an Enduring Initiative that cannot be obtained within a specified period, but which can be obtained over a longer time period.
-}
-- Aggregate Member : Goal
Goal : PropertyType
Goal = Property



--  Goal is subTypeOf DesiredResult
st-21eda43c689c2ab3-a56ba5d1689c4ba1 : Goal ⊏⋆ₑ DesiredResult
st-21eda43c689c2ab3-a56ba5d1689c4ba1 = polySubTypeOf-identity

-- Membership relation
membershipOfGoal :  Linkage EnduringInitiative Goal
membershipOfGoal = make_upwardNestingRelation "goal membership" "nested goal"

-- Aggregation relation
aggregationOfAssetPropertyGoal :  Linkage Goal AssetProperty
aggregationOfAssetPropertyGoal = make_Relation "AssetProperty aggregation" "aggregated AssetProperty"

{- goal : derived relation obtained by composing
   membershipOfGoal and aggregationOfAssetPropertyGoal
   It directly links an Enduring Initiative to the final aggregated AssetProperty
   hiding the reifying Goal
-}
goal : Linkage EnduringInitiative AssetProperty
goal = membershipOfGoal  ∘  aggregationOfAssetPropertyGoal


