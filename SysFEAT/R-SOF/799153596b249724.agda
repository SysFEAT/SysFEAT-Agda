{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Domain Family: 


Documentation : https://framework.sysfeat.com/pages/799153596b249724.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.799153596b249724 where -- ========== DataDomainFamily

open import Agda.Primitive
open import SysFEAT.R-SOF.8f1c937168ca8195 public -- DataBlock
open import SysFEAT.SOF.003315fd6ae286f1 public -- InformationDomainFamily

DataDomainFamily : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
DataDomainFamily u = MetaClass (lsuc  u)


--  DataDomainFamily is subTypeOf DataBlock
st-799153596b249724-8f1c937168ca8195 : ∀ {u v} → DataDomainFamily u ⊏⋆ₑ DataBlock (lsuc(lsuc(lsuc( v))))
st-799153596b249724-8f1c937168ca8195 = trivialPolySubTypeOfEntity

--  DataDomainFamily is subTypeOf InformationDomainFamily
st-799153596b249724-003315fd6ae286f1 : ∀ {u v} → DataDomainFamily u ⊏⋆ₑ InformationDomainFamily v
st-799153596b249724-003315fd6ae286f1 = trivialPolySubTypeOfEntity


