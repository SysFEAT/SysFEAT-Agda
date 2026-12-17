{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Agent MetaClass: 
The MetaClass of  Resource Agent Type.

Documentation : https://framework.sysfeat.com/pages/1144c2cf6b1f66db.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c2cf6b1f66db where -- ========== ResourceAgentMetaClass

open import Agda.Primitive
open import SysFEAT.SOF.a88110996ad95aaf public -- AgentMetaClass

ResourceAgentMetaClass : ThirdOrderClass
ResourceAgentMetaClass = SecondOrderClass


--  ResourceAgentMetaClass is subTypeOf AgentMetaClass
st-1144c2cf6b1f66db-a88110996ad95aaf : ResourceAgentMetaClass ⊏ₑ AgentMetaClass
st-1144c2cf6b1f66db-a88110996ad95aaf = polySubTypeOf-identity


-- == Relations =======================
