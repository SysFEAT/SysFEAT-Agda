{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Aggregate Individual: 
A Class of Aggregate Individual is a Class of Individual which as an internal structure.

Documentation : https://framework.sysfeat.com/pages/155152656b1d49d2.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.155152656b1d49d2 where -- ========== ClassOfAggregateIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d56d9868525869 public -- AggregateEntityBlock
open import SysFEAT.UpperOntology.6aa8cbcb65b32971 public -- ClassOfIndividual
open import SysFEAT.UpperOntology.746ac18368905aa2 public -- Property

ClassOfAggregateIndividual : IndividualMetaClass
ClassOfAggregateIndividual = ClassOfIndividual


--  ClassOfAggregateIndividual withAspect AggregateEntityBlock
st-155152656b1d49d2-23d56d9868525869 : ClassOfAggregateIndividual ⊏ₐₑ AggregateEntityBlock (lsuc( lzero))
st-155152656b1d49d2-23d56d9868525869 = polySubTypeOf-identity

--  ClassOfAggregateIndividual is subTypeOf ClassOfIndividual
st-155152656b1d49d2-6aa8cbcb65b32971 : ClassOfAggregateIndividual ⊏ₑ ClassOfIndividual
st-155152656b1d49d2-6aa8cbcb65b32971 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Aggregate Holonymy Type: 
An Aggregate Holonymy Type is a reified flavor of Class of Holonymy whereby the referenced Class of Individual is aggregated in its parent (whole) Class of Aggregate Individual.Example:1) An  Information Relation is the reification of the composition of a child Information Entity in a parent Information Entity.
-}
-- Aggregate Member : Aggregate Holonymy Type
AggregateHolonymyType : IndividualMetaClass
AggregateHolonymyType = ClassOfIndividual



--  AggregateHolonymyType is subTypeOf ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 : AggregateHolonymyType ⊏ₑ ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 = polySubTypeOf-identity

--  AggregateHolonymyType withAspect BlockMember
st-e3d08b486b2f343d-fb660d4b68699ec2 : AggregateHolonymyType ⊏ₐₑ BlockMember (lsuc( lzero))
st-e3d08b486b2f343d-fb660d4b68699ec2 = polySubTypeOf-identity

-- Membership relation
membershipOfAggregateHolonymyType :  Linkage ClassOfAggregateIndividual AggregateHolonymyType
membershipOfAggregateHolonymyType = make_upwardNestingRelation "aggregateHolonymyType membership" "nested aggregateHolonymyType"

-- Aggregation relation
aggregationOfClassOfIndividualAggregateHolonymyType :  Linkage AggregateHolonymyType ClassOfIndividual
aggregationOfClassOfIndividualAggregateHolonymyType = make_Relation "ClassOfIndividual aggregation" "aggregated ClassOfIndividual"

{- aggregateHolonymyType : derived relation obtained by composing
   membershipOfAggregateHolonymyType and aggregationOfClassOfIndividualAggregateHolonymyType
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfIndividual
   hiding the reifying AggregateHolonymyType
-}
aggregateHolonymyType : Linkage ClassOfAggregateIndividual ClassOfIndividual
aggregateHolonymyType = membershipOfAggregateHolonymyType  ∘  aggregationOfClassOfIndividualAggregateHolonymyType

postulate -- aggregateHolonymyType is subTypeOf classOfHolonymy
  st-e3d08b486b2f343d-f62600496ad57ec3  : aggregateHolonymyType  ⊏⋆ᵣ  classOfHolonymy


-- -------------------------------------------------------------------------------------------- 
{- Aggregate Qualification: 
An Aggregate Qualification is a Qualifying Property that is refied as an Unbounded Member of a Class of Bounded Individual.Example:. The enforcement of a rule in a process (Rule Enforcement) is a refied Qualifying Property.
-}
-- Aggregate Member : Aggregate Qualification
AggregateQualification : PropertyType
AggregateQualification = Property



--  AggregateQualification withAspect UnboundedMember
st-b83e30bc696f51e5-8cfaf71a6852b042 : AggregateQualification ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-b83e30bc696f51e5-8cfaf71a6852b042 = polySubTypeOf-identity

