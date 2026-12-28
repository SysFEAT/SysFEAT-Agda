{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Individual: 
A Class of Individual is a First Order Class of Entitys that exist in space and time. It is the powertype of  Individual.Class of Individuals are represented as dark orange boxes (see the Meta-Model Legend) .Examples:. A type of building such as a skycraper.. A type of person such as a philosopher.. A type of activity such as a volcanic eruption.- Birth,- Death,

Documentation : https://framework.sysfeat.com/pages/6aa8cbcb65b32971.htm

External references:
  ISO 15926 - ClassOfIndividual: https://15926.blog/topics/data-model/index.htm#ClassOfIndividual
  OMG - SBVR - General Concept: https://www.omg.org/spec/SBVR/1.5/PDF#page=59
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.6aa8cbcb65b32971 where -- ========== ClassOfIndividual

open import Agda.Primitive
open import SysFEAT.UpperOntology.8d1fa46c6ae82899 public -- ConceptClass
open import SysFEAT.UpperOntology.c463c6106aa23c35 public -- FirstOrderClass
open import SysFEAT.UpperOntology.608767a668de7fb6 public -- IndividualMetaClass
open import SysFEAT.UpperOntology.746ac18368905aa2 public -- Property

ClassOfIndividual : IndividualMetaClass
ClassOfIndividual = FirstOrderClass


--  ClassOfIndividual is aspectSubTypeOf ConceptClass
st-6aa8cbcb65b32971-8d1fa46c6ae82899 : ClassOfIndividual ⊏ₐₑ ConceptClass lzero
st-6aa8cbcb65b32971-8d1fa46c6ae82899 = polySubTypeOf-identity

--  ClassOfIndividual is subTypeOf FirstOrderClass
st-6aa8cbcb65b32971-c463c6106aa23c35 : ClassOfIndividual ⊏ₑ FirstOrderClass
st-6aa8cbcb65b32971-c463c6106aa23c35 = polySubTypeOf-identity

postulate -- ClassOfIndividual is PowerInstanceOf Individual MetaClass
  pi-12fe19dc68ed0dfe : ClassOfIndividual ∷ₚₑ IndividualMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Qualifying Property: 
A SubTypeOfEntity from a Class of Bounded Individual to a Property that asserts all members of the Class of Bounded Individual  have  the Property.
-}
qualifyingProperty :  Linkage ClassOfIndividual Property
qualifyingProperty = make_subTypeOf "Qualification" "Qualifying Property"

postulate -- qualifyingProperty is subTypeOf subTypeOfEntity
  st-16621f9a689131e0-8336837268e9448b  : qualifyingProperty  ⊏⋆ᵣ  subTypeOfEntity {lzero}

-- -------------------------------------------------------------------------------------------- 
{- Specialized Class of Individual: 
Specialization relationship between Class of Individual.
-}
specializedClassOfIndividual :  Linkage ClassOfIndividual ClassOfIndividual
specializedClassOfIndividual = make_subTypeOf "Specialized Class of Individual" "Specialized Class of Individual"

postulate -- specializedClassOfIndividual is subTypeOf subTypeOfEntity
  st-e429632e66ec72ab-8336837268e9448b  : specializedClassOfIndividual  ⊏⋆ᵣ  subTypeOfEntity {lzero}
