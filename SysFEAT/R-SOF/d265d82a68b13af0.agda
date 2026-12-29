{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Technology Rule: 


Documentation : https://framework.sysfeat.com/pages/d265d82a68b13af0.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.d265d82a68b13af0 where -- ========== TechnologyRule

open import Agda.Primitive
open import SysFEAT.SOF.190c74f868966584 public -- BehavioralRule

TechnologyRule : BehaviorRuleMetaClass
TechnologyRule = BehavioralRule


--  TechnologyRule is subTypeOf BehavioralRule
st-d265d82a68b13af0-190c74f868966584 : TechnologyRule ⊏ₑ BehavioralRule
st-d265d82a68b13af0-190c74f868966584 = polySubTypeOf-identity


-- == Relations =======================
