{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Multi-Goal-Seeking Agent: 
From: Russell Ackoff - Towards a system of conceptsA Individual Multi-Goal-Seeking Agent is one that is an Individual Goal-Seeking Agent in each of two or more different (initial) external or internal states, and which seeks different goals in at least two different states, the goal being determined by the initial state.

Documentation : https://framework.sysfeat.com/pages/f6e6d5246b2737d5.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.f6e6d5246b2737d5 where -- ========== IndividualMultiGoalSeekingAgent

open import Agda.Primitive
open import SysFEAT.SOF.9e3837e46192fcad public -- IndividualAgent

IndividualMultiGoalSeekingAgent : AgentType
IndividualMultiGoalSeekingAgent = IndividualAgent


--  IndividualMultiGoalSeekingAgent is subTypeOf IndividualAgent
st-f6e6d5246b2737d5-9e3837e46192fcad : IndividualMultiGoalSeekingAgent ⊏ₑ IndividualAgent
st-f6e6d5246b2737d5-9e3837e46192fcad = polySubTypeOf-identity


-- == Relations =======================
