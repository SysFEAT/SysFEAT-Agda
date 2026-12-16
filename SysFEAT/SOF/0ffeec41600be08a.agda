{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Initiative: 
An Initiative is any piece of work that is undertaken or attempted under the responsibility of a Steering Authority.Initiatives range from single project to long term initiatives (Enduring Initiative) such as Enterprises.Initiatives are sychronized over time using Initiative Milestones.

Documentation : https://framework.sysfeat.com/pages/0ffeec41600be08a.htm

External references:
  Merriam Webster - Undertaking: https://www.merriam-webster.com/dictionary/undertaking
  Wordnet - Undertaking: https://en-word.net/ili/i39587
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.0ffeec41600be08a where -- ========== Initiative

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5aa4868513f43 public -- BlockCollection
open import SysFEAT.SOF.01ce05f9685979d8 public -- InitiativeBlock
open import SysFEAT.UpperOntology.28f07b2354be0d69 public -- BoundedIndividual
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty
open import SysFEAT.SOF.7cb27f9a6b224e89 public -- ClassOfInitiative
open import SysFEAT.SOF.c7dad03f5ae92ae9 public -- ResponsibleHumanEntity
open import SysFEAT.R-SOF.fe1c250d678803b6 public -- IndividualResourceBehavior

Initiative : ClassOfInitiative
Initiative = BoundedIndividual


--  Initiative withAspect BlockCollection
st-0ffeec41600be08a-23d5aa4868513f43 : Initiative ⊏ₐₑ BlockCollection lzero
st-0ffeec41600be08a-23d5aa4868513f43 = polySubTypeOf-identity

--  Initiative withAspect InitiativeBlock
st-0ffeec41600be08a-01ce05f9685979d8 : Initiative ⊏ₐₑ InitiativeBlock lzero
st-0ffeec41600be08a-01ce05f9685979d8 = polySubTypeOf-identity

--  Initiative is subTypeOf BoundedIndividual
st-0ffeec41600be08a-28f07b2354be0d69 : Initiative ⊏ₑ BoundedIndividual
st-0ffeec41600be08a-28f07b2354be0d69 = polySubTypeOf-identity

postulate -- Initiative is PowerInstanceOf Class of Initiative
  pi-7cb27fb76b224f41 : Initiative ∷ₚₑ ClassOfInitiative

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Initiative Subject: 
Set of Asset Blocks that are the subject of changes undertaken by an Initiative.
-}
-- Aggregate Member : Initiative Subject
InitiativeSubject : ∀ (u : Level) → ClassOfMixedOrderEntity u
InitiativeSubject u = MixedOrderEntity u



--  InitiativeSubject is subTypeOf UnboundedMember
st-0f642fd06859b0d5-8cfaf71a6852b042 : ∀ {u v} → InitiativeSubject u ⊏⋆ₑ UnboundedMember v
st-0f642fd06859b0d5-8cfaf71a6852b042 = trivialPolySubTypeOfEntity

--  InitiativeSubject is subTypeOf MixedOrderEntity
st-0f642fd06859b0d5-6ef572f868f1366f : ∀ {u v} → InitiativeSubject u ⊏⋆ₑ MixedOrderEntity v
st-0f642fd06859b0d5-6ef572f868f1366f = trivialPolySubTypeOfEntity

-- Membership relation
membershipOfInitiativeSubject : ∀ {u} →  Linkage Initiative (InitiativeSubject u)
membershipOfInitiativeSubject = make_upwardNestingRelation "initiativeSubject membership" "nested initiativeSubject"

-- Aggregation relation
aggregationOfAssetBlockInitiativeSubject : ∀ {u v} →  Linkage (InitiativeSubject u) (AssetBlock v)
aggregationOfAssetBlockInitiativeSubject = make_Relation "AssetBlock aggregation" "aggregated AssetBlock"

{- initiativeSubject : derived relation obtained by composing
   membershipOfInitiativeSubject and aggregationOfAssetBlockInitiativeSubject
   It directly links an Initiative to the final aggregated AssetBlock
   hiding the reifying InitiativeSubject
-}
initiativeSubject : ∀ {w} → Linkage Initiative (AssetBlock w)
initiativeSubject {w}  = membershipOfInitiativeSubject  ∘  aggregationOfAssetBlockInitiativeSubject {w} 



