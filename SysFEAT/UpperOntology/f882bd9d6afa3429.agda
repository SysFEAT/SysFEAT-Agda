
{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Concept Category:
A Concept Category is a Class of Entity, typically used to group or organize collections of Class of Entitys that share some structural, relational, or definitional property. 
Micro Operating Asset, Mezzo Operating Asset and Macro Operating Asset are categorization of Operating Assets.

Documentation : https://framework.sysfeat.com/pages/f882bd9d6afa3429.htm

External references:
  CycProject 2005 - At Least Nth-Order Class                        : https://framework.sysfeat.com/resources/external-references/CycProject-2005-Instances_of_instances_modeled_via_higher-order-classes.pdf#page=7
  Stanford Encyclopedia of Philosophy - Non-wellfounded set theory  : https://plato.stanford.edu/entries/nonwellfounded-set-theory/#1
  Survey of Classification Modeling in Software & Systems Modeling  : https://doi.org/10.1007/s10270-016-0521-5
  BORO Research - Unification of Types and Multi-Level Modeling     : https://research.borosolutions.net/kcl-2024-unification-types-multi-level-modeling-introduction/
  Multi-level conceptual modeling: Theory, language and application : https://ris.utwente.nl/ws/portalfiles/portal/359288948/1-s2.0-S0169023X21000215-main.pdf
  SysFEAT - TheoraticalFoundations- Multilevel Modeling             : https://framework.sysfeat.com/resources/framework/SysFEAT-TheoraticalFoundations-MultiLevelModeling.pdf

 - ============================== -}

{-# OPTIONS --safe --cubical --guardedness #-}

module SysFEAT.UpperOntology.f882bd9d6afa3429 where -- ============ ConceptCategory

open import SysFEAT.UpperOntology.e8b2f7c7673d36d1 public -- Entity and Relation
open import SysFEAT.UpperOntology.629565166ad71b60 public --  ConceptCategoryType

-- ============================================================
-- I. Concept definition
-- ============================================================ 
ConceptCategory : (u : Level) → ConceptCategoryType u
ConceptCategory u = ClassOfEntity u

-- ConceptCategoryMetaClass isSubTypeOf MetaClass
d85fde136afa497e : ∀ {u} → (ConceptCategory u) ⊏ₑ (ClassOfEntity u)
d85fde136afa497e {u} = polySubTypeOf-identity

-- ConceptCategory isPowerInstanceOf ConceptCategoryType
d85fe45c6afa4d94 :  ∀ {u} → (ConceptCategory u) ∷ₚₑ (ConceptCategoryType u)
d85fe45c6afa4d94  = powerInstanceOfEntity-fromCoercion (λ A → Lift _ A)


