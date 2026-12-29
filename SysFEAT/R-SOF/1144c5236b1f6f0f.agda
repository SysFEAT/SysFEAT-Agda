{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Nature Resource MetaClass: 
The Meta-Class of Natural Resource Type.

Documentation : https://framework.sysfeat.com/pages/1144c5236b1f6f0f.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c5236b1f6f0f where -- ========== NatureResourceMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- ResourceAgentMetaClass

NatureResourceMetaClass : ThirdOrderClass
NatureResourceMetaClass = SecondOrderClass


--  NatureResourceMetaClass is subTypeOf ResourceAgentMetaClass
st-1144c5236b1f6f0f-1144c2cf6b1f66db : NatureResourceMetaClass ⊏ₑ ResourceAgentMetaClass
st-1144c5236b1f6f0f-1144c2cf6b1f66db = polySubTypeOf-identity


-- == Relations =======================