-- -------------------------------------------------------------------------------------------- 
{- Desired Result: -}
-- Aggregate Member : Desired Result
DesiredResult : AssetPropertyType
DesiredResult = AssetProperty



--  DesiredResult withAspect UnboundedMember
st-a56ba5d1689c4ba1-8cfaf71a6852b042 : DesiredResult ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-a56ba5d1689c4ba1-8cfaf71a6852b042 = polySubTypeOf-identity

--  DesiredResult is subTypeOf AssetProperty
st-a56ba5d1689c4ba1-515c6a856893324e : DesiredResult ⊏ₑ AssetProperty
st-a56ba5d1689c4ba1-515c6a856893324e = polySubTypeOf-identity

-- Membership relation
membershipOfDesiredResult :  Linkage Initiative DesiredResult
membershipOfDesiredResult = make_upwardNestingRelation "desiredResult membership" "nested desiredResult"

-- Aggregation relation
aggregationOfAssetPropertyDesiredResult :  Linkage DesiredResult AssetProperty
aggregationOfAssetPropertyDesiredResult = make_Relation "AssetProperty aggregation" "aggregated AssetProperty"

{- desiredResult : derived relation obtained by composing
   membershipOfDesiredResult and aggregationOfAssetPropertyDesiredResult
   It directly links an Initiative to the final aggregated AssetProperty
   hiding the reifying DesiredResult
-}
desiredResult : Linkage Initiative AssetProperty
desiredResult = membershipOfDesiredResult  ∘  aggregationOfAssetPropertyDesiredResult

postulate -- desiredResult is subTypeOf qualifyingAssetProperty
  st-a56ba5d1689c4ba1-190c414968965640  : desiredResult  ⊏⋆ᵣ  qualifyingAssetProperty


-- -------------------------------------------------------------------------------------------- 
{- Steering Authority: -}
steeringAuthority :  Linkage Initiative ResponsibleHumanEntity
steeringAuthority = make_holonymyRelation "Steering Authority" "Steering Authority"

postulate -- steeringAuthority is subTypeOf referenceHolonymy
  st-b2f2d64d5f47e364-9653a95669701e02  : steeringAuthority  ⊏⋆ᵣ  referenceHolonymy

-- -------------------------------------------------------------------------------------------- 
{- Course of Action: 
A plan recognized by an enterprise as being essential to achieving its goals - i.e. a strategic specification of what the enterprise does. In other words, a Course of Action channels efforts towards Desired Results.Business Capabilities might be required by an Enterprise to conduct its Courses of Action.
-}
-- Aggregate Member : Course of Action
CourseOfAction : AggregateHolonymyType
CourseOfAction = AggregateHolonymy



--  CourseOfAction is subTypeOf AggregateHolonymy
st-a56baa0c689c4e7a-c2f2c9a166ea50e2 : CourseOfAction ⊏ₑ AggregateHolonymy
st-a56baa0c689c4e7a-c2f2c9a166ea50e2 = polySubTypeOf-identity

-- Membership relation
membershipOfCourseOfAction :  Linkage Initiative CourseOfAction
membershipOfCourseOfAction = make_upwardNestingRelation "courseOfAction membership" "nested courseOfAction"

-- Aggregation relation
aggregationOfIndividualResourceBehaviorCourseOfAction :  Linkage CourseOfAction IndividualResourceBehavior
aggregationOfIndividualResourceBehaviorCourseOfAction = make_Relation "IndividualResourceBehavior aggregation" "aggregated IndividualResourceBehavior"

{- courseOfAction : derived relation obtained by composing
   membershipOfCourseOfAction and aggregationOfIndividualResourceBehaviorCourseOfAction
   It directly links an Initiative to the final aggregated IndividualResourceBehavior
   hiding the reifying CourseOfAction
-}
courseOfAction : Linkage Initiative IndividualResourceBehavior
courseOfAction = membershipOfCourseOfAction  ∘  aggregationOfIndividualResourceBehaviorCourseOfAction


