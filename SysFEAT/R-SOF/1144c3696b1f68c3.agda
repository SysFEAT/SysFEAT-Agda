{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Human Agent MetaClass: 
The Meta-Class of Human Agent Type.

Documentation : https://framework.sysfeat.com/pages/1144c3696b1f68c3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c3696b1f68c3 where -- ========== HumanAgentMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- ResourceAgentMetaClass

HumanAgentMetaClass : ThirdOrderClass
HumanAgentMetaClass = SecondOrderClass


--  HumanAgentMetaClass is subTypeOf ResourceAgentMetaClass
st-1144c3696b1f68c3-1144c2cf6b1f66db : HumanAgentMetaClass ⊏ₑ ResourceAgentMetaClass
st-1144c3696b1f68c3-1144c2cf6b1f66db = polySubTypeOf-identity


-- == Relations =======================
