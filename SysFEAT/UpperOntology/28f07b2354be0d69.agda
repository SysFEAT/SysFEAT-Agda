{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Bounded Individual: 
Bounded Individuals are Aggregate Individuals which have a life cycle, bounded by Temporal Boundings. Because of its composite nature, Bounded Individual is an aspect sub-type of Bounded Aggregate.Examples:. The Eiffel tower (31st March 1889 - ...).. William Shakespeare in its Early Theatrical Career (1592-1600).. Confucius (685-758).. Mount Vesuvius eruption (Aug. 24-25, A.D. 79).. Oackland digital hospital after its renovation (2022 - ...). The execution of the registration process at the Oackland digital hospital, by John Smith, on 17 March 2022.

Documentation : https://framework.sysfeat.com/pages/28f07b2354be0d69.htm

External references:
  ISO 15926 - ArrangedIndividual: https://15926.blog/topics/data-model/index.htm#ArrangedIndividual
  DDD - Aggregate: https://www.dddcommunity.org/library/vernon_2011
  OMG - UML - EncapsulatedClassifier: https://www.omg.org/spec/UML/2.5.1/PDF#page=231
  SysFEAT -Semantic.pdf: ../resources/framework/SysFEAT-ModelingFramework-02-Semantic.pdf
  Martin Fowler - Aggregate: https://martinfowler.com/bliki/DDD_Aggregate.html
  W3C - OWL - Individual: https://www.w3.org/TR/owl-ref/#Individual
  OMG - KerML - Occurrence: https://www.omg.org/spec/KerML/1.0/PDF#page=316
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.28f07b2354be0d69 where -- ========== BoundedIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.8cfa941b6852781f public -- BoundedAggregate
open import SysFEAT.UpperOntology.155154906b1d4c2c public -- AggregateIndividual
open import SysFEAT.UpperOntology.3492c53e619642ed public -- ClassOfBoundedIndividual
open import SysFEAT.UpperOntology.267b6a126675a0b9 public -- TemporalBounding

BoundedIndividual : ClassOfBoundedIndividual
BoundedIndividual = AggregateIndividual


--  BoundedIndividual is aspectSubTypeOf BoundedAggregate
st-28f07b2354be0d69-8cfa941b6852781f : BoundedIndividual ⊏ₐₑ BoundedAggregate lzero
st-28f07b2354be0d69-8cfa941b6852781f = polySubTypeOf-identity

--  BoundedIndividual is subTypeOf AggregateIndividual
st-28f07b2354be0d69-155154906b1d4c2c : BoundedIndividual ⊏ₑ AggregateIndividual
st-28f07b2354be0d69-155154906b1d4c2c = polySubTypeOf-identity

postulate -- BoundedIndividual is PowerInstanceOf Class of Bounded Individual
  pi-96a19b6566e85713 : BoundedIndividual ∷ₚₑ ClassOfBoundedIndividual

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Bounded Member Individual: 
A Bounded Member Individual is a Member Individual whose spatio-temporal extent coincides exactly with that of its part Bounded Individual.The spatio-temporal extent of the whole Bounded Individual encompasses at least the mereological sum of its Bounded Member Individuals, as connected by its Temporal Ordering.Example:- Step of a process.- Part of an agent.
-}
-- Aggregate Member : Bounded Member Individual
BoundedMemberIndividual : BoundedMemberClassOfIndividual
BoundedMemberIndividual = MemberIndividual



--  BoundedMemberIndividual is subTypeOf MemberIndividual
st-c2f2c9a166ea50e2-1e2541236b325825 : BoundedMemberIndividual ⊏ₑ MemberIndividual
st-c2f2c9a166ea50e2-1e2541236b325825 = polySubTypeOf-identity

--  BoundedMemberIndividual is aspectSubTypeOf BoundedMember
st-c2f2c9a166ea50e2-0eb999956855e070 : BoundedMemberIndividual ⊏ₐₑ BoundedMember lzero
st-c2f2c9a166ea50e2-0eb999956855e070 = polySubTypeOf-identity

-- Membership relation
membershipOfBoundedMemberIndividual :  Linkage BoundedIndividual BoundedMemberIndividual
membershipOfBoundedMemberIndividual = make_upwardNestingRelation "boundedMemberIndividual membership" "nested boundedMemberIndividual"

-- Aggregation relation
aggregationOfBoundedIndividualBoundedMemberIndividual :  Linkage BoundedMemberIndividual BoundedIndividual
aggregationOfBoundedIndividualBoundedMemberIndividual = make_Relation "BoundedIndividual aggregation" "aggregated BoundedIndividual"

{- boundedMemberIndividual : derived relation obtained by composing
   membershipOfBoundedMemberIndividual and aggregationOfBoundedIndividualBoundedMemberIndividual
   It directly links an Bounded Individual to the final aggregated BoundedIndividual
   hiding the reifying BoundedMemberIndividual
-}
boundedMemberIndividual : Linkage BoundedIndividual BoundedIndividual
boundedMemberIndividual = membershipOfBoundedMemberIndividual  ∘  aggregationOfBoundedIndividualBoundedMemberIndividual



-- -------------------------------------------------------------------------------------------- 
{- Temporal Ordering: -}
-- Aggregate Member : Temporal Ordering
TemporalOrdering : TemporalOrderingType
TemporalOrdering = Individual



--  TemporalOrdering is subTypeOf Individual
st-255744cb6758a69e-4df9512266826e23 : TemporalOrdering ⊏ₑ Individual
st-255744cb6758a69e-4df9512266826e23 = polySubTypeOf-identity

--  TemporalOrdering is aspectSubTypeOf OrderingConnector
st-255744cb6758a69e-478a4a4468565425 : TemporalOrdering ⊏ₐₑ OrderingConnector lzero
st-255744cb6758a69e-478a4a4468565425 = polySubTypeOf-identity

-- Membership relation
membershipOfTemporalOrdering :  Linkage BoundedIndividual TemporalOrdering
membershipOfTemporalOrdering = make_upwardNestingRelation "temporalOrdering membership" "nested temporalOrdering"

-- Aggregation relation
aggregationOfTemporalBoundingTemporalOrdering :  Linkage TemporalOrdering TemporalBounding
aggregationOfTemporalBoundingTemporalOrdering = make_Relation "TemporalBounding aggregation" "aggregated TemporalBounding"

{- temporalOrdering : derived relation obtained by composing
   membershipOfTemporalOrdering and aggregationOfTemporalBoundingTemporalOrdering
   It directly links an Bounded Individual to the final aggregated TemporalBounding
   hiding the reifying TemporalOrdering
-}
temporalOrdering : Linkage BoundedIndividual TemporalBounding
temporalOrdering = membershipOfTemporalOrdering  ∘  aggregationOfTemporalBoundingTemporalOrdering


