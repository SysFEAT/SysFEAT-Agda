{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Interaction Scenario: 
As part of the Conceptual Operating Model, a Conceptual Interaction Scenario is a story that frames how the components of a Conceptual Agent interacts to achieve Conceptual Outcome Events.This includes:1) A course of events represented by Business Object Flows depicting the steps towards the delivery of expected Conceptual Outcome Events.2) Conceptual Agents who participate to the story.

Documentation : https://framework.sysfeat.com/pages/f97e3146632b266e.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.f97e3146632b266e where -- ========== ConceptualInteractionScenario

open import Agda.Primitive
open import SysFEAT.C-SOF.f97e3119632b25f8 public -- ConceptualBehavior
open import SysFEAT.SOF.333f35ee5dde0c8c public -- InteractionProcessType
open import SysFEAT.C-SOF.c8b2238961e5385a public -- ConceptualOperatingAsset

ConceptualInteractionScenario : BehaviorMetaClass
ConceptualInteractionScenario = BehaviorType


--  ConceptualInteractionScenario is subTypeOf ConceptualBehavior
st-f97e3146632b266e-f97e3119632b25f8 : ConceptualInteractionScenario ⊏ₑ ConceptualBehavior
st-f97e3146632b266e-f97e3119632b25f8 = polySubTypeOf-identity

--  ConceptualInteractionScenario is subTypeOf InteractionProcessType
st-f97e3146632b266e-333f35ee5dde0c8c : ConceptualInteractionScenario ⊏ₑ InteractionProcessType
st-f97e3146632b266e-333f35ee5dde0c8c = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Business Function Participant: -}
-- Aggregate Member : Business Function Participant
BusinessFunctionParticipant : IndividualMetaClass
BusinessFunctionParticipant = ClassOfIndividual



--  BusinessFunctionParticipant is subTypeOf ConceptualParticipant
st-f97e4064632b354d-6a7098be67875823 : BusinessFunctionParticipant ⊏ₑ ConceptualParticipant
st-f97e4064632b354d-6a7098be67875823 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessFunctionParticipant :  Linkage ConceptualInteractionScenario BusinessFunctionParticipant
membershipOfBusinessFunctionParticipant = make_upwardNestingRelation "businessFunctionParticipant membership" "nested businessFunctionParticipant"

-- Aggregation relation
aggregationOfConceptualOperatingAssetBusinessFunctionParticipant :  Linkage BusinessFunctionParticipant ConceptualOperatingAsset
aggregationOfConceptualOperatingAssetBusinessFunctionParticipant = make_Relation "ConceptualOperatingAsset aggregation" "aggregated ConceptualOperatingAsset"

{- businessFunctionParticipant : derived relation obtained by composing
   membershipOfBusinessFunctionParticipant and aggregationOfConceptualOperatingAssetBusinessFunctionParticipant
   It directly links an Conceptual Interaction Scenario to the final aggregated ConceptualOperatingAsset
   hiding the reifying BusinessFunctionParticipant
-}
businessFunctionParticipant : Linkage ConceptualInteractionScenario ConceptualOperatingAsset
businessFunctionParticipant = membershipOfBusinessFunctionParticipant  ∘  aggregationOfConceptualOperatingAssetBusinessFunctionParticipant


