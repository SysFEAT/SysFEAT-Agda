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


--  ClassOfAggregateIndividual is aspectSubTypeOf AggregateEntityBlock
st-155152656b1d49d2-23d56d9868525869 : ClassOfAggregateIndividual ⊏ₐₑ AggregateEntityBlock (lsuc( lzero))
st-155152656b1d49d2-23d56d9868525869 = polySubTypeOf-identity

--  ClassOfAggregateIndividual is subTypeOf ClassOfIndividual
st-155152656b1d49d2-6aa8cbcb65b32971 : ClassOfAggregateIndividual ⊏ₑ ClassOfIndividual
st-155152656b1d49d2-6aa8cbcb65b32971 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Class of Individual Part: 
A Class of Individual Part is a Class of Individual whose instances are Individual Parts: each instance is a spatio-temporal subset of an instance of a part Class of Aggregate Individual that is wholly contained within the spatial extent of an instance of a whole Class of Aggregate Individual over a specific time interval.It is formalized as a Class of Aggregate Individual nested within the whole Class of Aggregate Individual by a Class of Holonymy, realizing the syntactic pattern of Aggregate Member.Example:-  Behavior Participant Type of a Behavior Type.
-}
-- Aggregate Member : Class of Individual Part
ClassOfIndividualPart : IndividualMetaClass
ClassOfIndividualPart = ClassOfIndividual



--  ClassOfIndividualPart is subTypeOf ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 : ClassOfIndividualPart ⊏ₑ ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 = polySubTypeOf-identity

--  ClassOfIndividualPart is aspectSubTypeOf AggregateMember
st-e3d08b486b2f343d-23d5ddef68514dba : ClassOfIndividualPart ⊏ₐₑ AggregateMember (lsuc( lzero))
st-e3d08b486b2f343d-23d5ddef68514dba = polySubTypeOf-identity

-- Membership relation
membershipOfClassOfIndividualPart :  Linkage ClassOfAggregateIndividual ClassOfIndividualPart
membershipOfClassOfIndividualPart = make_upwardNestingRelation "classOfIndividualPart membership" "nested classOfIndividualPart"

-- Aggregation relation
aggregationOfClassOfIndividualClassOfIndividualPart :  Linkage ClassOfIndividualPart ClassOfIndividual
aggregationOfClassOfIndividualClassOfIndividualPart = make_Relation "ClassOfIndividual aggregation" "aggregated ClassOfIndividual"

{- classOfIndividualPart : derived relation obtained by composing
   membershipOfClassOfIndividualPart and aggregationOfClassOfIndividualClassOfIndividualPart
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfIndividual
   hiding the reifying ClassOfIndividualPart
-}
classOfIndividualPart : Linkage ClassOfAggregateIndividual ClassOfIndividual
classOfIndividualPart = membershipOfClassOfIndividualPart  ∘  aggregationOfClassOfIndividualClassOfIndividualPart

postulate -- classOfIndividualPart is subTypeOf classOfHolonymy
  st-e3d08b486b2f343d-f62600496ad57ec3  : classOfIndividualPart  ⊏⋆ᵣ  classOfHolonymy


-- -------------------------------------------------------------------------------------------- 
{- Class of Unbounded Individual Part: 
An Class of Unbounded Individual Part is a Class of Individual Part whose instances are Unbounded Individual Parts: the spatio-temporal extent of each instance coincides exactly with the spatio-temporal extent of the instance of its whole Class of Aggregate Individual.Example:- Behavior Participant Type of a Behavior Type.
-}
-- Aggregate Member : Class of Unbounded Individual Part
ClassOfUnboundedIndividualPart : IndividualMetaClass
ClassOfUnboundedIndividualPart = ClassOfIndividual



--  ClassOfUnboundedIndividualPart is subTypeOf ClassOfIndividualPart
st-f6e6dfef6b2e77c7-e3d08b486b2f343d : ClassOfUnboundedIndividualPart ⊏ₑ ClassOfIndividualPart
st-f6e6dfef6b2e77c7-e3d08b486b2f343d = polySubTypeOf-identity

--  ClassOfUnboundedIndividualPart is aspectSubTypeOf UnboundedMember
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 : ClassOfUnboundedIndividualPart ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfClassOfUnboundedIndividualPart :  Linkage ClassOfAggregateIndividual ClassOfUnboundedIndividualPart
membershipOfClassOfUnboundedIndividualPart = make_upwardNestingRelation "classOfUnboundedIndividualPart membership" "nested classOfUnboundedIndividualPart"

-- Aggregation relation
aggregationOfClassOfAggregateIndividualClassOfUnboundedIndividualPart :  Linkage ClassOfUnboundedIndividualPart ClassOfAggregateIndividual
aggregationOfClassOfAggregateIndividualClassOfUnboundedIndividualPart = make_Relation "ClassOfAggregateIndividual aggregation" "aggregated ClassOfAggregateIndividual"

{- classOfUnboundedIndividualPart : derived relation obtained by composing
   membershipOfClassOfUnboundedIndividualPart and aggregationOfClassOfAggregateIndividualClassOfUnboundedIndividualPart
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfAggregateIndividual
   hiding the reifying ClassOfUnboundedIndividualPart
-}
classOfUnboundedIndividualPart : Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
classOfUnboundedIndividualPart = membershipOfClassOfUnboundedIndividualPart  ∘  aggregationOfClassOfAggregateIndividualClassOfUnboundedIndividualPart



-- -------------------------------------------------------------------------------------------- 
{- Specialized Class of Aggregate Individual: -}
specializedClassOfAggregateIndividual :  Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
specializedClassOfAggregateIndividual = make_subTypeOf "Specialized Class of Aggregate Individual" "Specialized Class of Aggregate Individual"

postulate -- specializedClassOfAggregateIndividual is subTypeOf specializedClassOfIndividual
  st-f6e61d086b295c4f-e429632e66ec72ab  : specializedClassOfAggregateIndividual  ⊏⋆ᵣ  specializedClassOfIndividual

-- -------------------------------------------------------------------------------------------- 
{- Aggregate Qualification: 
An Aggregate Qualification is a Qualifying Property that is refied as an Unbounded Member of a Class of Bounded Individual.Example:. The enforcement of a rule in a process (Rule Enforcement) is a refied Qualifying Property.
-}
-- Aggregate Member : Aggregate Qualification
AggregateQualification : PropertyType
AggregateQualification = Property



--  AggregateQualification is aspectSubTypeOf UnboundedMember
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

