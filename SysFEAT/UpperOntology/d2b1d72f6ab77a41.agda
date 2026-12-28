{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Language: 
A Language is system of Concept Designation used to name things in a particular discipline.

Documentation : https://framework.sysfeat.com/pages/d2b1d72f6ab77a41.htm

External references:
  OMG - SBVR - Language: https://www.omg.org/spec/SBVR/1.5/PDF#page=52
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.d2b1d72f6ab77a41 where -- ========== Language

open import Agda.Primitive
open import SysFEAT.UpperOntology.3f066af36858706e public -- VocabularyBlock
open import SysFEAT.UpperOntology.3aca55ee6aa645c2 public -- ClassOfAbstractEntity

Language : AbstractEntityMetaClass
Language = ClassOfAbstractEntity


--  Language is aspectSubTypeOf VocabularyBlock
st-d2b1d72f6ab77a41-3f066af36858706e : Language ⊏ₐₑ VocabularyBlock (lsuc( lzero))
st-d2b1d72f6ab77a41-3f066af36858706e = polySubTypeOf-identity

--  Language is subTypeOf ClassOfAbstractEntity
st-d2b1d72f6ab77a41-3aca55ee6aa645c2 : Language ⊏ₑ ClassOfAbstractEntity
st-d2b1d72f6ab77a41-3aca55ee6aa645c2 = polySubTypeOf-identity


