{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Goal-Seeking Agent: 
From: Russell Ackoff - Towards a system of conceptsA Individual Goal-Seeking Agent is one that can respond differently to one or more different external or internal events in one or more different external or internal states and that can respond differently to a particular event in an unchanging environment until it produces a particular state (Outcome). Production of this state is its goal. Thus, such a system has a choice of behavior. A goal-seeking systems behavior is responsive, but not reactive. A state which is sufficient and thus deterministically causes a reaction cannot cause different reactions in the same environment.

Documentation : https://framework.sysfeat.com/pages/f6e6d58f6b2738d8.htm

External references:
  Russell Ackoff - Towards a system of concepts - GoalSeekingSystem: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#GoalSeekingSystem
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.f6e6d58f6b2738d8 where -- ========== IndividualGoalSeekingAgent

open import Agda.Primitive
open import SysFEAT.SOF.9e3837e46192fcad public -- IndividualAgent

IndividualGoalSeekingAgent : AgentType
IndividualGoalSeekingAgent = IndividualAgent


--  IndividualGoalSeekingAgent is subTypeOf IndividualAgent
st-f6e6d58f6b2738d8-9e3837e46192fcad : IndividualGoalSeekingAgent ⊏ₑ IndividualAgent
st-f6e6d58f6b2738d8-9e3837e46192fcad = polySubTypeOf-identity


-- == Relations =======================
