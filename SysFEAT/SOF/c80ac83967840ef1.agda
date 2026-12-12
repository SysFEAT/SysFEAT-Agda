{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Whole Life Agent Type: 
A Whole Life Agent Type is an Agent Type that is not the temporal slice type of any other Agent Type. Examples:. A type of building such as a skycraper.. A type of person such as a philosopher.. A type of facility such as a Hospital.

Documentation : https://framework.sysfeat.com/pages/c80ac83967840ef1.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.c80ac83967840ef1 where -- ========== WholeLifeAgentType

open import Agda.Primitive
open import SysFEAT.SOF.79368381561716a6 public -- AgentType
open import SysFEAT.UpperOntology.3492c53e619642ed public -- ClassOfBoundedIndividual

WholeLifeAgentType : AgentMetaClass
WholeLifeAgentType = AgentType


--  WholeLifeAgentType is subTypeOf AgentType
st-c80ac83967840ef1-79368381561716a6 : WholeLifeAgentType ⊏ₑ AgentType
st-c80ac83967840ef1-79368381561716a6 = polySubTypeOf-identity

--  WholeLifeAgentType is subTypeOf ClassOfBoundedIndividual
st-c80ac83967840ef1-3492c53e619642ed : WholeLifeAgentType ⊏ₑ ClassOfBoundedIndividual
st-c80ac83967840ef1-3492c53e619642ed = polySubTypeOf-identity


-- == Relations =======================
