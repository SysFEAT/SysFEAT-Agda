{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Dictionary: 
A Business Dictionary is a cluster of Business Dictionary Blocks whose existence and meaning are defined by the Business Dictionary.It comprises the Concepts,  Event Concepts along with Vocabularys used to describe this branch of knowledge or discipline.A Business Dictionary is both:1. A lexical scope (Information Dictionary): the meaning of a Business Dictionary Block can only be determined by the Business Dictionary where it was created.2. A universe of discourse: the complete range of Conceptual Objects that are expressed, assumed, or implied in a branch of knowledge, a discipline or a field of study.3. A Vocabulary acting as the default Vocabulary.Examples:- The Harward Medical Dictionary of Health Terms

Documentation : https://framework.sysfeat.com/pages/67d3688d6aa43c12.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.67d3688d6aa43c12 where -- ========== BusinessDictionary

open import Agda.Primitive
open import SysFEAT.UpperOntology.c0ad88b36b1689fa public -- Vocabulary
open import SysFEAT.SOF.d745ed256aa38edc public -- InformationDictionary
open import SysFEAT.UpperOntology.c0ad97886b169dfa public -- CommunityVocabulary
open import SysFEAT.C-SOF.6bf190796859b4ff public -- BusinessDictionaryBlock

BusinessDictionary : ClassOfAbstractEntity
BusinessDictionary = AbstractEntity


--  BusinessDictionary is subTypeOf Vocabulary
st-67d3688d6aa43c12-c0ad88b36b1689fa : BusinessDictionary ⊏ₑ Vocabulary
st-67d3688d6aa43c12-c0ad88b36b1689fa = polySubTypeOf-identity

--  BusinessDictionary is subTypeOf InformationDictionary
st-67d3688d6aa43c12-d745ed256aa38edc : BusinessDictionary ⊏ₑ InformationDictionary
st-67d3688d6aa43c12-d745ed256aa38edc = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Sub Vocabulary: -}
subVocabulary :  Linkage BusinessDictionary CommunityVocabulary
subVocabulary = make_holonymyRelation "Sub Vocabulary" "Sub Vocabulary"

postulate -- subVocabulary is subTypeOf nestingRelation
  st-c0ad9af16b16a1e2-02a506a968540333  : subVocabulary  ⊏⋆ᵣ  nestingRelation {lzero} {lzero}
postulate -- subVocabulary is subTypeOf holonymyRelation
  st-c0ad9af16b16a1e2-f626f77b6ad475d4  : subVocabulary  ⊏⋆ᵣ  holonymyRelation

-- -------------------------------------------------------------------------------------------- 
{- Imported Business Dictionary: 
The Imported Business Dictionary relationship extends the Dictionary Lexical Scope of a Business Dictionary to Business Dictionary Blocks of the imported Business Dictionary.
-}
importedBusinessDictionary :  Linkage BusinessDictionary BusinessDictionary
importedBusinessDictionary = make_Relation "Imported Business Dictionary" "Imported Business Dictionary"

postulate -- importedBusinessDictionary is subTypeOf importedInformationDictionary
  st-6bf19cf86859bd39-0f64145168598226  : importedBusinessDictionary  ⊏⋆ᵣ  importedInformationDictionary

-- -------------------------------------------------------------------------------------------- 
{- Packaged Dictionary Asset: 
The set of Business Dictionary Blocks packaged by a Business Dictionary.
-}
packagedDictionaryAsset : ∀ {u} →  Linkage BusinessDictionary (BusinessDictionaryBlock u)
packagedDictionaryAsset = make_nestingRelation "Packaged Dictionary Asset" "Packaged Dictionary Asset"

postulate -- packagedDictionaryAsset is subTypeOf approvedEpic
  st-9397da2b6877c770-9674a5826036a844  : packagedDictionaryAsset {lsuc(lzero)}  ⊏⋆ᵣ  approvedEpic
