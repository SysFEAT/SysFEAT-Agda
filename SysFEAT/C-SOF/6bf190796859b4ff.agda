{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Dictionary Block: 
A Business Dictionary Block is an Information Block defined in the scope of a Business Dictionary .Business Dictionary Blocks range from Conceptual Information Assets to Concept Domain Maps..Conceptual Information Assets are managed in Data Catalogs.

Documentation : https://framework.sysfeat.com/pages/6bf190796859b4ff.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.6bf190796859b4ff where -- ========== BusinessDictionaryBlock

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5a9ea68513ced public -- BuildingBlock

BusinessDictionaryBlock : ∀ (u : Level) → ClassOfMixedOrderEntity u
BusinessDictionaryBlock u = MixedOrderEntity u


--  BusinessDictionaryBlock is subTypeOf BuildingBlock
st-6bf190796859b4ff-23d5a9ea68513ced : ∀ {u v} → BusinessDictionaryBlock u ⊏⋆ₑ BuildingBlock v
st-6bf190796859b4ff-23d5a9ea68513ced = trivialPolySubTypeOfEntity


-- == Relations =======================
