{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Operating Asset: 
An Individual Operating Asset is a Functional Asset that describes the way Outcomes are produced and consumed: how (Individual Processes) and by whom (Individual Agents).

Documentation : https://framework.sysfeat.com/pages/9f61cf9166833fb7.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.9f61cf9166833fb7 where -- ========== IndividualOperatingAsset

open import Agda.Primitive
open import SysFEAT.SOF.0c4559c86a033792 public -- OperatingAsset
open import SysFEAT.SOF.ebcfaeac5ad76ed7 public -- IndividualAsset
open import SysFEAT.SOF.515c13db68953887 public -- Capability

IndividualOperatingAsset : AssetType
IndividualOperatingAsset = IndividualAsset


--  IndividualOperatingAsset is aspectSubTypeOf OperatingAsset
st-9f61cf9166833fb7-0c4559c86a033792 : IndividualOperatingAsset ⊏ₐₑ OperatingAsset lzero
st-9f61cf9166833fb7-0c4559c86a033792 = polySubTypeOf-identity

--  IndividualOperatingAsset is subTypeOf IndividualAsset
st-9f61cf9166833fb7-ebcfaeac5ad76ed7 : IndividualOperatingAsset ⊏ₑ IndividualAsset
st-9f61cf9166833fb7-ebcfaeac5ad76ed7 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Exhibited Capability: 
Set of Capabilitys that an Individual Operating Asset exhibits.
-}
exhibitedCapability :  Linkage IndividualOperatingAsset Capability
exhibitedCapability = make_instanceOf "Exhibited Capability" "Exhibited Capability"

postulate -- exhibitedCapability is subTypeOf propertyOfIndividual
  st-e44104b768d586bb-19763dbb68926a48  : exhibitedCapability  ⊏⋆ᵣ  propertyOfIndividual

-- -------------------------------------------------------------------------------------------- 
{- Individual Operating Part: 
An Individual Operating Part is a Bounded Individual Part whose spatio-temporal extent coincides exactly with that of its part Individual Operating Asset.The spatio-temporal extent of the whole Individual Operating Asset encompasses at least the mereological sum of its Individual Operating Parts, as connected by its Temporal Ordering.
-}
-- Aggregate Member : Individual Operating Part
IndividualOperatingPart : ClassOfBoundedIndividualPart
IndividualOperatingPart = BoundedIndividualPart



--  IndividualOperatingPart is subTypeOf BoundedIndividualPart
st-d8ee780d68d224c2-c2f2c9a166ea50e2 : IndividualOperatingPart ⊏ₑ BoundedIndividualPart
st-d8ee780d68d224c2-c2f2c9a166ea50e2 = polySubTypeOf-identity

--  IndividualOperatingPart is subTypeOf AssetPart
st-d8ee780d68d224c2-1e25f4626b32b4cd : IndividualOperatingPart ⊏ₑ AssetPart
st-d8ee780d68d224c2-1e25f4626b32b4cd = polySubTypeOf-identity

-- Membership relation
membershipOfIndividualOperatingPart :  Linkage IndividualOperatingAsset IndividualOperatingPart
membershipOfIndividualOperatingPart = make_upwardNestingRelation "individualOperatingPart membership" "nested individualOperatingPart"

-- Aggregation relation
aggregationOfIndividualOperatingAssetIndividualOperatingPart :  Linkage IndividualOperatingPart IndividualOperatingAsset
aggregationOfIndividualOperatingAssetIndividualOperatingPart = make_Relation "IndividualOperatingAsset aggregation" "aggregated IndividualOperatingAsset"

{- individualOperatingPart : derived relation obtained by composing
   membershipOfIndividualOperatingPart and aggregationOfIndividualOperatingAssetIndividualOperatingPart
   It directly links an Individual Operating Asset to the final aggregated IndividualOperatingAsset
   hiding the reifying IndividualOperatingPart
-}
individualOperatingPart : Linkage IndividualOperatingAsset IndividualOperatingAsset
individualOperatingPart = membershipOfIndividualOperatingPart  ∘  aggregationOfIndividualOperatingAssetIndividualOperatingPart


