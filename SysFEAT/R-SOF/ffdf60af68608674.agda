{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Hardware System Type: 
A Hardware System Type is a type of physical, material Artifact Type engineered to produce and consume physical effects.

Documentation : https://framework.sysfeat.com/pages/ffdf60af68608674.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.ffdf60af68608674 where -- ========== HardwareSystemType

open import Agda.Primitive
open import SysFEAT.R-SOF.ffdf5eb7686083b4 public -- ArtifactType
open import SysFEAT.R-SOF.340f52dc686212f5 public -- PhysicalResourceType
open import SysFEAT.R-SOF.1144c4ac6b1f6d25 public -- HardwareSystemMetaClass

HardwareSystemType : HardwareSystemMetaClass
HardwareSystemType = ArtifactType


--  HardwareSystemType is subTypeOf ArtifactType
st-ffdf60af68608674-ffdf5eb7686083b4 : HardwareSystemType ⊏ₑ ArtifactType
st-ffdf60af68608674-ffdf5eb7686083b4 = polySubTypeOf-identity

--  HardwareSystemType is subTypeOf PhysicalResourceType
st-ffdf60af68608674-340f52dc686212f5 : HardwareSystemType ⊏ₑ PhysicalResourceType
st-ffdf60af68608674-340f52dc686212f5 = polySubTypeOf-identity

postulate -- HardwareSystemType is PowerInstanceOf Hardware System MetaClass
  pi-1144c4c96b1f6dc7 : HardwareSystemType ∷ₚₑ HardwareSystemMetaClass

-- == Relations =======================
