{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Behavior: 
A Conceptual Behavior is a Conceptual Operating Asset that describes any action or reaction of a Conceptual Agent to external or internal circumstances. This includes Value Streams (actions), Conceptual Interaction Scenarios (stories) or Conceptual Service Interfaces.

Documentation : https://framework.sysfeat.com/pages/f97e3119632b25f8.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.f97e3119632b25f8 where -- ========== ConceptualBehavior

open import Agda.Primitive
open import SysFEAT.C-SOF.c8b2238961e5385a public -- ConceptualOperatingAsset
open import SysFEAT.SOF.986cd4ec5ffca3ac public -- BehaviorType

ConceptualBehavior : BehaviorMetaClass
ConceptualBehavior = BehaviorType


--  ConceptualBehavior is subTypeOf ConceptualOperatingAsset
st-f97e3119632b25f8-c8b2238961e5385a : ConceptualBehavior ⊏ₑ ConceptualOperatingAsset
st-f97e3119632b25f8-c8b2238961e5385a = polySubTypeOf-identity

--  ConceptualBehavior is subTypeOf BehaviorType
st-f97e3119632b25f8-986cd4ec5ffca3ac : ConceptualBehavior ⊏ₑ BehaviorType
st-f97e3119632b25f8-986cd4ec5ffca3ac = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Conceptual Participant: -}
-- Aggregate Member : Conceptual Participant
ConceptualParticipant : IndividualMetaClass
ConceptualParticipant = ClassOfIndividual



--  ConceptualParticipant is subTypeOf BehaviorParticipantType
st-6a7098be67875823-e0e86fad65789c43 : ConceptualParticipant ⊏ₑ BehaviorParticipantType
st-6a7098be67875823-e0e86fad65789c43 = polySubTypeOf-identity

--  ConceptualParticipant is subTypeOf OperatingAssetPartType
st-6a7098be67875823-b776b8c668b04b35 : ConceptualParticipant ⊏ₑ OperatingAssetPartType
st-6a7098be67875823-b776b8c668b04b35 = polySubTypeOf-identity

-- Membership relation
membershipOfConceptualParticipant :  Linkage ConceptualBehavior ConceptualParticipant
membershipOfConceptualParticipant = make_upwardNestingRelation "conceptualParticipant membership" "nested conceptualParticipant"

-- Aggregation relation
aggregationOfConceptualOperatingAssetConceptualParticipant :  Linkage ConceptualParticipant ConceptualOperatingAsset
aggregationOfConceptualOperatingAssetConceptualParticipant = make_Relation "ConceptualOperatingAsset aggregation" "aggregated ConceptualOperatingAsset"

{- conceptualParticipant : derived relation obtained by composing
   membershipOfConceptualParticipant and aggregationOfConceptualOperatingAssetConceptualParticipant
   It directly links an Conceptual Behavior to the final aggregated ConceptualOperatingAsset
   hiding the reifying ConceptualParticipant
-}
conceptualParticipant : Linkage ConceptualBehavior ConceptualOperatingAsset
conceptualParticipant = membershipOfConceptualParticipant  ∘  aggregationOfConceptualOperatingAssetConceptualParticipant


