{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Behavior Rule MetaClass: 
The powertype of Behavioral Rule.

Documentation : https://framework.sysfeat.com/pages/e52cf4fe6b24b9f9.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.e52cf4fe6b24b9f9 where -- ========== BehaviorRuleMetaClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.86b99dad6ac3265f public -- ElementaryPropertyType

BehaviorRuleMetaClass : ThirdOrderClass
BehaviorRuleMetaClass = SecondOrderClass


--  BehaviorRuleMetaClass is subTypeOf ElementaryPropertyType
st-e52cf4fe6b24b9f9-86b99dad6ac3265f : BehaviorRuleMetaClass ⊏ₑ ElementaryPropertyType
st-e52cf4fe6b24b9f9-86b99dad6ac3265f = polySubTypeOf-identity


-- == Relations =======================
