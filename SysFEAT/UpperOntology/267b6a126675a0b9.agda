{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Temporal Bounding: 
A Temporal Bounding is an Individual whose temporal extent is instantaneous, and whose spatial extent corresponds with the start or end of the Bounded Individuals for which it is the temporal border.Example:. The Eiffel tower completion (31st March 1889). William Shakespeare birth (1564). Confucius death (758).. Start of the first Plinian phase of the Mount Vesuvius eruption (18h, Aug. 24 A.D. 79). Oakland hospital opening in 1994.

Documentation : https://framework.sysfeat.com/pages/267b6a126675a0b9.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.267b6a126675a0b9 where -- ========== TemporalBounding

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5eaba68515533 public -- OrderingConnection
open import SysFEAT.UpperOntology.4df9512266826e23 public -- Individual
open import SysFEAT.UpperOntology.9429979a66823f90 public -- TemporalBoundingType

TemporalBounding : TemporalBoundingType
TemporalBounding = Individual


--  TemporalBounding is aspectSubTypeOf OrderingConnection
st-267b6a126675a0b9-23d5eaba68515533 : TemporalBounding ⊏ₐₑ OrderingConnection lzero
st-267b6a126675a0b9-23d5eaba68515533 = polySubTypeOf-identity

--  TemporalBounding is subTypeOf Individual
st-267b6a126675a0b9-4df9512266826e23 : TemporalBounding ⊏ₑ Individual
st-267b6a126675a0b9-4df9512266826e23 = polySubTypeOf-identity

postulate -- TemporalBounding is PowerInstanceOf Temporal Bounding Type
  pi-9429990f668240a4 : TemporalBounding ∷ₚₑ TemporalBoundingType

-- == Relations =======================
