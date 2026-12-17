{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Domain: 


Documentation : https://framework.sysfeat.com/pages/799154ef6b249b0f.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.799154ef6b249b0f where -- ========== DataDomain

open import Agda.Primitive
open import SysFEAT.R-SOF.8f1c937168ca8195 public -- DataBlock
open import SysFEAT.SOF.cd90e5976ae187c0 public -- InformationDomain

DataDomain : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
DataDomain u = MetaClass (lsuc  u)


--  DataDomain is subTypeOf DataBlock
st-799154ef6b249b0f-8f1c937168ca8195 : ∀ {u v} → DataDomain u ⊏⋆ₑ DataBlock (lsuc(lsuc(lsuc( v))))
st-799154ef6b249b0f-8f1c937168ca8195 = trivialPolySubTypeOfEntity

--  DataDomain is subTypeOf InformationDomain
st-799154ef6b249b0f-cd90e5976ae187c0 : ∀ {u v} → DataDomain u ⊏⋆ₑ InformationDomain v
st-799154ef6b249b0f-cd90e5976ae187c0 = trivialPolySubTypeOfEntity


