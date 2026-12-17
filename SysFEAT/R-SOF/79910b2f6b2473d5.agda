{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Behavior MetaClass: 
The MetaClass of Resource Behavior Type.

Documentation : https://framework.sysfeat.com/pages/79910b2f6b2473d5.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.79910b2f6b2473d5 where -- ========== ResourceBehaviorMetaClass

open import Agda.Primitive
open import SysFEAT.SOF.a881197c6ad97047 public -- BehaviorMetaClass

ResourceBehaviorMetaClass : ThirdOrderClass
ResourceBehaviorMetaClass = SecondOrderClass


--  ResourceBehaviorMetaClass is subTypeOf BehaviorMetaClass
st-79910b2f6b2473d5-a881197c6ad97047 : ResourceBehaviorMetaClass ⊏ₑ BehaviorMetaClass
st-79910b2f6b2473d5-a881197c6ad97047 = polySubTypeOf-identity


-- == Relations =======================
