{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Hardware System MetaClass: 
The Meta-Class of Hardware System Type.

Documentation : https://framework.sysfeat.com/pages/1144c4ac6b1f6d25.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c4ac6b1f6d25 where -- ========== HardwareSystemMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c3ac6b1f69ee public -- ArtifactMetaClass

HardwareSystemMetaClass : ThirdOrderClass
HardwareSystemMetaClass = SecondOrderClass


--  HardwareSystemMetaClass is subTypeOf ArtifactMetaClass
st-1144c4ac6b1f6d25-1144c3ac6b1f69ee : HardwareSystemMetaClass ⊏ₑ ArtifactMetaClass
st-1144c4ac6b1f6d25-1144c3ac6b1f69ee = polySubTypeOf-identity


-- == Relations =======================
