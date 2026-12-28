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
{- Member Class of Individual: 
A Member Class of Individual is a Class of Individual whose instances are Member Individuals: each instance is a spatio-temporal subset of an instance of a part Class of Aggregate Individual that is wholly contained within the spatial extent of an instance of a whole Class of Aggregate Individual over a specific time interval.It is formalized as a Class of Aggregate Individual nested within the whole Class of Aggregate Individual by a Class of Holonymy, realizing the syntactic pattern of Aggregate Member.Example:-  Behavior Participant Type of a Behavior Type.
-}
-- Aggregate Member : Member Class of Individual
MemberClassOfIndividual : IndividualMetaClass
MemberClassOfIndividual = ClassOfIndividual



--  MemberClassOfIndividual is subTypeOf ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 : MemberClassOfIndividual ⊏ₑ ClassOfIndividual
st-e3d08b486b2f343d-6aa8cbcb65b32971 = polySubTypeOf-identity

--  MemberClassOfIndividual is aspectSubTypeOf AggregateMember
st-e3d08b486b2f343d-23d5ddef68514dba : MemberClassOfIndividual ⊏ₐₑ AggregateMember (lsuc( lzero))
st-e3d08b486b2f343d-23d5ddef68514dba = polySubTypeOf-identity

-- Membership relation
membershipOfMemberClassOfIndividual :  Linkage ClassOfAggregateIndividual MemberClassOfIndividual
membershipOfMemberClassOfIndividual = make_upwardNestingRelation "memberClassOfIndividual membership" "nested memberClassOfIndividual"

-- Aggregation relation
aggregationOfClassOfIndividualMemberClassOfIndividual :  Linkage MemberClassOfIndividual ClassOfIndividual
aggregationOfClassOfIndividualMemberClassOfIndividual = make_Relation "ClassOfIndividual aggregation" "aggregated ClassOfIndividual"

{- memberClassOfIndividual : derived relation obtained by composing
   membershipOfMemberClassOfIndividual and aggregationOfClassOfIndividualMemberClassOfIndividual
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfIndividual
   hiding the reifying MemberClassOfIndividual
-}
memberClassOfIndividual : Linkage ClassOfAggregateIndividual ClassOfIndividual
memberClassOfIndividual = membershipOfMemberClassOfIndividual  ∘  aggregationOfClassOfIndividualMemberClassOfIndividual

postulate -- memberClassOfIndividual is subTypeOf classOfHolonymy
  st-e3d08b486b2f343d-f62600496ad57ec3  : memberClassOfIndividual  ⊏⋆ᵣ  classOfHolonymy


-- -------------------------------------------------------------------------------------------- 
{- Unbounded Member Class of Individual: 
An Unbounded Member Class of Individual is a Member Class of Individual whose instances are Unbounded Member Individuals: the spatio-temporal extent of each instance coincides exactly with the spatio-temporal extent of the instance of its whole Class of Aggregate Individual.
-}
-- Aggregate Member : Unbounded Member Class of Individual
UnboundedMemberClassOfIndividual : IndividualMetaClass
UnboundedMemberClassOfIndividual = ClassOfIndividual



--  UnboundedMemberClassOfIndividual is subTypeOf MemberClassOfIndividual
st-f6e6dfef6b2e77c7-e3d08b486b2f343d : UnboundedMemberClassOfIndividual ⊏ₑ MemberClassOfIndividual
st-f6e6dfef6b2e77c7-e3d08b486b2f343d = polySubTypeOf-identity

--  UnboundedMemberClassOfIndividual is aspectSubTypeOf UnboundedMember
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 : UnboundedMemberClassOfIndividual ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-f6e6dfef6b2e77c7-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfUnboundedMemberClassOfIndividual :  Linkage ClassOfAggregateIndividual UnboundedMemberClassOfIndividual
membershipOfUnboundedMemberClassOfIndividual = make_upwardNestingRelation "unboundedMemberClassOfIndividual membership" "nested unboundedMemberClassOfIndividual"

-- Aggregation relation
aggregationOfClassOfAggregateIndividualUnboundedMemberClassOfIndividual :  Linkage UnboundedMemberClassOfIndividual ClassOfAggregateIndividual
aggregationOfClassOfAggregateIndividualUnboundedMemberClassOfIndividual = make_Relation "ClassOfAggregateIndividual aggregation" "aggregated ClassOfAggregateIndividual"

{- unboundedMemberClassOfIndividual : derived relation obtained by composing
   membershipOfUnboundedMemberClassOfIndividual and aggregationOfClassOfAggregateIndividualUnboundedMemberClassOfIndividual
   It directly links an Class of Aggregate Individual to the final aggregated ClassOfAggregateIndividual
   hiding the reifying UnboundedMemberClassOfIndividual
-}
unboundedMemberClassOfIndividual : Linkage ClassOfAggregateIndividual ClassOfAggregateIndividual
unboundedMemberClassOfIndividual = membershipOfUnboundedMemberClassOfIndividual  ∘  aggregationOfClassOfAggregateIndividualUnboundedMemberClassOfIndividual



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

