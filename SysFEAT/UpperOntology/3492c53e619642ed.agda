{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Bounded Individual: 
A Class of Bounded Individual is a Class of Individual which denotes Bounded Individuals that have a proper life cycle, bounded by Temporal Bounding Types.Class of Bounded Individual is the powertype of  Bounded Individual. It means that all sub-types of Bounded Individual are instances of Class of Bounded Individual.Examples:- Car, - Application,- A Process Type (Action Process Type) such as the registration process used at the Oackland digital hospital during the COVID-19 pandemic.Counterexamples:- Project is not a Class of Bounded Individual because its instances have a spatio-temporal extent. Project is a subtype of Bounded Individual.- Capability is not a Class of Bounded Individual. It is a Property.

Documentation : https://framework.sysfeat.com/pages/3492c53e619642ed.htm

External references:
  OMG - UML - EncapsulatedClassifier: https://www.omg.org/spec/UML/2.5.1/PDF#page=231
  SysFEAT -Semantic.pdf: ../resources/framework/SysFEAT-ModelingFramework-02-Semantic.pdf
  Martin Fowler - Aggregate: https://martinfowler.com/bliki/DDD_Aggregate.html
  OMG - KerML - Class: https://www.omg.org/spec/KerML/1.0/PDF#page=67
  OMG - KerML - Structure: https://www.omg.org/spec/KerML/1.0/PDF#page=68
  ISO 15926 - ClassOfArrangedIndividual: https://15926.blog/topics/data-model/index.htm#ClassOfArrangedIndividual
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.3492c53e619642ed where -- ========== ClassOfBoundedIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.8cfa941b6852781f public -- BoundedAggregate
open import SysFEAT.UpperOntology.155152656b1d49d2 public -- ClassOfAggregateIndividual
open import SysFEAT.UpperOntology.9429979a66823f90 public -- TemporalBoundingType
open import SysFEAT.UpperOntology.60876d5c68de82f2 public -- BoundedIndividualMetaClass

ClassOfBoundedIndividual : BoundedIndividualMetaClass
ClassOfBoundedIndividual = ClassOfAggregateIndividual


--  ClassOfBoundedIndividual is aspectSubTypeOf BoundedAggregate
st-3492c53e619642ed-8cfa941b6852781f : ClassOfBoundedIndividual ⊏ₐₑ BoundedAggregate (lsuc( lzero))
st-3492c53e619642ed-8cfa941b6852781f = polySubTypeOf-identity

--  ClassOfBoundedIndividual is subTypeOf ClassOfAggregateIndividual
st-3492c53e619642ed-155152656b1d49d2 : ClassOfBoundedIndividual ⊏ₑ ClassOfAggregateIndividual
st-3492c53e619642ed-155152656b1d49d2 = polySubTypeOf-identity

postulate -- ClassOfBoundedIndividual is PowerInstanceOf Bounded Individual MetaClass
  pi-328b393a66e32434 : ClassOfBoundedIndividual ∷ₚₑ BoundedIndividualMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Temporal Ordering Type: -}
-- Aggregate Member : Temporal Ordering Type
TemporalOrderingType : IndividualMetaClass
TemporalOrderingType = ClassOfIndividual



--  TemporalOrderingType is subTypeOf ClassOfIndividual
st-2557481f6758a91a-6aa8cbcb65b32971 : TemporalOrderingType ⊏ₑ ClassOfIndividual
st-2557481f6758a91a-6aa8cbcb65b32971 = polySubTypeOf-identity

--  TemporalOrderingType is aspectSubTypeOf OrderingConnector
st-2557481f6758a91a-478a4a4468565425 : TemporalOrderingType ⊏ₐₑ OrderingConnector (lsuc( lzero))
st-2557481f6758a91a-478a4a4468565425 = polySubTypeOf-identity

-- Membership relation
membershipOfTemporalOrderingType :  Linkage ClassOfBoundedIndividual TemporalOrderingType
membershipOfTemporalOrderingType = make_upwardNestingRelation "temporalOrderingType membership" "nested temporalOrderingType"

-- Aggregation relation
aggregationOfTemporalBoundingTypeTemporalOrderingType :  Linkage TemporalOrderingType TemporalBoundingType
aggregationOfTemporalBoundingTypeTemporalOrderingType = make_Relation "TemporalBoundingType aggregation" "aggregated TemporalBoundingType"

