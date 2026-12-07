{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Vocabulary Block: 
A Vocabulary Block is a Model Building Block used in the designation of Conceptual Elements.

Documentation : https://framework.sysfeat.com/pages/3f066af36858706e.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.3f066af36858706e where -- ========== VocabularyBlock

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5a9ea68513ced public -- BuildingBlock

VocabularyBlock : ∀ (u : Level) → ClassOfMixedOrderEntity u
VocabularyBlock u = MixedOrderEntity u


--  VocabularyBlock is subTypeOf BuildingBlock
st-3f066af36858706e-23d5a9ea68513ced : ∀ {u v} → VocabularyBlock u ⊏⋆ₑ BuildingBlock v
st-3f066af36858706e-23d5a9ea68513ced = trivialPolySubTypeOfEntity


-- == Relations =======================
