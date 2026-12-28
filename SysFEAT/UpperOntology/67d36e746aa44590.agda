{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Term: 
A Term is word or expression used to designate an Element in the context of a Vocabulary.

Documentation : https://framework.sysfeat.com/pages/67d36e746aa44590.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.67d36e746aa44590 where -- ========== Term

open import Agda.Primitive
open import SysFEAT.UpperOntology.3f066af36858706e public -- VocabularyBlock
open import SysFEAT.UpperOntology.3aca55ee6aa645c2 public -- ClassOfAbstractEntity

Term : AbstractEntityMetaClass
Term = ClassOfAbstractEntity


--  Term is aspectSubTypeOf VocabularyBlock
st-67d36e746aa44590-3f066af36858706e : Term ⊏ₐₑ VocabularyBlock (lsuc( lzero))
st-67d36e746aa44590-3f066af36858706e = polySubTypeOf-identity

--  Term is subTypeOf ClassOfAbstractEntity
st-67d36e746aa44590-3aca55ee6aa645c2 : Term ⊏ₑ ClassOfAbstractEntity
st-67d36e746aa44590-3aca55ee6aa645c2 = polySubTypeOf-identity