{- temporalOrderingType : derived relation obtained by composing
   membershipOfTemporalOrderingType and aggregationOfTemporalBoundingTypeTemporalOrderingType
   It directly links an Class of Bounded Individual to the final aggregated TemporalBoundingType
   hiding the reifying TemporalOrderingType
-}
temporalOrderingType : Linkage ClassOfBoundedIndividual TemporalBoundingType
temporalOrderingType = membershipOfTemporalOrderingType  ∘  aggregationOfTemporalBoundingTypeTemporalOrderingType



-- -------------------------------------------------------------------------------------------- 
{- Bounded Member Class of Individual: 
A Bounded Member Class of Individual is a Member Class of Individual whose instances are Bounded Member Individuals: the spatio-temporal extent of each instance coincides exactly with that of the instance of its part Class of Bounded Individual.The spatio-temporal extent of each instance of the whole Class of Bounded Individual encompasses at least the mereological sum of the instances of its Bounded Member Class of Individual, as connected by the Temporal Ordering Type of the whole.Example:- A Process Step Type is the reification of the composition of a child process in a parent process.- An Agent Type Part  is the reification of the composition of a child Agent Type in a parent Agent Type.
-}
-- Aggregate Member : Bounded Member Class of Individual
BoundedMemberClassOfIndividual : IndividualMetaClass
BoundedMemberClassOfIndividual = ClassOfIndividual



--  BoundedMemberClassOfIndividual is subTypeOf MemberClassOfIndividual
st-c2f2c83b66ea4d78-e3d08b486b2f343d : BoundedMemberClassOfIndividual ⊏ₑ MemberClassOfIndividual
st-c2f2c83b66ea4d78-e3d08b486b2f343d = polySubTypeOf-identity

--  BoundedMemberClassOfIndividual is aspectSubTypeOf BoundedMember
st-c2f2c83b66ea4d78-0eb999956855e070 : BoundedMemberClassOfIndividual ⊏ₐₑ BoundedMember (lsuc( lzero))
st-c2f2c83b66ea4d78-0eb999956855e070 = polySubTypeOf-identity

-- Membership relation
membershipOfBoundedMemberClassOfIndividual :  Linkage ClassOfBoundedIndividual BoundedMemberClassOfIndividual
membershipOfBoundedMemberClassOfIndividual = make_upwardNestingRelation "boundedMemberClassOfIndividual membership" "nested boundedMemberClassOfIndividual"

-- Aggregation relation
aggregationOfClassOfBoundedIndividualBoundedMemberClassOfIndividual :  Linkage BoundedMemberClassOfIndividual ClassOfBoundedIndividual
aggregationOfClassOfBoundedIndividualBoundedMemberClassOfIndividual = make_Relation "ClassOfBoundedIndividual aggregation" "aggregated ClassOfBoundedIndividual"

{- boundedMemberClassOfIndividual : derived relation obtained by composing
   membershipOfBoundedMemberClassOfIndividual and aggregationOfClassOfBoundedIndividualBoundedMemberClassOfIndividual
   It directly links an Class of Bounded Individual to the final aggregated ClassOfBoundedIndividual
   hiding the reifying BoundedMemberClassOfIndividual
-}
boundedMemberClassOfIndividual : Linkage ClassOfBoundedIndividual ClassOfBoundedIndividual
boundedMemberClassOfIndividual = membershipOfBoundedMemberClassOfIndividual  ∘  aggregationOfClassOfBoundedIndividualBoundedMemberClassOfIndividual



-- -------------------------------------------------------------------------------------------- 
{- Specialized Class of Bounded Individual: -}
specializedClassOfBoundedIndividual :  Linkage ClassOfBoundedIndividual ClassOfBoundedIndividual
specializedClassOfBoundedIndividual = make_subTypeOf "Specialized Class of Bounded Individual" "Specialized Class of Bounded Individual"

postulate -- specializedClassOfBoundedIndividual is subTypeOf specializedClassOfAggregateIndividual
  st-e53a627766e4b4cd-f6e61d086b295c4f  : specializedClassOfBoundedIndividual  ⊏⋆ᵣ  specializedClassOfAggregateIndividual
