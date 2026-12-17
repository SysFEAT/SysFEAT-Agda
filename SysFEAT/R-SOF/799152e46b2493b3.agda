{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Data Map: 


Documentation : https://framework.sysfeat.com/pages/799152e46b2493b3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.799152e46b2493b3 where -- ========== DataMap

open import Agda.Primitive
open import SysFEAT.SOF.00330ffb6ae2806c public -- InformationDomainMap
open import SysFEAT.R-SOF.799153596b249724 public -- DataDomainFamily

DataMap : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
DataMap u = MetaClass (lsuc  u)


--  DataMap is subTypeOf InformationDomainMap
st-799152e46b2493b3-00330ffb6ae2806c : ∀ {u v} → DataMap u ⊏⋆ₑ InformationDomainMap v
st-799152e46b2493b3-00330ffb6ae2806c = trivialPolySubTypeOfEntity

--  DataMap is subTypeOf DataDomainFamily
st-799152e46b2493b3-799153596b249724 : ∀ {u v} → DataMap u ⊏⋆ₑ DataDomainFamily v
st-799152e46b2493b3-799153596b249724 = trivialPolySubTypeOfEntity


-- == Relations =======================
