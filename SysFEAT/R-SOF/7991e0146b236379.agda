{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Resource Asset: 
An Individual Resource Asset is an Individual Asset which has a concrete manifestation (direct or indirect) in the physical world.

Documentation : https://framework.sysfeat.com/pages/7991e0146b236379.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.7991e0146b236379 where -- ========== IndividualResourceAsset

open import Agda.Primitive
open import SysFEAT.SOF.ebcfaeac5ad76ed7 public -- IndividualAsset
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType

IndividualResourceAsset : ResourceAssetType
IndividualResourceAsset = IndividualAsset


--  IndividualResourceAsset is subTypeOf IndividualAsset
st-7991e0146b236379-ebcfaeac5ad76ed7 : IndividualResourceAsset ⊏ₑ IndividualAsset
st-7991e0146b236379-ebcfaeac5ad76ed7 = polySubTypeOf-identity

postulate -- IndividualResourceAsset is PowerInstanceOf Resource Asset Type
  pi-7991e2256b2364f4 : IndividualResourceAsset ∷ₚₑ ResourceAssetType

-- == Relations =======================
