{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Domain Class: 
A Data Domain Class is subset of the enterprises data that are meant to be manipulated together in the context of business operations.For instance, a  Sales  Data Domain Class contains at least the following entities: Customers, Orders, Products.Each Data Entity in a Data Domain Class has CRUD characteristics. For instance, Products are read-only in a  Sales  Data Domain Class, while Customers and Orders have all CRUD characteristics.Data Domain Classs define functional data boundaries used both for Data Allocation to Business Systems (see Data Stores) and Data Governance for data stewardship (Data Catalogs).

Documentation : https://framework.sysfeat.com/pages/325c32165eb02a4a.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.325c32165eb02a4a where -- ========== DataDomainClass

open import Agda.Primitive
open import SysFEAT.R-SOF.8f1c937168ca8195 public -- DataBlock
open import SysFEAT.SOF.d6cd116d5ab97525 public -- InformationDomainClass
open import SysFEAT.C-SOF.203b8ff05a5f43fe public -- ConceptDomainClass

DataDomainClass : ClassOfMixedOrderEntity
DataDomainClass = MixedOrderEntity


--  DataDomainClass withAspect DataBlock
st-325c32165eb02a4a-8f1c937168ca8195 : DataDomainClass ⊏ₐₑ DataBlock (lsuc( lzero))
st-325c32165eb02a4a-8f1c937168ca8195 = polySubTypeOf-identity

--  DataDomainClass is subTypeOf InformationDomainClass
st-325c32165eb02a4a-d6cd116d5ab97525 : DataDomainClass ⊏ₑ InformationDomainClass
st-325c32165eb02a4a-d6cd116d5ab97525 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Data Block: -}
dataBlock : ∀ {u} →  Linkage DataDomainClass (DataBlock u)
dataBlock = make_classOfRelation "Data Block" "Data Block"


-- -------------------------------------------------------------------------------------------- 
{- Sub-Data Area: -}
-- Aggregate Member : Sub-Data Area



-- Membership relation
membershipOfSubDataArea :  Linkage DataDomainClass SubDataArea
membershipOfSubDataArea = make_upwardNestingRelation "subDataArea membership" "nested subDataArea"

-- Aggregation relation
aggregationOfDataDomainClassSubDataArea :  Linkage SubDataArea DataDomainClass
aggregationOfDataDomainClassSubDataArea = make_Relation "DataDomainClass aggregation" "aggregated DataDomainClass"

{- subDataArea : derived relation obtained by composing
   membershipOfSubDataArea and aggregationOfDataDomainClassSubDataArea
   It directly links an Data Domain Class to the final aggregated DataDomainClass
   hiding the reifying SubDataArea
-}
subDataArea : Linkage DataDomainClass DataDomainClass
subDataArea = membershipOfSubDataArea  ∘  aggregationOfDataDomainClassSubDataArea



-- -------------------------------------------------------------------------------------------- 
{- Realized Concept Domain: -}
realizedConceptDomain :  Linkage DataDomainClass ConceptDomainClass
realizedConceptDomain = make_subTypeOf "Realized Concept Domain" "Realized Concept Domain"


-- -------------------------------------------------------------------------------------------- 
{- Specialized Data Area: -}
specializedDataArea :  Linkage DataDomainClass DataDomainClass
specializedDataArea = make_subTypeOf "Specialized Data Area" "Specialized Data Area"

postulate -- specializedDataArea is subTypeOf specializedInformationDomain
  st-325a376f66f346b3-325a380a66f34efb  : specializedDataArea  ⊏⋆ᵣ  specializedInformationDomain
