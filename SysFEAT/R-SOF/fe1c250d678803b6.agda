{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Resource Behavior: 


Documentation : https://framework.sysfeat.com/pages/fe1c250d678803b6.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.fe1c250d678803b6 where -- ========== IndividualResourceBehavior

open import Agda.Primitive
open import SysFEAT.R-SOF.fe1c24fa6788036e public -- IndividualResourceOperatingAsset
open import SysFEAT.SOF.e9af119866e86785 public -- IndividualBehavior

IndividualResourceBehavior : ResourceOperatingAssetType
IndividualResourceBehavior = IndividualResourceOperatingAsset


--  IndividualResourceBehavior is subTypeOf IndividualResourceOperatingAsset
st-fe1c250d678803b6-fe1c24fa6788036e : IndividualResourceBehavior ⊏ₑ IndividualResourceOperatingAsset
st-fe1c250d678803b6-fe1c24fa6788036e = polySubTypeOf-identity

--  IndividualResourceBehavior is subTypeOf IndividualBehavior
st-fe1c250d678803b6-e9af119866e86785 : IndividualResourceBehavior ⊏ₑ IndividualBehavior
st-fe1c250d678803b6-e9af119866e86785 = polySubTypeOf-identity


-- == Relations =======================
