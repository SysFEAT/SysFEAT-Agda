{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Purposeful Agent: 
From: Russell Ackoff - Towards a system of conceptsA Purposeful Agent is one which can produce the same outcome in different ways in the same (internal or external) state and can produce different outcomes in the same and different states. Thus, a purposeful system is one which can change its goals under constant conditions; it selects ends as well as means and thus displays will. Human beings are the most familiar examples of such systems.A Purposeful Agent is an Individual Agent capable of purposeful action, decision-making, and problem-solving within a system or organization. Purposeful Agenties possess autonomy, adaptability, and the ability to influence outcomes, distinguishing them from unpurposeful entities like Business Systems (software and hardware) or Natural Resource Types.They can be held responsible for their actions, hence are Purposeful Agenties.

Documentation : https://framework.sysfeat.com/pages/c7dad03f5ae92ae9.htm

External references:
  OMG - UAF - ActualResponsibleResource: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#ActualResponsibleResource
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.c7dad03f5ae92ae9 where -- ========== PurposefulAgent

open import Agda.Primitive
open import SysFEAT.SOF.9e3837e46192fcad public -- IndividualAgent

PurposefulAgent : AgentType
PurposefulAgent = IndividualAgent


--  PurposefulAgent is subTypeOf IndividualAgent
st-c7dad03f5ae92ae9-9e3837e46192fcad : PurposefulAgent ⊏ₑ IndividualAgent
st-c7dad03f5ae92ae9-9e3837e46192fcad = polySubTypeOf-identity


-- == Relations =======================
