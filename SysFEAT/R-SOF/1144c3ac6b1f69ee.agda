{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Artifact MetaClass: 
The Meta-Class of Artifact Type.

Documentation : https://framework.sysfeat.com/pages/1144c3ac6b1f69ee.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c3ac6b1f69ee where -- ========== ArtifactMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- ResourceAgentMetaClass

ArtifactMetaClass : ThirdOrderClass
ArtifactMetaClass = SecondOrderClass


--  ArtifactMetaClass is subTypeOf ResourceAgentMetaClass
st-1144c3ac6b1f69ee-1144c2cf6b1f66db : ArtifactMetaClass ⊏ₑ ResourceAgentMetaClass
st-1144c3ac6b1f69ee-1144c2cf6b1f66db = polySubTypeOf-identity


-- == Relations =======================
