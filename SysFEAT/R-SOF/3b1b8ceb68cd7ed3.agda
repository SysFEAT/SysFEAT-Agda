{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Software System: 
An  Individual Software System is an Individual Intangible Resource, logic-based Individual Artifact,  designed to perform tasks, process information, or enable control. It exists as code, data, or digital instructions deployed on some computational medium to execute and record data.

Documentation : https://framework.sysfeat.com/pages/3b1b8ceb68cd7ed3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.3b1b8ceb68cd7ed3 where -- ========== IndividualSOftwareSystem

open import Agda.Primitive
open import SysFEAT.R-SOF.3b1b91ea68cd8733 public -- IndividualArtifact
open import SysFEAT.EA.3b1bb6eb68cd9da2 public -- IndividualIntangibleResource
open import SysFEAT.R-SOF.ffdf5e1f68608352 public -- SOftwareSystemType

IndividualSOftwareSystem : SOftwareSystemType
IndividualSOftwareSystem = IndividualArtifact


--  IndividualSOftwareSystem is subTypeOf IndividualArtifact
st-3b1b8ceb68cd7ed3-3b1b91ea68cd8733 : IndividualSOftwareSystem ⊏ₑ IndividualArtifact
st-3b1b8ceb68cd7ed3-3b1b91ea68cd8733 = polySubTypeOf-identity

--  IndividualSOftwareSystem is subTypeOf IndividualIntangibleResource
st-3b1b8ceb68cd7ed3-3b1bb6eb68cd9da2 : IndividualSOftwareSystem ⊏ₑ IndividualIntangibleResource
st-3b1b8ceb68cd7ed3-3b1bb6eb68cd9da2 = polySubTypeOf-identity

postulate -- IndividualSOftwareSystem is PowerInstanceOf Software System Type
  pi-3b1b8d7c68cd7fcc : IndividualSOftwareSystem ∷ₚₑ SOftwareSystemType

-- == Relations =======================
