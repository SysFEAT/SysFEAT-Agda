{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Designation: 
In a given Vocabulary, a Designation is a terminological representation that associates a Term to its corresponding Element.Example:The term  Effeil Tower  is used in English to designate the metalic tower located near the Seine, constructed by Gustave Eiffel.

Documentation : https://framework.sysfeat.com/pages/d2b1d3fd6ab779a3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.d2b1d3fd6ab779a3 where -- ========== Designation

open import Agda.Primitive
open import SysFEAT.UpperOntology.3f066af36858706e public -- VocabularyBlock
open import SysFEAT.UpperOntology.3aca55ee6aa645c2 public -- ClassOfAbstractEntity
open import SysFEAT.UpperOntology.67d36e746aa44590 public -- Term
open import SysFEAT.UpperOntology.d2b1d72f6ab77a41 public -- Language
open import SysFEAT.UpperOntology.23d5249e68510ff9 public -- Element

Designation : AbstractEntityMetaClass
Designation = ClassOfAbstractEntity


--  Designation is aspectSubTypeOf VocabularyBlock
st-d2b1d3fd6ab779a3-3f066af36858706e : Designation ⊏ₐₑ VocabularyBlock (lsuc( lzero))
st-d2b1d3fd6ab779a3-3f066af36858706e = polySubTypeOf-identity

--  Designation is subTypeOf ClassOfAbstractEntity
st-d2b1d3fd6ab779a3-3aca55ee6aa645c2 : Designation ⊏ₑ ClassOfAbstractEntity
st-d2b1d3fd6ab779a3-3aca55ee6aa645c2 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Designating Term: -}
designatingTerm :  Linkage Designation Term
designatingTerm = make_classOfRelation "Designating Term" "Designating Term"

postulate -- designatingTerm is subTypeOf existentialDependency
  st-67d373756aa44bf1-cbfce7da685358e9  : designatingTerm  ⊏⋆ᵣ  existentialDependency {lsuc(lzero)} {lsuc(lzero)}

-- -------------------------------------------------------------------------------------------- 
{- Designation Language: 
The Language is which the designation is expressed.
-}
designationLanguage :  Linkage Designation Language
designationLanguage = make_classOfMeronymy "Designation Language" "Designation Language"

postulate -- designationLanguage is subTypeOf existentialDependency
  st-3d83bf246ad52159-cbfce7da685358e9  : designationLanguage  ⊏⋆ᵣ  existentialDependency {lsuc(lzero)} {lsuc(lzero)}
postulate -- designationLanguage is subTypeOf classOfMeronymy
  st-3d83bf246ad52159-031e09dc6ad586c4  : designationLanguage  ⊏⋆ᵣ  classOfMeronymy

-- -------------------------------------------------------------------------------------------- 
{- Designation: -}
designation : ∀ {u} →  Linkage Designation (Element u)
designation = make_classOfRelation "Designation" "Designation"

postulate -- designation is subTypeOf existentialDependency
  st-4aebdcf669642033-cbfce7da685358e9  : ∀ {u} → designation {u}  ⊏⋆ᵣ  existentialDependency {lsuc(lzero)} {u}
