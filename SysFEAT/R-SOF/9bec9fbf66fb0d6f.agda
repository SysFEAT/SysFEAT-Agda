{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Asset Type: 
Resource Asset Types are Asset Types that define how Business Outcome Events are specified, produced and reacted to.

Documentation : https://framework.sysfeat.com/pages/9bec9fbf66fb0d6f.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.9bec9fbf66fb0d6f where -- ========== ResourceAssetType

open import Agda.Primitive
open import SysFEAT.SOF.1a461f766afb5920 public -- ResourceLevel
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType

ResourceAssetType : IndividualMetaClass
ResourceAssetType = ClassOfIndividual


--  ResourceAssetType is aspectSubTypeOf ResourceLevel
st-9bec9fbf66fb0d6f-1a461f766afb5920 : ResourceAssetType ⊏ₐₑ ResourceLevel lzero
st-9bec9fbf66fb0d6f-1a461f766afb5920 = polySubTypeOf-identity

--  ResourceAssetType is subTypeOf AssetType
st-9bec9fbf66fb0d6f-a4a5b3f855585ce1 : ResourceAssetType ⊏ₑ AssetType
st-9bec9fbf66fb0d6f-a4a5b3f855585ce1 = polySubTypeOf-identity


-- == Relations =======================
