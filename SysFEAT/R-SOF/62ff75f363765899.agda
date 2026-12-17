{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Business Asset: 


Documentation : https://framework.sysfeat.com/pages/62ff75f363765899.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.62ff75f363765899 where -- ========== IndividualBusinessAsset

open import Agda.Primitive
open import SysFEAT.R-SOF.fe1c24fa6788036e public -- IndividualResourceOperatingAsset
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset

IndividualBusinessAsset : BusinessOperatingAsset
IndividualBusinessAsset = IndividualResourceOperatingAsset


--  IndividualBusinessAsset is subTypeOf IndividualResourceOperatingAsset
st-62ff75f363765899-fe1c24fa6788036e : IndividualBusinessAsset ⊏ₑ IndividualResourceOperatingAsset
st-62ff75f363765899-fe1c24fa6788036e = polySubTypeOf-identity

postulate -- IndividualBusinessAsset is PowerInstanceOf Business Operating Asset
  pi-4e5651cf68de494d : IndividualBusinessAsset ∷ₚₑ BusinessOperatingAsset

-- == Relations =======================
