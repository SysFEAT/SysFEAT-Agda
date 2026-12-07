{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Concept Domain: 
A Concept Domain is a functional grouping of Conceptual Entity that are relevant to an Operating Domain.For instance, a  Sales Concept Domain  comprises at least the Concepts of  Customer  and  Order  while a standard  Marketing Concept Domain  comprises at least the Concepts of  Market Segment ,  Product  and  Value Proposition .

Documentation : https://framework.sysfeat.com/pages/855a863b6ae3778d.htm

External references:
  DDD - Bounded Context: https://www.dddcommunity.org/resources/ddd_terms?boundedcontext
  Martin Fowler - BoundedContext.html: https://martinfowler.com/bliki/BoundedContext.html
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.855a863b6ae3778d where -- ========== ConceptDomain

open import Agda.Primitive
open import SysFEAT.SOF.cd90e5976ae187c0 public -- InformationDomain
open import SysFEAT.C-SOF.6bf190796859b4ff public -- BusinessDictionaryBlock
open import SysFEAT.C-SOF.229b34eb5b3f79d2 public -- ConceptualEntity

ConceptDomain : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
ConceptDomain u = MetaClass (lsuc  u)


--  ConceptDomain is subTypeOf InformationDomain
st-855a863b6ae3778d-cd90e5976ae187c0 : ∀ {u v} → ConceptDomain u ⊏⋆ₑ InformationDomain v
st-855a863b6ae3778d-cd90e5976ae187c0 = trivialPolySubTypeOfEntity

--  ConceptDomain is subTypeOf BusinessDictionaryBlock
st-855a863b6ae3778d-6bf190796859b4ff : ∀ {u v} → ConceptDomain u ⊏⋆ₑ BusinessDictionaryBlock (lsuc(lsuc(lsuc( v))))
st-855a863b6ae3778d-6bf190796859b4ff = trivialPolySubTypeOfEntity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Member Entity: -}
memberEntity : ∀ {u} →  Linkage (ConceptDomain u) ConceptualEntity
memberEntity = make_classOfRelation "Member Entity" "Member Entity"

postulate -- memberEntity is subTypeOf memberInformationAsset
  st-855a870b6ae37d22-cd90e5d46ae18892  : ∀ {u} → memberEntity {u}  ⊏⋆ᵣ  memberInformationAsset {u}
