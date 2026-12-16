{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Initiative: 
The powertype of Initiative.

Documentation : https://framework.sysfeat.com/pages/7cb27f9a6b224e89.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.7cb27f9a6b224e89 where -- ========== ClassOfInitiative

open import Agda.Primitive
open import SysFEAT.UpperOntology.155152656b1d49d2 public -- ClassOfAggregateIndividual

ClassOfInitiative : IndividualMetaClass
ClassOfInitiative = ClassOfIndividual


--  ClassOfInitiative is subTypeOf ClassOfAggregateIndividual
st-7cb27f9a6b224e89-155152656b1d49d2 : ClassOfInitiative ⊏ₑ ClassOfAggregateIndividual
st-7cb27f9a6b224e89-155152656b1d49d2 = polySubTypeOf-identity


