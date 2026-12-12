{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Operational Transformation: 
An Operational Transformation is an Initiative that creates or transform, and maintain Operating Asset Types, based on a Capability Maps functional scope.Its Goal is to deliver new or improved Capabilitys, with measurable qualitative properties, to well identified beneficiary stakholders. 

Documentation : https://framework.sysfeat.com/pages/299e882b68488d2c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.299e882b68488d2c where -- ========== OperationalTransformation

open import Agda.Primitive
open import SysFEAT.SOF.d321c226601262ae public -- EnduringInitiative
open import SysFEAT.SOF.515c13db68953887 public -- Capability
open import SysFEAT.SOF.c721cde56afd55b8 public -- CapabilityMap
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock

OperationalTransformation : WholeLifeClass
OperationalTransformation = WholeLifeIndividual


--  OperationalTransformation is subTypeOf EnduringInitiative
st-299e882b68488d2c-d321c226601262ae : OperationalTransformation ⊏ₑ EnduringInitiative
st-299e882b68488d2c-d321c226601262ae = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Exhibited Capability: -}
-- Aggregate Member : Exhibited Capability
ExhibitedCapability : PropertyType
ExhibitedCapability = Property



--  ExhibitedCapability is subTypeOf AggregateQualification
st-d94f25806b1cac15-b83e30bc696f51e5 : ExhibitedCapability ⊏ₑ AggregateQualification
st-d94f25806b1cac15-b83e30bc696f51e5 = polySubTypeOf-identity

-- Membership relation
membership :  Linkage OperationalTransformation ExhibitedCapability
membership = make_upwardNestingRelation "exhibitedCapability membership" "nested exhibitedCapability"

-- Aggregation relation
d94F25816B1CAC62 :  Linkage ExhibitedCapability Capability
d94F25816B1CAC62 = make_Relation "Capability aggregation" "aggregated Capability"

{- exhibitedCapability : derived relation obtained by composing
   membership and d94F25816B1CAC62
   It directly links an Operational Transformation to the final aggregated Capability
   hiding the reifying ExhibitedCapability
-}
exhibitedCapability : Linkage OperationalTransformation Capability
exhibitedCapability = membership  ∘  d94F25816B1CAC62



-- -------------------------------------------------------------------------------------------- 
{- Functional Scope: -}
functionalScope : ∀ {u} →  Linkage OperationalTransformation (CapabilityMap u)
functionalScope = make_Relation "Functional Scope" "Functional Scope"


-- -------------------------------------------------------------------------------------------- 
{- Subject Operating Asset: -}
-- Aggregate Member : Subject Operating Asset
SubjectOperatingAsset : ∀ (u : Level) → ClassOfHolonymy (lsuc(lsuc u))
SubjectOperatingAsset u = HolonymyRelation (lsuc (lsuc  u))



--  SubjectOperatingAsset is subTypeOf InitiativeSubject
st-26cb447b69611509-0f642fd06859b0d5 : ∀ {u v} → SubjectOperatingAsset u ⊏⋆ₑ InitiativeSubject v
st-26cb447b69611509-0f642fd06859b0d5 = trivialPolySubTypeOfEntity

-- Membership relation
membershipOfSubjectOperatingAsset : ∀ {u} →  Linkage OperationalTransformation (SubjectOperatingAsset u)
membershipOfSubjectOperatingAsset = make_upwardNestingRelation "subjectOperatingAsset membership" "nested subjectOperatingAsset"

-- Aggregation relation
aggregationOfAssetBlockSubjectOperatingAsset : ∀ {u v} →  Linkage (SubjectOperatingAsset u) (AssetBlock v)
aggregationOfAssetBlockSubjectOperatingAsset = make_Relation "AssetBlock aggregation" "aggregated AssetBlock"

{- subjectOperatingAsset : derived relation obtained by composing
   membershipOfSubjectOperatingAsset and aggregationOfAssetBlockSubjectOperatingAsset
   It directly links an Operational Transformation to the final aggregated AssetBlock
   hiding the reifying SubjectOperatingAsset
-}
subjectOperatingAsset : ∀ {u w} → Linkage OperationalTransformation (AssetBlock w)
subjectOperatingAsset {u} {w}  = membershipOfSubjectOperatingAsset {u}   ∘  aggregationOfAssetBlockSubjectOperatingAsset {w} 


