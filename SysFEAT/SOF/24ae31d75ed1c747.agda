{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Behavioral Event: 
A Behavioral Event is a Temporal Bounding Type that establishes a temporal connection between Behavior Types.A Behavioral Event connects a Predecessor Behavioral Event, to a Successor Behavioral Event.

Documentation : https://framework.sysfeat.com/pages/24ae31d75ed1c747.htm

External references:
  WordNet - Change: https://en-word.net/ili/i75036
  OpenGroup - ArchiMate - Event: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Behavior-Elements
  Russell Ackoff - System of Concepts - System Changes: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#SystemChanges
  ISO 15926 - ClassOfEvent: https://15926.blog/topics/data-model/index.htm#ClassOfEvent
  Russell Ackoff - Choice & Communication - Signal: ../resources/external-references/Ackoff-1967-Choice-Communication-and-Conflict.pdf#Signal
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.24ae31d75ed1c747 where -- ========== BehavioralEvent

open import Agda.Primitive
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType
open import SysFEAT.UpperOntology.9429979a66823f90 public -- TemporalBoundingType
open import SysFEAT.UpperOntology.608767a668de7fb6 public -- IndividualMetaClass

BehavioralEvent : IndividualMetaClass
BehavioralEvent = ClassOfIndividual


--  BehavioralEvent is subTypeOf OperatingConnectionType
st-24ae31d75ed1c747-21c5276e655759fb : BehavioralEvent ⊏ₑ OperatingConnectionType
st-24ae31d75ed1c747-21c5276e655759fb = polySubTypeOf-identity

--  BehavioralEvent is subTypeOf AssetType
st-24ae31d75ed1c747-a4a5b3f855585ce1 : BehavioralEvent ⊏ₑ AssetType
st-24ae31d75ed1c747-a4a5b3f855585ce1 = polySubTypeOf-identity

--  BehavioralEvent is subTypeOf TemporalBoundingType
st-24ae31d75ed1c747-9429979a66823f90 : BehavioralEvent ⊏ₑ TemporalBoundingType
st-24ae31d75ed1c747-9429979a66823f90 = polySubTypeOf-identity


-- == Relations =======================
