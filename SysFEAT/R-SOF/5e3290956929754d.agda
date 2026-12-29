{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Elementary Data Property: 
A Elementary Data Property is a Data Property that is a leaf Data Property.

Documentation : https://framework.sysfeat.com/pages/5e3290956929754d.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.5e3290956929754d where -- ========== ElementaryDataProperty

open import Agda.Primitive
open import SysFEAT.R-SOF.8f1c991068ca8a23 public -- DataProperty

ElementaryDataProperty : IndividualMetaClass
ElementaryDataProperty = ClassOfIndividual


--  ElementaryDataProperty is subTypeOf DataProperty
st-5e3290956929754d-8f1c991068ca8a23 : ElementaryDataProperty ⊏ₑ DataProperty
st-5e3290956929754d-8f1c991068ca8a23 = polySubTypeOf-identity


-- == Relations =======================