--  AggregateQualification is subTypeOf Property
st-b83e30bc696f51e5-746ac18368905aa2 : AggregateQualification ⊏ₑ Property
st-b83e30bc696f51e5-746ac18368905aa2 = polySubTypeOf-identity

-- Membership relation
membershipOfAggregateQualification :  Linkage ClassOfAggregateIndividual AggregateQualification
membershipOfAggregateQualification = make_upwardNestingRelation "aggregateQualification membership" "nested aggregateQualification"

-- Aggregation relation
aggregationOfPropertyAggregateQualification :  Linkage AggregateQualification Property
aggregationOfPropertyAggregateQualification = make_Relation "Property aggregation" "aggregated Property"

{- aggregateQualification : derived relation obtained by composing
   membershipOfAggregateQualification and aggregationOfPropertyAggregateQualification
   It directly links an Class of Aggregate Individual to the final aggregated Property
   hiding the reifying AggregateQualification
-}
aggregateQualification : Linkage ClassOfAggregateIndividual Property
aggregateQualification = membershipOfAggregateQualification  ∘  aggregationOfPropertyAggregateQualification

postulate -- aggregateQualification is subTypeOf subTypeOfEntity
  st-b83e30bc696f51e5-8336837268e9448b  : aggregateQualification  ⊏⋆ᵣ  subTypeOfEntity {lzero}


-- -------------------------------------------------------------------------------------------- 
{- Specialized Class of Aggregate Individual: -}
specializedClassOfAggregateIndividual :  Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
specializedClassOfAggregateIndividual = make_subTypeOf "Specialized Class of Aggregate Individual" "Specialized Class of Aggregate Individual"

postulate -- specializedClassOfAggregateIndividual is subTypeOf specializedClassOfIndividual
  st-f6e61d086b295c4f-e429632e66ec72ab  : specializedClassOfAggregateIndividual  ⊏⋆ᵣ  specializedClassOfIndividual

-- -------------------------------------------------------------------------------------------- 
{- Unbounded Holonymy Type: 
An Unbounded Holonymy Type is a reified flavor of Class of Holonymy whereby the referenced Class of Aggregate Individual is aggregated in its parent (whole) Class of Aggregate Individual.Example:1) An  Information Relation is the reification of the composition of a child Information Entity in a parent Information Entity.
-}
-- Aggregate Member : Unbounded Holonymy Type
UnboundedHolonymyType : IndividualMetaClass
UnboundedHolonymyType = ClassOfIndividual



--  UnboundedHolonymyType is subTypeOf AggregateHolonymyType
st-f6e6dfef6b2e77c7-e3d08b486b2f343d : UnboundedHolonymyType ⊏ₑ AggregateHolonymyType
st-f6e6dfef6b2e77c7-e3d08b486b2f343d = polySubTypeOf-identity

--  UnboundedHolonymyType withAspect UnboundedMember
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 : UnboundedHolonymyType ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfUnboundedHolonymyType :  Linkage ClassOfAggregateIndividual UnboundedHolonymyType
membershipOfUnboundedHolonymyType = make_upwardNestingRelation "unboundedHolonymyType membership" "nested unboundedHolonymyType"

-- Aggregation relation
aggregationOfClassOfAggregateIndividualUnboundedHolonymyType :  Linkage UnboundedHolonymyType ClassOfAggregateIndividual
aggregationOfClassOfAggregateIndividualUnboundedHolonymyType = make_Relation "ClassOfAggregateIndividual aggregation" "aggregated ClassOfAggregateIndividual"

{- unboundedHolonymyType : derived relation obtained by composing
   membershipOfUnboundedHolonymyType and aggregationOfClassOfAggregateIndividualUnboundedHolonymyType
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfAggregateIndividual
   hiding the reifying UnboundedHolonymyType
-}
unboundedHolonymyType : Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
unboundedHolonymyType = membershipOfUnboundedHolonymyType  ∘  aggregationOfClassOfAggregateIndividualUnboundedHolonymyType

postulate -- unboundedHolonymyType is subTypeOf classOfHolonymy
  st-f6e6dfef6b2e77c7-f62600496ad57ec3  : unboundedHolonymyType  ⊏⋆ᵣ  classOfHolonymy

