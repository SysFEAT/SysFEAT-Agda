{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Name: 
A Name is a preferred Designation for an Element in a given Dictionary Vocabulary.

Documentation : https://framework.sysfeat.com/pages/d2b1093d6ab87cad.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.d2b1093d6ab87cad where -- ========== Name

open import Agda.Primitive
open import SysFEAT.UpperOntology.d2b1d3fd6ab779a3 public -- Designation
open import SysFEAT.UpperOntology.23d5249e68510ff9 public -- Element

Name : AbstractEntityMetaClass
Name = ClassOfAbstractEntity


--  Name is subTypeOf Designation
st-d2b1093d6ab87cad-d2b1d3fd6ab779a3 : Name ⊏ₑ Designation
st-d2b1093d6ab87cad-d2b1d3fd6ab779a3 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Named Element: -}
namedElement : ∀ {u} →  Linkage Name (Element u)
namedElement = make_classOfRelation "Named Element" "Named Element"

postulate -- namedElement is subTypeOf designation
  st-4aebdcae69641fd4-4aebdcf669642033  : ∀ {u} → namedElement {u}  ⊏⋆ᵣ  designation {u}
