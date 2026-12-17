{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Technology Capability Map: 
Family of Technology Capabilitys used to scope technology portfolios.

Documentation : https://framework.sysfeat.com/pages/d94f0ce66b1c87e0.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.d94f0ce66b1c87e0 where -- ========== TechnologyCapabilityMap

open import Agda.Primitive
open import SysFEAT.EA.d94f10946b1c9c7c public -- ResourceCapabilityMap
open import SysFEAT.R-SOF.dd27b08d68a10b12 public -- TechnologyCapability

TechnologyCapabilityMap : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
TechnologyCapabilityMap u = MetaClass (lsuc  u)


--  TechnologyCapabilityMap is subTypeOf ResourceCapabilityMap
st-d94f0ce66b1c87e0-d94f10946b1c9c7c : ∀ {u v} → TechnologyCapabilityMap u ⊏⋆ₑ ResourceCapabilityMap v
st-d94f0ce66b1c87e0-d94f10946b1c9c7c = trivialPolySubTypeOfEntity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Member Technology Capability: -}
memberTechnologyCapability : ∀ {u} →  Linkage (TechnologyCapabilityMap u) TechnologyCapability
memberTechnologyCapability = make_classOfRelation "Member Technology Capability" "Member Technology Capability"

postulate -- memberTechnologyCapability is subTypeOf memberCapability
  st-d94f0d206b1c889c-c721ce0c6afd566b  : ∀ {u} → memberTechnologyCapability {u}  ⊏⋆ᵣ  memberCapability {u}
