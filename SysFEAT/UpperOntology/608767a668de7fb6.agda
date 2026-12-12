{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual MetaClass: 
A Individual MetaClass is a Concept MetaClass that classifies Class of Individuals.Individual MetaClass is the powertype of Class of Individual.

Documentation : https://framework.sysfeat.com/pages/608767a668de7fb6.htm

External references:
  ISO 15926 - ClassOfClassOfIndividual: https://15926.blog/topics/data-model/index.htm#ClassOfClassOfIndividual
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.608767a668de7fb6 where -- ========== IndividualMetaClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.f88216e76af71a76 public -- ConceptMetaClass
open import SysFEAT.UpperOntology.a599a7e46aa370fb public -- SecondOrderClass

IndividualMetaClass : ThirdOrderClass
IndividualMetaClass = SecondOrderClass


--  IndividualMetaClass is subTypeOf SecondOrderClass
st-608767a668de7fb6-a599a7e46aa370fb : IndividualMetaClass ⊏ₑ SecondOrderClass
st-608767a668de7fb6-a599a7e46aa370fb = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Super Class of Class of Individual: -}
superClassOfClassOfIndividual :  Linkage IndividualMetaClass IndividualMetaClass
superClassOfClassOfIndividual = make_subTypeOf "Super Class of Class of Individual" "Super Class of Class of Individual"

postulate -- superClassOfClassOfIndividual is subTypeOf subTypeOfEntity
  st-60876c6168de81be-8336837268e9448b  : superClassOfClassOfIndividual  ⊏⋆ᵣ  subTypeOfEntity {lsuc(lzero)}
