{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Speech Community: 
A group of people for whom one or more Vocabulary are designed.

Documentation : https://framework.sysfeat.com/pages/c0ad7e7a6b16875d.htm

External references:
  OMG - SBVR - Speech Community: https://www.omg.org/spec/SBVR/1.5/PDF#page=52
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.c0ad7e7a6b16875d where -- ========== SpeechCommunity

open import Agda.Primitive
open import SysFEAT.UpperOntology.3f066af36858706e public -- VocabularyBlock
open import SysFEAT.UpperOntology.3aca52346aa6418d public -- AbstractEntity

SpeechCommunity : ClassOfAbstractEntity
SpeechCommunity = AbstractEntity


--  SpeechCommunity is aspectSubTypeOf VocabularyBlock
st-c0ad7e7a6b16875d-3f066af36858706e : SpeechCommunity ⊏ₐₑ VocabularyBlock lzero
st-c0ad7e7a6b16875d-3f066af36858706e = polySubTypeOf-identity

--  SpeechCommunity is subTypeOf AbstractEntity
st-c0ad7e7a6b16875d-3aca52346aa6418d : SpeechCommunity ⊏ₑ AbstractEntity
st-c0ad7e7a6b16875d-3aca52346aa6418d = polySubTypeOf-identity


