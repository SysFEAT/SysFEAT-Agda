{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Community Vocabulary: 
A Community Vocabulary is a Sub Vocabulary of a Business Dictionary.

Documentation : https://framework.sysfeat.com/pages/c0ad97886b169dfa.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.c0ad97886b169dfa where -- ========== CommunityVocabulary

open import Agda.Primitive
open import SysFEAT.UpperOntology.c0ad88b36b1689fa public -- Vocabulary

CommunityVocabulary : ClassOfAbstractEntity
CommunityVocabulary = AbstractEntity


--  CommunityVocabulary is subTypeOf Vocabulary
st-c0ad97886b169dfa-c0ad88b36b1689fa : CommunityVocabulary ⊏ₑ Vocabulary
st-c0ad97886b169dfa-c0ad88b36b1689fa = polySubTypeOf-identity


-- == Relations =======================
