{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Purposive Agent: 
From: Russell Ackoff - Towards a system of conceptsA Purposive Agent is a Individual Multi-Goal-Seeking Agent the different goals of which have a common property. Production of that common property is the systems purpose.These types of system can pursue different goals, but they do not select the goal to be pursued. The goal is determined by the initiating event. But such a system does choose the means by which to pursue its goals

Documentation : https://framework.sysfeat.com/pages/f6e6d16f6b273626.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.f6e6d16f6b273626 where -- ========== PurposiveAgent

open import Agda.Primitive
open import SysFEAT.SOF.f6e6d5246b2737d5 public -- IndividualMultiGoalSeekingAgent

PurposiveAgent : AgentType
PurposiveAgent = IndividualAgent


--  PurposiveAgent is subTypeOf IndividualMultiGoalSeekingAgent
st-f6e6d16f6b273626-f6e6d5246b2737d5 : PurposiveAgent ⊏ₑ IndividualMultiGoalSeekingAgent
st-f6e6d16f6b273626-f6e6d5246b2737d5 = polySubTypeOf-identity


-- == Relations =======================
