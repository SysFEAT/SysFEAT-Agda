{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Agent Type Configuration: 
A Resource Agent Type Configuration is a Resource Agent Type that is combination of Human Agent Types and Artifact Types.

Documentation : https://framework.sysfeat.com/pages/ffdf64a868608999.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.ffdf64a868608999 where -- ========== ResourceAgentTypeConfiguration

open import Agda.Primitive
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.R-SOF.1144c57f6b1f7050 public -- ResourceConfigurationMetaClass

ResourceAgentTypeConfiguration : ResourceConfigurationMetaClass
ResourceAgentTypeConfiguration = ResourceAgentType


--  ResourceAgentTypeConfiguration is subTypeOf ResourceAgentType
st-ffdf64a868608999-e2ef091962147ad7 : ResourceAgentTypeConfiguration ⊏ₑ ResourceAgentType
st-ffdf64a868608999-e2ef091962147ad7 = polySubTypeOf-identity

postulate -- ResourceAgentTypeConfiguration is PowerInstanceOf Resource Configuration MetaClass
  pi-1144c5a36b1f70eb : ResourceAgentTypeConfiguration ∷ₚₑ ResourceConfigurationMetaClass

-- == Relations =======================
