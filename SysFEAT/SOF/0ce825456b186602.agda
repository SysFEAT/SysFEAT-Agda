{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Service Interchange: 
A Service Interchange is a Temporal Bounding that establishes a temporal connection between Individual Agents.

Documentation : https://framework.sysfeat.com/pages/0ce825456b186602.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.0ce825456b186602 where -- ========== ServiceInterchange

open import Agda.Primitive
open import SysFEAT.UpperOntology.267b6a126675a0b9 public -- TemporalBounding
open import SysFEAT.SOF.24ae31b55ed1c66d public -- ServiceInterface

ServiceInterchange : ServiceInterface
ServiceInterchange = TemporalBounding


--  ServiceInterchange is subTypeOf TemporalBounding
st-0ce825456b186602-267b6a126675a0b9 : ServiceInterchange ⊏ₑ TemporalBounding
st-0ce825456b186602-267b6a126675a0b9 = polySubTypeOf-identity

postulate -- ServiceInterchange is PowerInstanceOf Service Interface
  pi-0ce825626b1866b9 : ServiceInterchange ∷ₚₑ ServiceInterface

-- == Relations =======================
