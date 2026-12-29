{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Information Dictionary: 
An Information Dictionary is a Model Package of Information Blocks used to describe an information architecture. This includes:1. Information Domain which groups Information Entitys by unit knowlege required by an Agent to operate during Behavior execution.2. Information Entity which constitute resusable unit of information that can change over time.3. Concept Property which constitue immutable characteristics of Information Entitys.Concrete implementations of Information Dictionarys are Business Dictionary, Logical Data Dictionary, etc.

Documentation : https://framework.sysfeat.com/pages/d745ed256aa38edc.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.d745ed256aa38edc where -- ========== InformationDictionary

open import Agda.Primitive
open import SysFEAT.SOF.6c5f808b68587e49 public -- InformationLexicalScope
open import SysFEAT.SOF.d745dbaa6aa3840b public -- ModelPackage
open import SysFEAT.SOF.6c5f80e468587f06 public -- InformationBlock

InformationDictionary : ClassOfAbstractEntity
InformationDictionary = AbstractEntity


--  InformationDictionary is aspectSubTypeOf InformationLexicalScope
st-d745ed256aa38edc-6c5f808b68587e49 : InformationDictionary ⊏ₐₑ InformationLexicalScope lzero
st-d745ed256aa38edc-6c5f808b68587e49 = polySubTypeOf-identity

--  InformationDictionary is subTypeOf ModelPackage
st-d745ed256aa38edc-d745dbaa6aa3840b : InformationDictionary ⊏ₑ ModelPackage
st-d745ed256aa38edc-d745dbaa6aa3840b = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Packaged Information Block: 
The set of Information Blocks packaged by an Information Dictionary.
-}
packagedInformationBlock : ∀ {u} →  Linkage InformationDictionary (InformationBlock u)
packagedInformationBlock = make_nestingRelation "Packaged Information Block" "Packaged Information Block"

postulate -- packagedInformationBlock is subTypeOf packagedAssetBlock
  st-c0ad8c416b168f58-9397bbda687781e0  : ∀ {u} → packagedInformationBlock {u}  ⊏⋆ᵣ  packagedAssetBlock {lzero} {u}
postulate -- packagedInformationBlock is subTypeOf scopedInformationBlock
  st-c0ad8c416b168f58-6c5f82aa68588092  : ∀ {u} → packagedInformationBlock {u}  ⊏⋆ᵣ  scopedInformationBlock {lzero} {u}

-- -------------------------------------------------------------------------------------------- 
{- Imported Information Dictionary: 
The Imported Information Dictionary relationship extends the Information Lexical Scope of an Information Dictionary to Information Blocks of the imported Information Dictionary.
-}
importedInformationDictionary :  Linkage InformationDictionary InformationDictionary
importedInformationDictionary = make_Relation "Imported Information Dictionary" "Imported Information Dictionary"

postulate -- importedInformationDictionary is subTypeOf importedModelContainer
  st-0f64145168598226-0eb97ce26855cf57  : importedInformationDictionary  ⊏⋆ᵣ  importedModelContainer {lsuc(lsuc(lzero))} {lsuc(lsuc(lzero))}
