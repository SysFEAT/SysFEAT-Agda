{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Class of Initiative Stage: 
The powertype of Initiative Stage.

Documentation : https://framework.sysfeat.com/pages/e52ce92c6b24852c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.e52ce92c6b24852c where -- ========== ClassOfInitiativeStage

open import Agda.Primitive
open import SysFEAT.UpperOntology.342f43ae66156429 public -- StateClass

ClassOfInitiativeStage : BoundedIndividualMetaClass
ClassOfInitiativeStage = ClassOfBoundedIndividual


--  ClassOfInitiativeStage is subTypeOf StateClass
st-e52ce92c6b24852c-342f43ae66156429 : ClassOfInitiativeStage ⊏ₑ StateClass
st-e52ce92c6b24852c-342f43ae66156429 = polySubTypeOf-identity


-- == Relations =======================
