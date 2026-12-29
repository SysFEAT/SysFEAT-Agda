{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Vocabulary: 
A Vocabulary is a Model Package that provides, for a given Business Dictionary, designation to concepts: Terms, Name and Synonyms.

Documentation : https://framework.sysfeat.com/pages/c0ad88b36b1689fa.htm

External references:
  OMG - SBVR - Vocabulary: https://www.omg.org/spec/SBVR/1.5/PDF#page=140
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.c0ad88b36b1689fa where -- ========== Vocabulary

open import Agda.Primitive
open import SysFEAT.UpperOntology.542599db6aa21e06 public -- ContainerPackage
open import SysFEAT.UpperOntology.3f066af36858706e public -- VocabularyBlock
open import SysFEAT.UpperOntology.c0ad7e7a6b16875d public -- SpeechCommunity

Vocabulary : ClassOfAbstractEntity
Vocabulary = AbstractEntity


--  Vocabulary is subTypeOf ContainerPackage
st-c0ad88b36b1689fa-542599db6aa21e06 : Vocabulary ⊏ₑ ContainerPackage
st-c0ad88b36b1689fa-542599db6aa21e06 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Packaged Vocabulary Block: 
The set of Vocabulary Blocks packaged by a Vocabulary.
-}
packagedVocabularyBlock : ∀ {u} →  Linkage Vocabulary (VocabularyBlock u)
packagedVocabularyBlock = make_nestingRelation "Packaged Vocabulary Block" "Packaged Vocabulary Block"

postulate -- packagedVocabularyBlock is subTypeOf packagedBuildingBlock
  st-6c5f6d3968587b98-3346a99968784284  : ∀ {u} → packagedVocabularyBlock {u}  ⊏⋆ᵣ  packagedBuildingBlock {lzero} {u}

-- -------------------------------------------------------------------------------------------- 
{- Target Speech Community: 
The set of Speech Community for which a Vocabulary is designed.
-}
targetSpeechCommunity :  Linkage Vocabulary SpeechCommunity
targetSpeechCommunity = make_meronymyRelation "Target Speech Community" "Target Speech Community"

postulate -- targetSpeechCommunity is subTypeOf meronymyRelation
  st-c0ad96656b169ade-e818e86d6ad45d7a  : targetSpeechCommunity  ⊏⋆ᵣ  meronymyRelation
