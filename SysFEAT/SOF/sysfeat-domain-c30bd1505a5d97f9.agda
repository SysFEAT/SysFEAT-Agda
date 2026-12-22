{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Architecture Assets and Properties: 
The Architecture Assets and Properties domain defines top level constructs used in enterprise architecting: Asset Types, Asset Categorization Schema(ies), Asset Property(ies).

Documentation : https://framework.sysfeat.com/pages/c30bd1505a5d97f9.htm

External references:
  OpenGroup - TOGAF - Architecture Building Blocks: https://pubs.opengroup.org/togaf-standard/architecture-content/chap04.html#tag_04_02_01
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.SOF.sysfeat-domain-c30bd1505a5d97f9 where -- ========== Architecture Assets and Properties

open import SysFEAT.SOF.sysfeat-domain-d6cd2c8b5ab98da5 public -- Information Assets
open import SysFEAT.UpperOntology.sysfeat-domain-3aca56b16aa64950 public -- Abstract Knowledge Graph
open import SysFEAT.SOF.sysfeat-domain-02af0a4b5a182417 public -- SOF - System Operating Framework
open import SysFEAT.UpperOntology.sysfeat-domain-e278fa2568f06541 public -- Reflexive Knowledge Graph
open import SysFEAT.SOF.sysfeat-domain-ab6f7f85681a69f1 public -- Architecture Packages
open import SysFEAT.SOF.sysfeat-domain-af4db12d62993434 public -- Model Block Packaging
open import SysFEAT.UpperOntology.sysfeat-domain-fb342c5665561f29 public -- 4D Composite Knowledge Graph

open import SysFEAT.SOF.8d5e986f552e28d5 public -- Location
open import SysFEAT.SOF.1a461b676afb4ec5 public -- Asset Category
open import SysFEAT.SOF.0e0c15616afb4b13 public -- Asset Category Family
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- Asset Type
open import SysFEAT.SOF.ebcfaeac5ad76ed7 public -- Individual Asset
open import SysFEAT.SOF.515c6a856893324e public -- Asset Property
open import SysFEAT.SOF.4efc6b346ae48db7 public -- Asset Category Type
open import SysFEAT.SOF.f69620466a0f9c2f public -- Asset Categorization Schema
open import SysFEAT.SOF.31cf36be6ad16caa public -- Period
open import SysFEAT.SOF.31cf367c6ad16c33 public -- Period Type
open import SysFEAT.SOF.1a4648986afb7cd2 public -- Policy Category
open import SysFEAT.SOF.6f9c71356a0f3116 public -- Measurement Schema
open import SysFEAT.SOF.7e3474f06af36c2f public -- Policy Category Type
open import SysFEAT.SOF.4efc6c5b6ae48f78 public -- Condition Category
open import SysFEAT.SOF.4efc76226ae49da5 public -- Measurement Category
open import SysFEAT.SOF.4efc77266ae49efb public -- Environmental Category
open import SysFEAT.SOF.83f88fd567406e53 public -- Asset Property Type
open import SysFEAT.SOF.515c6b23689335c3 public -- Directive
open import SysFEAT.SOF.190c7429689664b5 public -- Policy
open import SysFEAT.SOF.190c74f868966584 public -- Behavioral Rule
open import SysFEAT.SOF.0e55206a66f11ec5 public -- Risk Type
open import SysFEAT.SOF.21ed2aa6689c12ba public -- Measure Property
open import SysFEAT.SOF.21ed58f3689c19f4 public -- Environmental Property
open import SysFEAT.SOF.21ed5bf7689c1ca3 public -- Set of Condition Properties
open import SysFEAT.SOF.21ed231d689c0679 public -- Condition Property
open import SysFEAT.SOF.ef5df90463212593 public -- Location Type
open import SysFEAT.SOF.e53af71366e37de2 public -- Condition Property Type
open import SysFEAT.SOF.e53af74b66e37e5d public -- Measure Property Type
open import SysFEAT.SOF.e53af85b66e37f78 public -- Environmental Property Type
open import SysFEAT.SOF.e53af87666e37fcd public -- Set of Environmental Condition Type
open import SysFEAT.SOF.e52cf4fe6b24b9f9 public -- Behavior Rule MetaClass
open import SysFEAT.SOF.f6e6f86d6b240fdb public -- Policy MetaClass
