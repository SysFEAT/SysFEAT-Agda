{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Artifact: 
An Individual Artifact is a man made Resource Agent Type.

Documentation : https://framework.sysfeat.com/pages/3b1b91ea68cd8733.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.3b1b91ea68cd8733 where -- ========== IndividualArtifact

open import Agda.Primitive
open import SysFEAT.R-SOF.fe1c231267880201 public -- IndividualResourceAgent
open import SysFEAT.R-SOF.ffdf5eb7686083b4 public -- ArtifactType

IndividualArtifact : ArtifactType
IndividualArtifact = IndividualResourceAgent


--  IndividualArtifact is subTypeOf IndividualResourceAgent
st-3b1b91ea68cd8733-fe1c231267880201 : IndividualArtifact ⊏ₑ IndividualResourceAgent
st-3b1b91ea68cd8733-fe1c231267880201 = polySubTypeOf-identity

postulate -- IndividualArtifact is PowerInstanceOf Artifact Type
  pi-3b1b94fc68cd8a67 : IndividualArtifact ∷ₚₑ ArtifactType

-- == Relations =======================
