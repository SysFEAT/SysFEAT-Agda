{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Aggregate Individual: 
An Aggregate Individual is an Individual which has an internal structure.

Documentation : https://framework.sysfeat.com/pages/155154906b1d4c2c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.155154906b1d4c2c where -- ========== AggregateIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d56d9868525869 public -- AggregateEntityBlock
open import SysFEAT.UpperOntology.4df9512266826e23 public -- Individual
open import SysFEAT.UpperOntology.746ac18368905aa2 public -- Property
open import SysFEAT.UpperOntology.155152656b1d49d2 public -- ClassOfAggregateIndividual

AggregateIndividual : ClassOfAggregateIndividual
AggregateIndividual = Individual


--  AggregateIndividual withAspect AggregateEntityBlock
st-155154906b1d4c2c-23d56d9868525869 : AggregateIndividual ⊏ₐₑ AggregateEntityBlock lzero
st-155154906b1d4c2c-23d56d9868525869 = polySubTypeOf-identity

--  AggregateIndividual is subTypeOf Individual
st-155154906b1d4c2c-4df9512266826e23 : AggregateIndividual ⊏ₑ Individual
st-155154906b1d4c2c-4df9512266826e23 = polySubTypeOf-identity

postulate -- AggregateIndividual is PowerInstanceOf Class of Aggregate Individual
  pi-155156726b1d4dd2 : AggregateIndividual ∷ₚₑ ClassOfAggregateIndividual

-- == Relations =======================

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

--  AggregatedPropertyOfIndividual withAspect UnboundedMember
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


-- -------------------------------------------------------------------------------------------- 
{- Reference Holonymy: 
Reference Holonymy is a non-reified Holonymy Relation where the composed Aggregate Individual is referenced (Reference Relation) as a part of the source Aggregate Individual.
-}
referenceHolonymy :  Linkage AggregateIndividual AggregateIndividual
referenceHolonymy = make_holonymyRelation "Reference Holonymy" "Reference Holonymy"

postulate -- referenceHolonymy is subTypeOf holonymyRelation
  st-9653a95669701e02-f626f77b6ad475d4  : referenceHolonymy  ⊏⋆ᵣ  holonymyRelation
