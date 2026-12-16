{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Whole Life Individual: 
A Whole Life Individual is a Bounded Individual that is not the temporal slice of any other Bounded Individual. A Whole Life Individual includes its past and future.Examples:. The Eiffel tower (31st March 1889 - ...).. William Shakespeare (23 April 1564 - 23 April 1616).. Confucius (685-758).. Mount Vesuvius eruption (Aug. 24-25, A.D. 79).. Oackland digital hospital (1994 - ...).. The execution of the registration process at the Oackland digital hospital, by John Smith, on 17 March 2020.

Documentation : https://framework.sysfeat.com/pages/342f74b166156e02.htm

External references:
  ISO 15926 - WholeLifeIndividual: https://15926.blog/topics/data-model/index.htm#WholeLifeIndividual
  OMG - KerML - Life: https://www.omg.org/spec/KerML/1.0/PDF#page=292
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.342f74b166156e02 where -- ========== WholeLifeIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.28f07b2354be0d69 public -- BoundedIndividual
open import SysFEAT.UpperOntology.00ae5d3b667038fc public -- WholeLifeClass
open import SysFEAT.UpperOntology.29cd2db0661546c4 public -- IndividualState

WholeLifeIndividual : WholeLifeClass
WholeLifeIndividual = BoundedIndividual


--  WholeLifeIndividual is subTypeOf BoundedIndividual
st-342f74b166156e02-28f07b2354be0d69 : WholeLifeIndividual ⊏ₑ BoundedIndividual
st-342f74b166156e02-28f07b2354be0d69 = polySubTypeOf-identity

postulate -- WholeLifeIndividual is PowerInstanceOf Whole Life Class
  pi-12b0239266e931e9 : WholeLifeIndividual ∷ₚₑ WholeLifeClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Temporal Holonymy: 
Temporal Holonymy is a non-reified Holonymy Relation where the composed Individual State is referenced (Reference Relation) as a temporal part  of the source Bounded Individual.
-}
temporalHolonymy :  Linkage WholeLifeIndividual IndividualState
temporalHolonymy = make_holonymyRelation "Temporal Holonymy" "Temporal Holonymy"

postulate -- temporalHolonymy is subTypeOf holonymyRelation
  st-8c56b07e6b22976a-f626f77b6ad475d4  : temporalHolonymy  ⊏⋆ᵣ  holonymyRelation
