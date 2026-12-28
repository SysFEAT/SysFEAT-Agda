{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Aggregate Individual: 
An Aggregate Individual is an Individual which has an internal structure.Because of its composite nature, Aggregate Individual is an aspect-sub-type of Aggregate Entity Block.

Documentation : https://framework.sysfeat.com/pages/155154906b1d4c2c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.155154906b1d4c2c where -- ========== AggregateIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d56d9868525869 public -- AggregateEntityBlock
open import SysFEAT.UpperOntology.4df9512266826e23 public -- Individual
open import SysFEAT.UpperOntology.155152656b1d49d2 public -- ClassOfAggregateIndividual
open import SysFEAT.UpperOntology.746ac18368905aa2 public -- Property

AggregateIndividual : ClassOfAggregateIndividual
AggregateIndividual = Individual


--  AggregateIndividual is aspectSubTypeOf AggregateEntityBlock
st-155154906b1d4c2c-23d56d9868525869 : AggregateIndividual ⊏ₐₑ AggregateEntityBlock lzero
st-155154906b1d4c2c-23d56d9868525869 = polySubTypeOf-identity

--  AggregateIndividual is subTypeOf Individual
st-155154906b1d4c2c-4df9512266826e23 : AggregateIndividual ⊏ₑ Individual
st-155154906b1d4c2c-4df9512266826e23 = polySubTypeOf-identity

postulate -- AggregateIndividual is PowerInstanceOf Class of Aggregate Individual
  pi-155156726b1d4dd2 : AggregateIndividual ∷ₚₑ ClassOfAggregateIndividual

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Member Individual: 
A Member Individual is a spatio-temporal subset of a part Aggregate Individual that is made wholly contained within the spatial extent of a whole Aggregate Individual over a specific time interval.It is formalized as an Individual nested within the whole Aggregate Individual by a Holonymy Relation, realizing the syntactic pattern of Aggregate Member.Example:- Sub element of a data structure (Unbounded Member Individual).- Step of a process (Bounded Member Individual).
-}
-- Aggregate Member : Member Individual
MemberIndividual : ClassOfIndividual
MemberIndividual = Individual



--  MemberIndividual is subTypeOf Individual
st-1e2541236b325825-4df9512266826e23 : MemberIndividual ⊏ₑ Individual
st-1e2541236b325825-4df9512266826e23 = polySubTypeOf-identity

--  MemberIndividual is aspectSubTypeOf AggregateMember
st-1e2541236b325825-23d5ddef68514dba : MemberIndividual ⊏ₐₑ AggregateMember lzero
st-1e2541236b325825-23d5ddef68514dba = polySubTypeOf-identity

-- Membership relation
membershipOfMemberIndividual :  Linkage AggregateIndividual MemberIndividual
membershipOfMemberIndividual = make_upwardNestingRelation "memberIndividual membership" "nested memberIndividual"

-- Aggregation relation
aggregationOfAggregateIndividualMemberIndividual :  Linkage MemberIndividual AggregateIndividual
aggregationOfAggregateIndividualMemberIndividual = make_Relation "AggregateIndividual aggregation" "aggregated AggregateIndividual"

{- memberIndividual : derived relation obtained by composing
   membershipOfMemberIndividual and aggregationOfAggregateIndividualMemberIndividual
   It directly links an Aggregate Individual to the final aggregated AggregateIndividual
   hiding the reifying MemberIndividual
-}
memberIndividual : Linkage AggregateIndividual AggregateIndividual
memberIndividual = membershipOfMemberIndividual  ∘  aggregationOfAggregateIndividualMemberIndividual

postulate -- memberIndividual is subTypeOf holonymyRelation
  st-1e2541236b325825-f626f77b6ad475d4  : memberIndividual  ⊏⋆ᵣ  holonymyRelation


-- -------------------------------------------------------------------------------------------- 
{- Unbounded Member Individual: 
An Unbounded Member Individual is a Member Individual that is spatio-temporally co-extensive with its whole Aggregate Individual.It is formalized as an Individual nested within the whole Aggregate Individual by a Holonymy Relation, realizing the syntactic pattern of Unbounded Member.Example:- Sub element of a data structure.- Individual Participant of an Individual Behavior.
-}
-- Aggregate Member : Unbounded Member Individual
UnboundedMemberIndividual : ClassOfIndividual
UnboundedMemberIndividual = Individual



