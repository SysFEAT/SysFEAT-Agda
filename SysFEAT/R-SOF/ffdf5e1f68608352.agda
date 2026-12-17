{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Software System Type: 
A Software System Type is an intangible, logic-based Artifact Type,  designed to perform tasks, process information, or enable control. It refers to code, data structure, or digital instructions and requires a computational medium for storage and execution.

Documentation : https://framework.sysfeat.com/pages/ffdf5e1f68608352.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.ffdf5e1f68608352 where -- ========== SOftwareSystemType

open import Agda.Primitive
open import SysFEAT.R-SOF.ffdf5eb7686083b4 public -- ArtifactType
open import SysFEAT.R-SOF.c80afd2f6784305d public -- IntangibleResourceType
open import SysFEAT.R-SOF.1144c4106b1f6b20 public -- SOftwareSystemMetaClass

SOftwareSystemType : SOftwareSystemMetaClass
SOftwareSystemType = ArtifactType


--  SOftwareSystemType is subTypeOf ArtifactType
st-ffdf5e1f68608352-ffdf5eb7686083b4 : SOftwareSystemType ⊏ₑ ArtifactType
st-ffdf5e1f68608352-ffdf5eb7686083b4 = polySubTypeOf-identity

--  SOftwareSystemType is subTypeOf IntangibleResourceType
st-ffdf5e1f68608352-c80afd2f6784305d : SOftwareSystemType ⊏ₑ IntangibleResourceType
st-ffdf5e1f68608352-c80afd2f6784305d = polySubTypeOf-identity

postulate -- SOftwareSystemType is PowerInstanceOf Software System MetaClass
  pi-1144c4226b1f6bdd : SOftwareSystemType ∷ₚₑ SOftwareSystemMetaClass

-- == Relations =======================
