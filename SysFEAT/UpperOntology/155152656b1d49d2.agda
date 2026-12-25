{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Aggregate Individual: 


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
{- Aggregate Holonymy Type: 
An Aggregate Holonymy Type is a reified flavor of Class of Holonymy whereby the referenced Class of Aggregate Individual is aggregated in its parent (whole) Class of Aggregate Individual.Example:1) A Process Step Type is the reification of the composition of a child process in a parent process.
-}
-- Aggregate Member : Aggregate Holonymy Type
AggregateHolonymyType : IndividualMetaClass
AggregateHolonymyType = ClassOfIndividual



--  AggregateHolonymyType is subTypeOf ClassOfIndividual
st-f6e6dfef6b2e77c7-6aa8cbcb65b32971 : AggregateHolonymyType ⊏ₑ ClassOfIndividual
st-f6e6dfef6b2e77c7-6aa8cbcb65b32971 = polySubTypeOf-identity

--  AggregateHolonymyType withAspect UnboundedMember
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 : AggregateHolonymyType ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfAggregateHolonymyType :  Linkage ClassOfAggregateIndividual AggregateHolonymyType
membershipOfAggregateHolonymyType = make_upwardNestingRelation "aggregateHolonymyType membership" "nested aggregateHolonymyType"

-- Aggregation relation
aggregationOfClassOfAggregateIndividualAggregateHolonymyType :  Linkage AggregateHolonymyType ClassOfAggregateIndividual
aggregationOfClassOfAggregateIndividualAggregateHolonymyType = make_Relation "ClassOfAggregateIndividual aggregation" "aggregated ClassOfAggregateIndividual"

{- aggregateHolonymyType : derived relation obtained by composing
   membershipOfAggregateHolonymyType and aggregationOfClassOfAggregateIndividualAggregateHolonymyType
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfAggregateIndividual
   hiding the reifying AggregateHolonymyType
-}
aggregateHolonymyType : Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
aggregateHolonymyType = membershipOfAggregateHolonymyType  ∘  aggregationOfClassOfAggregateIndividualAggregateHolonymyType

postulate -- aggregateHolonymyType is subTypeOf classOfHolonymy
  st-f6e6dfef6b2e77c7-f62600496ad57ec3  : aggregateHolonymyType  ⊏⋆ᵣ  classOfHolonymy


-- -------------------------------------------------------------------------------------------- 
{- Specialized Class of Aggregate Individual: -}
specializedClassOfAggregateIndividual :  Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
specializedClassOfAggregateIndividual = make_subTypeOf "Specialized Class of Aggregate Individual" "Specialized Class of Aggregate Individual"

postulate -- specializedClassOfAggregateIndividual is subTypeOf specializedClassOfIndividual
  st-f6e61d086b295c4f-e429632e66ec72ab  : specializedClassOfAggregateIndividual  ⊏⋆ᵣ  specializedClassOfIndividual
