{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Concept Domain Class: 
A Concept Domain Class is a subset of the Concepts of a Business Dictionary that are relevant to an Operating Domain.For instance, a  Sales Concept Domain  comprises at least the Concepts of  Customer  and  Order  while a standard  Marketing Concept Domain  comprises at least the Concepts of  Market Segment ,  Product  and  Value Proposition .

Documentation : https://framework.sysfeat.com/pages/203b8ff05a5f43fe.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.203b8ff05a5f43fe where -- ========== ConceptDomainClass

open import Agda.Primitive
open import SysFEAT.C-SOF.6bf190796859b4ff public -- BusinessDictionaryBlock
open import SysFEAT.SOF.d6cd116d5ab97525 public -- InformationDomainClass
open import SysFEAT.C-SOF.855a863b6ae3778d public -- ConceptDomain

ConceptDomainClass : IndividualMetaClass
ConceptDomainClass = ClassOfIndividual


--  ConceptDomainClass is aspectSubTypeOf BusinessDictionaryBlock
st-203b8ff05a5f43fe-6bf190796859b4ff : ConceptDomainClass ⊏ₐₑ BusinessDictionaryBlock (lsuc( lzero))
st-203b8ff05a5f43fe-6bf190796859b4ff = polySubTypeOf-identity

--  ConceptDomainClass is subTypeOf InformationDomainClass
st-203b8ff05a5f43fe-d6cd116d5ab97525 : ConceptDomainClass ⊏ₑ InformationDomainClass
st-203b8ff05a5f43fe-d6cd116d5ab97525 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Concept Domain: -}
conceptDomain : ∀ {u} →  Linkage ConceptDomainClass (ConceptDomain u)
conceptDomain = make_classOfRelation "Concept Domain" "Concept Domain"

