{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Synonym: 
A Synonym is an alternative Designation for a given Dictionary Vocabulary.

Documentation : https://framework.sysfeat.com/pages/d2b109d66ab87e76.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.d2b109d66ab87e76 where -- ========== Synonym

open import Agda.Primitive
open import SysFEAT.UpperOntology.d2b1d3fd6ab779a3 public -- Designation
open import SysFEAT.UpperOntology.23d5249e68510ff9 public -- Element

Synonym : AbstractEntityMetaClass
Synonym = ClassOfAbstractEntity


--  Synonym is subTypeOf Designation
st-d2b109d66ab87e76-d2b1d3fd6ab779a3 : Synonym ⊏ₑ Designation
st-d2b109d66ab87e76-d2b1d3fd6ab779a3 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Synonym: -}
synonym : ∀ {u} →  Linkage Synonym (Element u)
synonym = make_classOfRelation "Synonym" "Synonym"

postulate -- synonym is subTypeOf designation
  st-4aebdd71696420d6-4aebdcf669642033  : ∀ {u} → synonym {u}  ⊏⋆ᵣ  designation {u}