--  UnboundedMemberIndividual is subTypeOf MemberIndividual
st-1e2543046b325b19-1e2541236b325825 : UnboundedMemberIndividual ⊏ₑ MemberIndividual
st-1e2543046b325b19-1e2541236b325825 = polySubTypeOf-identity

--  UnboundedMemberIndividual is aspectSubTypeOf UnboundedMember
st-1e2543046b325b19-8cfaf71a6852b042 : UnboundedMemberIndividual ⊏ₐₑ UnboundedMember lzero
st-1e2543046b325b19-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfUnboundedMemberIndividual :  Linkage AggregateIndividual UnboundedMemberIndividual
membershipOfUnboundedMemberIndividual = make_upwardNestingRelation "unboundedMemberIndividual membership" "nested unboundedMemberIndividual"

-- Aggregation relation
aggregationOfAggregateIndividualUnboundedMemberIndividual :  Linkage UnboundedMemberIndividual AggregateIndividual
aggregationOfAggregateIndividualUnboundedMemberIndividual = make_Relation "AggregateIndividual aggregation" "aggregated AggregateIndividual"

{- unboundedMemberIndividual : derived relation obtained by composing
   membershipOfUnboundedMemberIndividual and aggregationOfAggregateIndividualUnboundedMemberIndividual
   It directly links an Aggregate Individual to the final aggregated AggregateIndividual
   hiding the reifying UnboundedMemberIndividual
-}
unboundedMemberIndividual : Linkage AggregateIndividual AggregateIndividual
unboundedMemberIndividual = membershipOfUnboundedMemberIndividual  ∘  aggregationOfAggregateIndividualUnboundedMemberIndividual



-- -------------------------------------------------------------------------------------------- 
{- Reference Holonymy: 
Reference Holonymy is a non-reified Holonymy Relation where the composed Aggregate Individual is referenced (Reference Relation) as a part of the source Aggregate Individual.
-}
referenceHolonymy :  Linkage AggregateIndividual AggregateIndividual
referenceHolonymy = make_holonymyRelation "Reference Holonymy" "Reference Holonymy"

postulate -- referenceHolonymy is subTypeOf holonymyRelation
  st-9653a95669701e02-f626f77b6ad475d4  : referenceHolonymy  ⊏⋆ᵣ  holonymyRelation

-- -------------------------------------------------------------------------------------------- 
{- Aggregated Property of Individual: 
Locality of a Property within an Aggregate Individual.
-}
-- Aggregate Member : Aggregated Property of Individual
AggregatedPropertyOfIndividual : PropertyType
AggregatedPropertyOfIndividual = Property



--  AggregatedPropertyOfIndividual is subTypeOf Property
st-8c569b806b227b25-746ac18368905aa2 : AggregatedPropertyOfIndividual ⊏ₑ Property
st-8c569b806b227b25-746ac18368905aa2 = polySubTypeOf-identity

--  AggregatedPropertyOfIndividual is aspectSubTypeOf UnboundedMember
st-8c569b806b227b25-8cfaf71a6852b042 : AggregatedPropertyOfIndividual ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-8c569b806b227b25-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfAggregatedPropertyOfIndividual :  Linkage AggregateIndividual AggregatedPropertyOfIndividual
membershipOfAggregatedPropertyOfIndividual = make_upwardNestingRelation "aggregatedPropertyOfIndividual membership" "nested aggregatedPropertyOfIndividual"

-- Aggregation relation
aggregationOfPropertyAggregatedPropertyOfIndividual :  Linkage AggregatedPropertyOfIndividual Property
aggregationOfPropertyAggregatedPropertyOfIndividual = make_Relation "Property aggregation" "aggregated Property"

{- aggregatedPropertyOfIndividual : derived relation obtained by composing
   membershipOfAggregatedPropertyOfIndividual and aggregationOfPropertyAggregatedPropertyOfIndividual
   It directly links an Aggregate Individual to the final aggregated Property
   hiding the reifying AggregatedPropertyOfIndividual
-}
aggregatedPropertyOfIndividual : Linkage AggregateIndividual Property
aggregatedPropertyOfIndividual = membershipOfAggregatedPropertyOfIndividual  ∘  aggregationOfPropertyAggregatedPropertyOfIndividual

postulate -- aggregatedPropertyOfIndividual is subTypeOf instanceOfEntity
  st-8c569b806b227b25-34a453a068f7a3ef  : aggregatedPropertyOfIndividual  ⊏⋆ᵣ  instanceOfEntity {lsuc(lzero)} {lsuc(lzero)}

