{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Human Agent Type: 
A Human Agent Type is a kind of Resource Agent Type that represents any type of entity with intentionality, decision-making capacity, and the ability to act-whether as an individual person or a collective social unit.

Documentation : https://framework.sysfeat.com/pages/ffdf61506860875a.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.ffdf61506860875a where -- ========== HumanAgentType

open import Agda.Primitive
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.R-SOF.340f52dc686212f5 public -- PhysicalResourceType
open import SysFEAT.R-SOF.1144c3696b1f68c3 public -- HumanAgentMetaClass

HumanAgentType : HumanAgentMetaClass
HumanAgentType = ResourceAgentType


--  HumanAgentType is subTypeOf ResourceAgentType
st-ffdf61506860875a-e2ef091962147ad7 : HumanAgentType ⊏ₑ ResourceAgentType
st-ffdf61506860875a-e2ef091962147ad7 = polySubTypeOf-identity

--  HumanAgentType is subTypeOf PhysicalResourceType
st-ffdf61506860875a-340f52dc686212f5 : HumanAgentType ⊏ₑ PhysicalResourceType
st-ffdf61506860875a-340f52dc686212f5 = polySubTypeOf-identity

postulate -- HumanAgentType is PowerInstanceOf Human Agent MetaClass
  pi-1144c3896b1f6981 : HumanAgentType ∷ₚₑ HumanAgentMetaClass

-- == Relations =======================
