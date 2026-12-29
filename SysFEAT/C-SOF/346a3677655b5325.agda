{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Individual: 
A Conceptual Individual is the representation of any actual tangible or intanglible resource, or its respective state, that is critical for comprehending an enterprise, including its data, resources, and activities.

Documentation : https://framework.sysfeat.com/pages/346a3677655b5325.htm

External references:
  OMG - UAF - OperationalInformation: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#OperationalInformation
  Russell Ackoff - Choice & Communication - Concept: ../resources/external-references/Ackoff-1967-Choice-Communication-and-Conflict.pdf#Concept
  OMG - BACM - Business Object: https://www.omg.org/spec/BACM/1.0/PDF#page=47
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.346a3677655b5325 where -- ========== ConceptualIndividual

open import Agda.Primitive
open import SysFEAT.SOF.a04ea65b6ae745ef public -- ConceptualLevel
open import SysFEAT.C-SOF.6bf190796859b4ff public -- BusinessDictionaryBlock
open import SysFEAT.SOF.ebcfaeac5ad76ed7 public -- IndividualAsset
open import SysFEAT.C-SOF.190c2cd368965534 public -- ConceptProperty

ConceptualIndividual : AssetType
ConceptualIndividual = IndividualAsset


--  ConceptualIndividual is aspectSubTypeOf ConceptualLevel
st-346a3677655b5325-a04ea65b6ae745ef : ConceptualIndividual ⊏ₐₑ ConceptualLevel lzero
st-346a3677655b5325-a04ea65b6ae745ef = polySubTypeOf-identity

--  ConceptualIndividual is aspectSubTypeOf BusinessDictionaryBlock
st-346a3677655b5325-6bf190796859b4ff : ConceptualIndividual ⊏ₐₑ BusinessDictionaryBlock lzero
st-346a3677655b5325-6bf190796859b4ff = polySubTypeOf-identity

--  ConceptualIndividual is subTypeOf IndividualAsset
st-346a3677655b5325-ebcfaeac5ad76ed7 : ConceptualIndividual ⊏ₑ IndividualAsset
st-346a3677655b5325-ebcfaeac5ad76ed7 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Qualifying Concept Property: -}
qualifyingConceptProperty :  Linkage ConceptualIndividual ConceptProperty
qualifyingConceptProperty = make_instanceOf "Qualifying Concept Property" "Qualifying Concept Property"

