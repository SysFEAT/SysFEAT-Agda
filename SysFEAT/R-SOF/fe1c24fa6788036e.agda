{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Resource Operating Asset: 
An Individual Resource Operating Asset is an Individual Operating Asset that describes the way Outcomes are produced and consumed: how (Individual Processes) and by whom (Individual Agents).

Documentation : https://framework.sysfeat.com/pages/fe1c24fa6788036e.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.fe1c24fa6788036e where -- ========== IndividualResourceOperatingAsset

open import Agda.Primitive
open import SysFEAT.R-SOF.7991e0146b236379 public -- IndividualResourceAsset
open import SysFEAT.SOF.9f61cf9166833fb7 public -- IndividualOperatingAsset
open import SysFEAT.R-SOF.dd265414689f5987 public -- ResourceCapability
open import SysFEAT.R-SOF.f8e61da0621db6fa public -- ResourceOperatingAssetType

IndividualResourceOperatingAsset : ResourceOperatingAssetType
IndividualResourceOperatingAsset = IndividualResourceAsset


--  IndividualResourceOperatingAsset is subTypeOf IndividualResourceAsset
st-fe1c24fa6788036e-7991e0146b236379 : IndividualResourceOperatingAsset ⊏ₑ IndividualResourceAsset
st-fe1c24fa6788036e-7991e0146b236379 = polySubTypeOf-identity

--  IndividualResourceOperatingAsset is subTypeOf IndividualOperatingAsset
st-fe1c24fa6788036e-9f61cf9166833fb7 : IndividualResourceOperatingAsset ⊏ₑ IndividualOperatingAsset
st-fe1c24fa6788036e-9f61cf9166833fb7 = polySubTypeOf-identity

postulate -- IndividualResourceOperatingAsset is PowerInstanceOf Resource Operating Asset Type
  pi-1144c9586b1f7788 : IndividualResourceOperatingAsset ∷ₚₑ ResourceOperatingAssetType

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Exhibited Resource Capability: 
Set of Resource Capabilitys that an Individual Resource Operating Asset exhibits.
-}
exhibitedResourceCapability :  Linkage IndividualResourceOperatingAsset ResourceCapability
exhibitedResourceCapability = make_instanceOf "Exhibited Resource Capability" "Exhibited Resource Capability"

postulate -- exhibitedResourceCapability is subTypeOf exhibitedCapability
  st-e44105a768d5bf7a-e44104b768d586bb  : exhibitedResourceCapability  ⊏⋆ᵣ  exhibitedCapability
