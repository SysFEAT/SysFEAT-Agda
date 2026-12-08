{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Event: 
An Conceptual Event is a Temporal Bounding Type that establishes a temporal connection between Conceptual Behaviors.An Conceptual Event connects a Previous Behavioral Event, to a Next Behavioral Event.

Documentation : https://framework.sysfeat.com/pages/21918fed6786592c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.21918fed6786592c where -- ========== ConceptualEvent

open import Agda.Primitive
open import SysFEAT.C-SOF.63828cb767e23ec9 public -- ConceptualOperatingConnection
open import SysFEAT.SOF.24ae31d75ed1c747 public -- BehavioralEvent

ConceptualEvent : ClassOfClassOfIndividual
ConceptualEvent = ClassOfIndividual


--  ConceptualEvent is subTypeOf ConceptualOperatingConnection
st-21918fed6786592c-63828cb767e23ec9 : ConceptualEvent ⊏ₑ ConceptualOperatingConnection
st-21918fed6786592c-63828cb767e23ec9 = polySubTypeOf-identity

--  ConceptualEvent is subTypeOf BehavioralEvent
st-21918fed6786592c-24ae31d75ed1c747 : ConceptualEvent ⊏ₑ BehavioralEvent
st-21918fed6786592c-24ae31d75ed1c747 = polySubTypeOf-identity


-- == Relations =======================
