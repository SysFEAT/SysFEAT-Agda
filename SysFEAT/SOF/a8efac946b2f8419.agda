{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Operating Eco-System MetaClass: 
The MetaClass of Operating Eco-System Types.

Documentation : https://framework.sysfeat.com/pages/a8efac946b2f8419.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.a8efac946b2f8419 where -- ========== OperatingEcoSystemMetaClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.608767a668de7fb6 public -- IndividualMetaClass

OperatingEcoSystemMetaClass : ThirdOrderClass
OperatingEcoSystemMetaClass = SecondOrderClass


--  OperatingEcoSystemMetaClass is subTypeOf IndividualMetaClass
st-a8efac946b2f8419-608767a668de7fb6 : OperatingEcoSystemMetaClass ⊏ₑ IndividualMetaClass
st-a8efac946b2f8419-608767a668de7fb6 = polySubTypeOf-identity


-- == Relations =======================
