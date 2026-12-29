{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Configuration MetaClass: 
The Meta-Class of Resource Agent Type Configuration.

Documentation : https://framework.sysfeat.com/pages/1144c57f6b1f7050.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1144c57f6b1f7050 where -- ========== ResourceConfigurationMetaClass

open import Agda.Primitive
open import SysFEAT.R-SOF.1144c2cf6b1f66db public -- ResourceAgentMetaClass

ResourceConfigurationMetaClass : ThirdOrderClass
ResourceConfigurationMetaClass = SecondOrderClass


--  ResourceConfigurationMetaClass is subTypeOf ResourceAgentMetaClass
st-1144c57f6b1f7050-1144c2cf6b1f66db : ResourceConfigurationMetaClass ⊏ₑ ResourceAgentMetaClass
st-1144c57f6b1f7050-1144c2cf6b1f66db = polySubTypeOf-identity


-- == Relations =======================
