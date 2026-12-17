{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Software System MetaClass: 
The Meta-Class of Software System Type.

Documentation : https://framework.sysfeat.com/pages/1144c4106b1f6b20.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c4106b1f6b20 where -- ========== SOftwareSystemMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c3ac6b1f69ee public -- ArtifactMetaClass

SOftwareSystemMetaClass : ThirdOrderClass
SOftwareSystemMetaClass = SecondOrderClass


--  SOftwareSystemMetaClass is subTypeOf ArtifactMetaClass
st-1144c4106b1f6b20-1144c3ac6b1f69ee : SOftwareSystemMetaClass ⊏ₑ ArtifactMetaClass
st-1144c4106b1f6b20-1144c3ac6b1f69ee = polySubTypeOf-identity


-- == Relations =======================
