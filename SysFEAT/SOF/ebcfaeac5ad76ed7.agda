{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Asset: 
An Individual Asset is an Individual which is used in the description of the enterprise and its systems.Individual Assets can be qualified by Condition Scale Values.Examples:. The Eiffel tower (31st March 1889 - ...).. William Shakespeare (23 April 1564 - 23 April 1616).. Confucius (685-758).. Mount Vesuvius eruption (Aug. 24-25, A.D. 79).. Oackland digital hospital (1994 - ...).. The registration process used at the Oackland digital hospital during the COVID-19 pandemic (17 March 2020 - 1 May 2020).

Documentation : https://framework.sysfeat.com/pages/ebcfaeac5ad76ed7.htm

External references:
  OpenGroup - TOGAF - Architecture Building Blocks: https://pubs.opengroup.org/togaf-standard/architecture-content/chap04.html#tag_04_02_01
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.ebcfaeac5ad76ed7 where -- ========== IndividualAsset

open import Agda.Primitive
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock
open import SysFEAT.UpperOntology.155154906b1d4c2c public -- AggregateIndividual
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty
open import SysFEAT.SOF.21ed231d689c0679 public -- ConditionProperty
open import SysFEAT.SOF.8d5e986f552e28d5 public -- Location
open import SysFEAT.SOF.31cf36be6ad16caa public -- Period
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType

IndividualAsset : AssetType
IndividualAsset = AggregateIndividual


--  IndividualAsset is aspectSubTypeOf AssetBlock
st-ebcfaeac5ad76ed7-0eb95f356855bf94 : IndividualAsset ⊏ₐₑ AssetBlock lzero
st-ebcfaeac5ad76ed7-0eb95f356855bf94 = polySubTypeOf-identity

--  IndividualAsset is subTypeOf AggregateIndividual
st-ebcfaeac5ad76ed7-155154906b1d4c2c : IndividualAsset ⊏ₑ AggregateIndividual
st-ebcfaeac5ad76ed7-155154906b1d4c2c = polySubTypeOf-identity

postulate -- IndividualAsset is PowerInstanceOf Asset Type
  pi-12b0296966e9378b : IndividualAsset ∷ₚₑ AssetType

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Qualifying Asset Property: -}
qualifyingAssetProperty :  Linkage IndividualAsset AssetProperty
qualifyingAssetProperty = make_instanceOf "Qualifying Asset Property" "Qualifying Asset Property"

postulate -- qualifyingAssetProperty is subTypeOf propertyOfIndividual
  st-190c414968965640-19763dbb68926a48  : qualifyingAssetProperty  ⊏⋆ᵣ  propertyOfIndividual

-- -------------------------------------------------------------------------------------------- 
{- Qualifying Condition Property: 
The classification of Individual Assets  by Condition Propertys.
-}
qualifyingConditionProperty :  Linkage IndividualAsset ConditionProperty
qualifyingConditionProperty = make_instanceOf "Qualifying Condition Property" "Qualifying Condition Property"

postulate -- qualifyingConditionProperty is subTypeOf qualifyingAssetProperty
  st-21ed5601689c1844-190c414968965640  : qualifyingConditionProperty  ⊏⋆ᵣ  qualifyingAssetProperty

-- -------------------------------------------------------------------------------------------- 
{- Member Asset: 
A Member Asset is a Member Individual where the whole and part are Individual Assets.
-}
-- Aggregate Member : Member Asset
MemberAsset : ClassOfIndividual
MemberAsset = Individual



--  MemberAsset is subTypeOf MemberIndividual
st-1e25f4626b32b4cd-1e2541236b325825 : MemberAsset ⊏ₑ MemberIndividual
st-1e25f4626b32b4cd-1e2541236b325825 = polySubTypeOf-identity

-- Membership relation
membershipOfMemberAsset :  Linkage IndividualAsset MemberAsset
membershipOfMemberAsset = make_upwardNestingRelation "memberAsset membership" "nested memberAsset"

-- Aggregation relation
aggregationOfIndividualAssetMemberAsset :  Linkage MemberAsset IndividualAsset
aggregationOfIndividualAssetMemberAsset = make_Relation "IndividualAsset aggregation" "aggregated IndividualAsset"

{- memberAsset : derived relation obtained by composing
   membershipOfMemberAsset and aggregationOfIndividualAssetMemberAsset
   It directly links an Individual Asset to the final aggregated IndividualAsset
   hiding the reifying MemberAsset
-}
memberAsset : Linkage IndividualAsset IndividualAsset
memberAsset = membershipOfMemberAsset  ∘  aggregationOfIndividualAssetMemberAsset



-- -------------------------------------------------------------------------------------------- 
{- Located at: -}
locatedat :  Linkage IndividualAsset Location
locatedat = make_meronymyRelation "Located at" "Located at"

postulate -- locatedat is subTypeOf meronymyRelation
  st-b3c3c99d6ad02557-e818e86d6ad45d7a  : locatedat  ⊏⋆ᵣ  meronymyRelation

-- -------------------------------------------------------------------------------------------- 
{- happens during: -}
happensduring :  Linkage IndividualAsset Period
happensduring = make_meronymyRelation "happens during" "happens during"

postulate -- happensduring is subTypeOf meronymyRelation
  st-391539766ad51c09-e818e86d6ad45d7a  : happensduring  ⊏⋆ᵣ  meronymyRelation
