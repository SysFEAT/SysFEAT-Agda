{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Governing Team: 
A Governing Team consists of a collection of individuals and resources, including personnel and committees, assembled to effectively oversee the management of an Enduring Initiative.

Documentation : https://framework.sysfeat.com/pages/ff0501b65b253fdd.htm

External references:
  WordNet - Governing Body: https://en-word.net/ili/i80056
  ISO 37000 - 3.4.4 Governing Body: https://www.iso.org/obp/ui/#iso:std:iso:37000:ed-1:v1:en
  OpenGroup - TOGAF - Definitions - Governance: https://pubs.opengroup.org/togaf-standard/introduction/chap04.html#tag_04_48
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.ff0501b65b253fdd where -- ========== GoverningTeam

open import Agda.Primitive
open import SysFEAT.SOF.0f641043685975c9 public -- GovernanceBuildingBlock
open import SysFEAT.SOF.c7dad03f5ae92ae9 public -- PurposefulAgent
open import SysFEAT.SOF.0f64116a68597a27 public -- GovernanceContainer
open import SysFEAT.UpperOntology.342f74b166156e02 public -- WholeLifeIndividual
open import SysFEAT.SOF.0ffeec41600be08a public -- Initiative
open import SysFEAT.SOF.f4be37465ee1cba6 public -- Audit
open import SysFEAT.SOF.2cc9717155263b89 public -- GovernanceCommittee
open import SysFEAT.SOF.1737b50b5fe27cba public -- GovernanceEvent
open import SysFEAT.SOF.173706265fe3f332 public -- MeasurementInstrument

GoverningTeam : WholeLifeClass
GoverningTeam = WholeLifeIndividual


--  GoverningTeam is aspectSubTypeOf GovernanceBuildingBlock
st-ff0501b65b253fdd-0f641043685975c9 : GoverningTeam ⊏ₐₑ GovernanceBuildingBlock lzero
st-ff0501b65b253fdd-0f641043685975c9 = polySubTypeOf-identity

--  GoverningTeam is subTypeOf PurposefulAgent
st-ff0501b65b253fdd-c7dad03f5ae92ae9 : GoverningTeam ⊏ₑ PurposefulAgent
st-ff0501b65b253fdd-c7dad03f5ae92ae9 = polySubTypeOf-identity

--  GoverningTeam is aspectSubTypeOf GovernanceContainer
st-ff0501b65b253fdd-0f64116a68597a27 : GoverningTeam ⊏ₐₑ GovernanceContainer lzero
st-ff0501b65b253fdd-0f64116a68597a27 = polySubTypeOf-identity

--  GoverningTeam is subTypeOf WholeLifeIndividual
st-ff0501b65b253fdd-342f74b166156e02 : GoverningTeam ⊏ₑ WholeLifeIndividual
st-ff0501b65b253fdd-342f74b166156e02 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Sub-Team: -}
subTeam :  Linkage GoverningTeam GoverningTeam
subTeam = make_holonymyRelation "Sub-Team" "Sub-Team"

postulate -- subTeam is subTypeOf nestingRelation
  st-ac98b16e60a38cbc-02a506a968540333  : subTeam  ⊏⋆ᵣ  nestingRelation {lzero} {lzero}
postulate -- subTeam is subTypeOf holonymyRelation
  st-ac98b16e60a38cbc-f626f77b6ad475d4  : subTeam  ⊏⋆ᵣ  holonymyRelation

-- -------------------------------------------------------------------------------------------- 
{- Governed Initiative: -}
governedInitiative :  Linkage GoverningTeam Initiative
governedInitiative = make_holonymyRelation "Governed Initiative" "Governed Initiative"

postulate -- governedInitiative is subTypeOf referenceHolonymy
  st-18a81ed15eeb5d60-9653a95669701e02  : governedInitiative  ⊏⋆ᵣ  referenceHolonymy
postulate -- governedInitiative is subTypeOf existentialDependency
  st-18a81ed15eeb5d60-cbfce7da685358e9  : governedInitiative  ⊏⋆ᵣ  existentialDependency {lzero} {lzero}

-- -------------------------------------------------------------------------------------------- 
{- Packaged Team Activity: -}
packagedTeamActivity :  Linkage GoverningTeam Audit
packagedTeamActivity = make_nestingRelation "Packaged Team Activity" "Packaged Team Activity"


-- -------------------------------------------------------------------------------------------- 
{- Team Committee: -}
teamCommittee :  Linkage GoverningTeam GovernanceCommittee
teamCommittee = make_holonymyRelation "Team Committee" "Team Committee"

postulate -- teamCommittee is subTypeOf referenceHolonymy
  st-b0d7b34f5ea02f2c-9653a95669701e02  : teamCommittee  ⊏⋆ᵣ  referenceHolonymy

-- -------------------------------------------------------------------------------------------- 
{- Packaged Team Event: -}
packagedTeamEvent :  Linkage GoverningTeam GovernanceEvent
packagedTeamEvent = make_nestingRelation "Packaged Team Event" "Packaged Team Event"

postulate -- packagedTeamEvent is subTypeOf packagedGovernanceBlock
  st-9c94c1ad695f3777-0f6410c668597695  : packagedTeamEvent  ⊏⋆ᵣ  packagedGovernanceBlock {lzero} {lzero}

-- -------------------------------------------------------------------------------------------- 
{- Recorded Measure: -}
recordedMeasure :  Linkage GoverningTeam MeasurementInstrument
recordedMeasure = make_holonymyRelation "Recorded Measure" "Recorded Measure"

postulate -- recordedMeasure is subTypeOf packagedGovernanceBlock
  st-3d9074d55ffcf128-0f6410c668597695  : recordedMeasure  ⊏⋆ᵣ  packagedGovernanceBlock {lzero} {lzero}
