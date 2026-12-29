{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Capability MetaClass: 
The Meta-Class of Capabilitys.

Documentation : https://framework.sysfeat.com/pages/114418a56b1f3b6c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.114418a56b1f3b6c where -- ========== CapabilityMetaClass

open import Agda.Primitive
open import SysFEAT.SOF.83f88fd567406e53 public -- AssetPropertyType

CapabilityMetaClass : ThirdOrderClass
CapabilityMetaClass = SecondOrderClass


--  CapabilityMetaClass is subTypeOf AssetPropertyType
st-114418a56b1f3b6c-83f88fd567406e53 : CapabilityMetaClass ⊏ₑ AssetPropertyType
st-114418a56b1f3b6c-83f88fd567406e53 = polySubTypeOf-identity


-- == Relations =======================
