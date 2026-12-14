{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Capability Map: 
A Capability Map is a family of Capabilitys which, altogether, define a functional scope pursued by Operational Transformations.

Documentation : https://framework.sysfeat.com/pages/c721cde56afd55b8.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.c721cde56afd55b8 where -- ========== CapabilityMap

open import Agda.Primitive
open import SysFEAT.UpperOntology.ad05c1986ae142c1 public -- EnumeratedFamily
open import SysFEAT.SOF.515c13db68953887 public -- Capability

CapabilityMap : ∀ (u : Level) → MetaClass (lsuc(lsuc u))
CapabilityMap u = MetaClass (lsuc  u)


--  CapabilityMap is subTypeOf EnumeratedFamily
st-c721cde56afd55b8-ad05c1986ae142c1 : ∀ {u v} → CapabilityMap u ⊏⋆ₑ EnumeratedFamily v
st-c721cde56afd55b8-ad05c1986ae142c1 = trivialPolySubTypeOfEntity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Member Capability: 
The set of Capabilitys grouped by the map.
-}
memberCapability : ∀ {u} →  Linkage (CapabilityMap u) Capability
memberCapability = make_classOfRelation "Member Capability" "Member Capability"

postulate -- memberCapability is subTypeOf memberClass
  st-c721ce0c6afd566b-c40ecc196ae113ff  : ∀ {u} → memberCapability {u}  ⊏⋆ᵣ  memberClass {u} {lzero}
