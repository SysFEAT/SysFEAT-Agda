{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Asset Type: 
A Data Asset Type  represents the abstract structure of any kind of data that can be processed and memorized by a Business Software System.A Data Asset Type is either a Data Entity or a Data Property.Only Data Entitys can have identity and states. Data Propertys only handle raw data.Data Asset Types are managed in Data Catalogs.

Documentation : https://framework.sysfeat.com/pages/6d2b7c935fbb6270.htm

External references:
  NIST - Data Asset: https://csrc.nist.gov/glossary/term/data_asset
  UCF Glossary - Data: https://compliancedictionary.com/term/270
  UCF Glossary - Data Element: https://compliancedictionary.com/term/2969
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.6d2b7c935fbb6270 where -- ========== DataAssetType

open import Agda.Primitive
open import SysFEAT.R-SOF.8f1c937168ca8195 public -- DataBlock
open import SysFEAT.SOF.e6f250185f772ee1 public -- InformationAsset
open import SysFEAT.C-SOF.229b34eb5b3f79d2 public -- ConceptualEntity

DataAssetType : IndividualMetaClass
DataAssetType = ClassOfIndividual


--  DataAssetType withAspect DataBlock
st-6d2b7c935fbb6270-8f1c937168ca8195 : DataAssetType ⊏ₐₑ DataBlock (lsuc( lzero))
st-6d2b7c935fbb6270-8f1c937168ca8195 = polySubTypeOf-identity

--  DataAssetType is subTypeOf InformationAsset
st-6d2b7c935fbb6270-e6f250185f772ee1 : DataAssetType ⊏ₑ InformationAsset
st-6d2b7c935fbb6270-e6f250185f772ee1 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Data Object Member: 
A Data Object Member is a characteristic of an Information Asset].It can be either Relationship an or a Attribute.
-}
-- Aggregate Member : Data Object Member



-- Membership relation
membershipOfDataObjectMember :  Linkage DataAssetType DataObjectMember
membershipOfDataObjectMember = make_upwardNestingRelation "dataObjectMember membership" "nested dataObjectMember"

-- Aggregation relation
aggregationOfDataAssetTypeDataObjectMember :  Linkage DataObjectMember DataAssetType
aggregationOfDataAssetTypeDataObjectMember = make_Relation "DataAssetType aggregation" "aggregated DataAssetType"

{- dataObjectMember : derived relation obtained by composing
   membershipOfDataObjectMember and aggregationOfDataAssetTypeDataObjectMember
   It directly links an Data Asset Type to the final aggregated DataAssetType
   hiding the reifying DataObjectMember
-}
dataObjectMember : Linkage DataAssetType DataAssetType
dataObjectMember = membershipOfDataObjectMember  ∘  aggregationOfDataAssetTypeDataObjectMember



-- -------------------------------------------------------------------------------------------- 
{- Specialized Data Object: -}
specializedDataObject :  Linkage DataAssetType DataAssetType
specializedDataObject = make_subTypeOf "Specialized Data Object" "Specialized Data Object"

postulate -- specializedDataObject is subTypeOf specializedInformationAsset
  st-325a380d66f3515e-325a372e66f33bca  : specializedDataObject  ⊏⋆ᵣ  specializedInformationAsset

-- -------------------------------------------------------------------------------------------- 
{- Realized Concept: 
Data Domain Classs that the Data Asset Type is an implementation of.
-}
realizedConcept :  Linkage DataAssetType ConceptualEntity
realizedConcept = make_subTypeOf "Realized Concept" "Realized Concept"

postulate -- realizedConcept is subTypeOf realizedInformationAsset
  st-325a3a0d66f355bd-325a3a0b66f354a7  : realizedConcept  ⊏⋆ᵣ  realizedInformationAsset
