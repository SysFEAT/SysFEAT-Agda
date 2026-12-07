{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Reflexive Knowledge Graph: 
The Reflexive Knowledge Graph domain defines the top level constructs of Entitys, Relations, their multi-level classification and mereological relationships.It forms the second layer of SysFEATs graph architecture. In this domain, Relations are refied as first class Elements, allowing them to be further described and qualified.Multi-level classification is implemented by PowerTyping, which enables open and flexible meta-modeling capabilities, This includes support for:1) Reflexive meta-modeling,  for example allowing Meta-Class to be an instance of itself.2) Pattern based meta-modeling relying on Mixed-Order Entitys that can span accross meta-ordering levels.3) Categorization of  Concept Classes thought Family Meta-Classes.Powertyping also applies to relationships, including the Holonymy Relation.This design grounds the Reflexive Knowledge Graph in non-well-founded set theory, ensuring consistency in circular and self-referential structures (see associated external references).The 4D Composite Knowledge Graph provides additional structuring of Entitys and Relations by implementing the Compositionality pattern which establishes the concepts of dynamic locality and connections.

Documentation : https://framework.sysfeat.com/pages/e278fa2568f06541.htm

External references:
  OpenGroup - ArchiMate - Top Level Language Structure: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Language-Structure.html#sec-Top-Level-Language-Structure
  Matthew West - Ontology meets Business - Non well founded sets: ../resources/external-references/Matthew-West-2009_Ontology-meets-business.pdf#page=26
  BORO Research - Unification of Types and Multi-Level Modeling: https://research.borosolutions.net/kcl-2024-unification-types-multi-level-modeling-introduction/
  Survey of Classification Modeling in Software & Systems Modeling: https://doi.org/10.1007/s10270-016-0521-5
  Multi-level conceptual modeling: Theory, language and application: https://ris.utwente.nl/ws/portalfiles/portal/359288948/1-s2.0-S0169023X21000215-main.pdf
  SysFEAT-TheoraticalFoundations-MultiLevelModeling.pdf: ../resources/framework/SysFEAT-TheoraticalFoundations-MultiLevelModeling.pdf
  Wordnet - Semantics: https://en-word.net/ili/i67948
  WordNet - Abstraction: https://en-word.net/ili/i67636
  Stanford Encyclopedia of Philosophy - Non-wellfounded set theory: https://plato.stanford.edu/entries/nonwellfounded-set-theory/#1
  CycProject 2005 - Instances of instances modeled via higher-order-classes: ../resources/external-references/CycProject-2005-Instances_of_instances_modeled_via_higher-order-classes.pdf#page=1
  WordNet - Typology: https://en-word.net/ili/i40713
  SysFEAT-TheoraticalFoundations-LocalityPrinciple.pdf: ../resources/framework/SysFEAT-TheoraticalFoundations-LocalityPrinciple.pdf
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.UpperOntology.sysfeat-domain-e278fa2568f06541 where -- ========== Reflexive Knowledge Graph

open import SysFEAT.SOF.sysfeat-domain-0c450d696a031e95 public -- Systemic and Conceptualization Levels
open import SysFEAT.UpperOntology.sysfeat-domain-ae26f9c25acd52d4 public -- Predication Substrate

open import SysFEAT.UpperOntology.e27801e868f17024 public -- Meta-Class
open import SysFEAT.UpperOntology.dc9c0cbb6acd4ee9 public -- N-Plus Order Entity
open import SysFEAT.UpperOntology.c463c6106aa23c35 public -- First Order Class
open import SysFEAT.UpperOntology.f88216e76af71a76 public -- Concept MetaClass
open import SysFEAT.UpperOntology.6ef572f868f1366f public -- Mixed-Order Entity
open import SysFEAT.UpperOntology.7d35645c68f37329 public -- Class of Ordered Entity
open import SysFEAT.UpperOntology.5425a2df6aa225cf public -- First Order Entity
open import SysFEAT.UpperOntology.d9cce4e96937128c public -- Ordered Meta-Class
open import SysFEAT.UpperOntology.0dd6b365690d316b public -- Ordered Entity
open import SysFEAT.UpperOntology.308c3b3868e9141e public -- Class of Mixed-Order Entity
open import SysFEAT.UpperOntology.220d23706ad71311 public -- Categorization Schema
open import SysFEAT.UpperOntology.629565166ad71b60 public -- Concept Category Type
open import SysFEAT.UpperOntology.a599a7e46aa370fb public -- Second Order Class
open import SysFEAT.UpperOntology.ad05c1986ae142c1 public -- Enumerated Family
open import SysFEAT.UpperOntology.bab6c7346ad70999 public -- Third Order Class
open import SysFEAT.UpperOntology.7e34d3b16af13983 public -- Family Meta-Class
open import SysFEAT.UpperOntology.8d1fa46c6ae82899 public -- Concept Class
open import SysFEAT.UpperOntology.f882bd9d6afa3429 public -- Concept Category
open import SysFEAT.UpperOntology.d85f0b3a6afb699b public -- Categorization Family
open import SysFEAT.UpperOntology.d9cce31f69371045 public -- Mixed-Order MetaClass
open import SysFEAT.UpperOntology.a39aaa7f685e5118 public -- Lexical Scope
open import SysFEAT.UpperOntology.e8b2f7c7673d36d1 public -- Entity
open import SysFEAT.UpperOntology.20702bc568e969f4 public -- Class of Entity
open import SysFEAT.UpperOntology.308c3b3868e9141e public -- Class of Mixed-Order Entity
