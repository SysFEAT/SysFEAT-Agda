{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

State Maintaining Agent: 
From: Russell Ackoff - Towards a system of conceptsA State Maintaining Agent is an Individual Agent that :(1) can react in only one way to any one external or internal event but (2) it reacts differently to different external or internal events, (3) these different reactions produce the same external or internal state, and (outcome). Such a Individual Agent only reacts to changes; it cannot respond because what it does is completely determined by the causing event. Nevertheless, it can be said to have the Capability of maintaining the state it produces because it can produce this state in different ways under different conditions.

Documentation : https://framework.sysfeat.com/pages/f6e6d5e36b2739c8.htm

External references:
  Russell Ackoff - Towards a system of concepts - StateMainteningSystem: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#StateMainteningSystem
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.f6e6d5e36b2739c8 where -- ========== StateMaintainingAgent

open import Agda.Primitive
open import SysFEAT.SOF.9e3837e46192fcad public -- IndividualAgent

StateMaintainingAgent : AgentType
StateMaintainingAgent = IndividualAgent


--  StateMaintainingAgent is subTypeOf IndividualAgent
st-f6e6d5e36b2739c8-9e3837e46192fcad : StateMaintainingAgent ⊏ₑ IndividualAgent
st-f6e6d5e36b2739c8-9e3837e46192fcad = polySubTypeOf-identity


-- == Relations =======================
