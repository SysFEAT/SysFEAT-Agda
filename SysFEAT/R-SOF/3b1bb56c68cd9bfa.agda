{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Physical Resource: 
An Individual Physical Resource is any identifiable and tangible Individual Resource Agent that exists in the physical universe that can cast a shadow.It is characterized by its ability to occupy space, possess mass, and interact with other Individual Physical Resources through fundamental forces. Individual Physical Resources are subject to the laws of physics and can be observed, measured, and analyzed using scientific methods.

Documentation : https://framework.sysfeat.com/pages/3b1bb56c68cd9bfa.htm

External references:
  ISO 15926 - PhysicalObject: https://15926.blog/topics/data-model/index.htm#PhysicalObject
  WordNet - Physical Object: https://en-word.net/ili/i35549
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.3b1bb56c68cd9bfa where -- ========== IndividualPhysicalResource

open import Agda.Primitive
open import SysFEAT.R-SOF.7991e0146b236379 public -- IndividualResourceAsset
open import SysFEAT.R-SOF.340f52dc686212f5 public -- PhysicalResourceType

IndividualPhysicalResource : PhysicalResourceType
IndividualPhysicalResource = IndividualResourceAsset


--  IndividualPhysicalResource is subTypeOf IndividualResourceAsset
st-3b1bb56c68cd9bfa-7991e0146b236379 : IndividualPhysicalResource ⊏ₑ IndividualResourceAsset
st-3b1bb56c68cd9bfa-7991e0146b236379 = polySubTypeOf-identity

postulate -- IndividualPhysicalResource is PowerInstanceOf Physical Resource Type
  pi-3b1bb5f868cd9cec : IndividualPhysicalResource ∷ₚₑ PhysicalResourceType

-- == Relations =======================
