{- ============================== 
   Copyright (c) 2025 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resolution & Decision: 
The Resolution &amp; Decision domain defines constructs used by stakeholders to assess and qualify Functional Assets.

Documentation : https://framework.sysfeat.com/pages/e073fb4561d211a3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.SOF.sysfeat-domain-e073fb4561d211a3 where -- ========== Resolution & Decision

open import SysFEAT.SOF.sysfeat-domain-83bb9d706192357b public -- Appraisal Pattern
open import SysFEAT.SOF.sysfeat-domain-ab6f7f85681a69f1 public -- Architecture Packages
open import SysFEAT.UpperOntology.sysfeat-domain-fb342c5665561f29 public -- 4D Composite Knowledge Graph
open import SysFEAT.SOF.sysfeat-domain-c30bd1505a5d97f9 public -- Architecture Assets and Properties

open import SysFEAT.SOF.e073084561d32165 public -- Waiver
open import SysFEAT.SOF.34bd440b61f104cb public -- Waiver End
open import SysFEAT.SOF.366c4627675c1aad public -- Resolution Type
open import SysFEAT.SOF.366c47e1675c1c07 public -- Decision Type
open import SysFEAT.SOF.366c4d5c675c2559 public -- Architecture Decision
open import SysFEAT.SOF.366c4dbc675c2776 public -- Architecture Decision Type
open import SysFEAT.SOF.732799d364364423 public -- Policy Decision
open import SysFEAT.SOF.97e09afa68dd69f1 public -- Resolution Outcome
open import SysFEAT.SOF.97e09cde68dd6c0f public -- Decision Outcome
open import SysFEAT.SOF.97e0a19a68dd71de public -- Policy applicability Status
open import SysFEAT.SOF.97e09d7e68dd6d87 public -- Architecture Decision Outcome
open import SysFEAT.SOF.97e0a09268dd70b6 public -- Policy Decision Type
open import SysFEAT.SOF.e073f9c161d2104a public -- Resolution
open import SysFEAT.SOF.d7f9fcc95f720ee0 public -- Decision
open import SysFEAT.SOF.e073fc7f61d21747 public -- Advise
