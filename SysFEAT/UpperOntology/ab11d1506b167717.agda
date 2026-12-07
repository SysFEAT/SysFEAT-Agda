{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Dictionary: 
A Dictionary is a Container Package associated whose existence and meaning are defined by the Business Dictionary.It comprises the Concepts,  Event Concepts along with Vocabularys used to describe this branch of knowledge or discipline.A Business Dictionary is both:1. A lexical scope (Information Lexical Scope): the meaning of a Business Dictionary Block can only be determined by the Business Dictionary where it was created.2. A universe of discourse: the complete range of Conceptual Objects that are expressed, assumed, or implied in a branch of knowledge, a discipline or a field of study.3. A Vocabulary acting as the default Vocabulary.Examples:- The Harward Medical Dictionary of Health Terms

Documentation : https://framework.sysfeat.com/pages/ab11d1506b167717.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.ab11d1506b167717 where -- ========== Dictionary

open import Agda.Primitive
open import SysFEAT.UpperOntology.542599db6aa21e06 public -- ContainerPackage

Dictionary : ClassOfAbstractEntity
Dictionary = AbstractEntity


--  Dictionary is subTypeOf ContainerPackage
st-ab11d1506b167717-542599db6aa21e06 : Dictionary ⊏ₑ ContainerPackage
st-ab11d1506b167717-542599db6aa21e06 = polySubTypeOf-identity


-- == Relations =======================
