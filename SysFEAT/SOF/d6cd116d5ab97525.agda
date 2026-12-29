{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Information Domain Class: 
An Information Domain Class is a family of Information Entity(ies) which constitutes a unit a knowlege required by an Agent Type to operate during Behavior Type execution.

Documentation : https://framework.sysfeat.com/pages/d6cd116d5ab97525.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.d6cd116d5ab97525 where -- ========== InformationDomainClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.6aa8cbcb65b32971 public -- ClassOfIndividual
open import SysFEAT.SOF.6c5f80e468587f06 public -- InformationBlock
open import SysFEAT.SOF.cd90e5976ae187c0 public -- InformationDomain

InformationDomainClass : IndividualMetaClass
InformationDomainClass = ClassOfIndividual


--  InformationDomainClass is subTypeOf ClassOfIndividual
st-d6cd116d5ab97525-6aa8cbcb65b32971 : InformationDomainClass ⊏ₑ ClassOfIndividual
st-d6cd116d5ab97525-6aa8cbcb65b32971 = polySubTypeOf-identity

--  InformationDomainClass is aspectSubTypeOf InformationBlock
st-d6cd116d5ab97525-6c5f80e468587f06 : InformationDomainClass ⊏ₐₑ InformationBlock (lsuc( lzero))
st-d6cd116d5ab97525-6c5f80e468587f06 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Information Domain: -}
informationDomain : ∀ {u} →  Linkage InformationDomainClass (InformationDomain u)
informationDomain = make_classOfRelation "Information Domain" "Information Domain"


-- -------------------------------------------------------------------------------------------- 
{- Specialized Information Domain: -}
specializedInformationDomain :  Linkage InformationDomainClass InformationDomainClass
specializedInformationDomain = make_subTypeOf "Specialized Information Domain" "Specialized Information Domain"

postulate -- specializedInformationDomain is subTypeOf subTypeOfEntity
  st-325a380a66f34efb-8336837268e9448b  : specializedInformationDomain  ⊏⋆ᵣ  subTypeOfEntity {lzero}
