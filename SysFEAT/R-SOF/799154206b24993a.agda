{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Domain Group: 


Documentation : https://framework.sysfeat.com/pages/799154206b24993a.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.799154206b24993a where -- ========== DataDomainGroup

open import Agda.Primitive
open import SysFEAT.SOF.00330ec96ae27ee9 public -- InformationDomainGroup
open import SysFEAT.R-SOF.799153596b249724 public -- DataDomainFamily

DataDomainGroup : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
DataDomainGroup u = MetaClass (lsuc  u)


--  DataDomainGroup is subTypeOf InformationDomainGroup
st-799154206b24993a-00330ec96ae27ee9 : ∀ {u v} → DataDomainGroup u ⊏⋆ₑ InformationDomainGroup v
st-799154206b24993a-00330ec96ae27ee9 = trivialPolySubTypeOfEntity

--  DataDomainGroup is subTypeOf DataDomainFamily
st-799154206b24993a-799153596b249724 : ∀ {u v} → DataDomainGroup u ⊏⋆ₑ DataDomainFamily v
st-799154206b24993a-799153596b249724 = trivialPolySubTypeOfEntity


