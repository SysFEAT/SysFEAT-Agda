{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Artifact Type: 
An Artifact Type is a man made Resource Agent Type.

Documentation : https://framework.sysfeat.com/pages/ffdf5eb7686083b4.htm

External references:
  WordNet - Artifact: https://en-word.net/ili/i35572
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.ffdf5eb7686083b4 where -- ========== ArtifactType

open import Agda.Primitive
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.R-SOF.1144c3ac6b1f69ee public -- ArtifactMetaClass

ArtifactType : ArtifactMetaClass
ArtifactType = ResourceAgentType


--  ArtifactType is subTypeOf ResourceAgentType
st-ffdf5eb7686083b4-e2ef091962147ad7 : ArtifactType ⊏ₑ ResourceAgentType
st-ffdf5eb7686083b4-e2ef091962147ad7 = polySubTypeOf-identity

postulate -- ArtifactType is PowerInstanceOf Artifact MetaClass
  pi-1144c3d76b1f6aac : ArtifactType ∷ₚₑ ArtifactMetaClass

-- == Relations =======================
