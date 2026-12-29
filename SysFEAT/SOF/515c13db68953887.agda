{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Capability: 
A Capability is a functional Asset Property which refers to the ability to produce an Outcome Event.Capabilitys are fulfilled by Agent Types performing Behavior Types including interactions with other Agent Types to produce Outcome Events.

Documentation : https://framework.sysfeat.com/pages/515c13db68953887.htm

External references:
  OpenGroup - ArchiMate - Capability: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Strategy-Layer.html#sec-Capability
  Russell Ackoff - Choice & Communication - FunctionalClass: ../resources/external-references/Ackoff-1967-Choice-Communication-and-Conflict.pdf#FunctionalClass
  OMG - UAF - Capability: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Capability
  OpenGroup - TOGAF - Definition - Capability: https://pubs.opengroup.org/togaf-standard/introduction/chap04.html#tag_04_33
  OpenGroup - OAA - Capability: https://pubs.opengroup.org/architecture/o-aa-standard/definitions.html#_capability
  WordNet - Capability: https://en-word.net/ili/i64310
  DAU Glossary - Capability: https://www.dau.edu/glossary/capability
  OMG - BACM - Capability: https://www.omg.org/spec/BACM/1.0/PDF#page=48
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.515c13db68953887 where -- ========== Capability

open import Agda.Primitive
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty
open import SysFEAT.UpperOntology.3e525e406ab05b0d public -- CompositeProperty
open import SysFEAT.SOF.114418a56b1f3b6c public -- CapabilityMetaClass
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType
open import SysFEAT.SOF.190c7429689664b5 public -- Policy

Capability : CapabilityMetaClass
Capability = AssetProperty


--  Capability is aspectSubTypeOf AssetBlock
st-515c13db68953887-0eb95f356855bf94 : Capability ⊏ₐₑ AssetBlock (lsuc( lzero))
st-515c13db68953887-0eb95f356855bf94 = polySubTypeOf-identity

--  Capability is subTypeOf AssetProperty
st-515c13db68953887-515c6a856893324e : Capability ⊏ₑ AssetProperty
st-515c13db68953887-515c6a856893324e = polySubTypeOf-identity

--  Capability is subTypeOf CompositeProperty
st-515c13db68953887-3e525e406ab05b0d : Capability ⊏ₑ CompositeProperty
st-515c13db68953887-3e525e406ab05b0d = polySubTypeOf-identity

postulate -- Capability is PowerInstanceOf Capability MetaClass
  pi-114418b16b1f3c22 : Capability ∷ₚₑ CapabilityMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Capability Part: 
Sub-Capability with a capability.Sub-Capabilities can have dependencies whereby a dependent capability needs the outcome of a required capability for one of its outcome to be delivered. 
-}
-- Aggregate Member : Capability Part
CapabilityPart : PropertyType
CapabilityPart = Property



--  CapabilityPart is subTypeOf PropertyPart
st-01f11c59689b68fe-3e5261066ab05e0f : CapabilityPart ⊏ₑ PropertyPart
st-01f11c59689b68fe-3e5261066ab05e0f = polySubTypeOf-identity

--  CapabilityPart is aspectSubTypeOf UnboundedMember
st-01f11c59689b68fe-8cfaf71a6852b042 : CapabilityPart ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-01f11c59689b68fe-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfCapabilityPart :  Linkage Capability CapabilityPart
membershipOfCapabilityPart = make_upwardNestingRelation "capabilityPart membership" "nested capabilityPart"

-- Aggregation relation
aggregationOfCapabilityCapabilityPart :  Linkage CapabilityPart Capability
aggregationOfCapabilityCapabilityPart = make_Relation "Capability aggregation" "aggregated Capability"

{- capabilityPart : derived relation obtained by composing
   membershipOfCapabilityPart and aggregationOfCapabilityCapabilityPart
   It directly links an Capability to the final aggregated Capability
   hiding the reifying CapabilityPart
-}
capabilityPart : Linkage Capability Capability
capabilityPart = membershipOfCapabilityPart  ∘  aggregationOfCapabilityCapabilityPart



-- -------------------------------------------------------------------------------------------- 
{- Specialized Capability: -}
specializedCapability :  Linkage Capability Capability
specializedCapability = make_subTypeOf "Specialized Capability" "Specialized Capability"

postulate -- specializedCapability is subTypeOf specializedProperty
  st-01f11e77689b6b10-1662112a68925f90  : specializedCapability  ⊏⋆ᵣ  specializedProperty

-- -------------------------------------------------------------------------------------------- 
{- Outcome Production: 
Asset Type or state of Asset Type that  Operating Asset Types having the Capability are capable to produce.
-}
-- Aggregate Member : Outcome Production
OutcomeProduction : SecondOrderClass
OutcomeProduction = FirstOrderClass



--  OutcomeProduction is subTypeOf FirstOrderClass
st-01f11a37689b6677-c463c6106aa23c35 : OutcomeProduction ⊏ₑ FirstOrderClass
st-01f11a37689b6677-c463c6106aa23c35 = polySubTypeOf-identity

--  OutcomeProduction is aspectSubTypeOf UnboundedMember
st-01f11a37689b6677-8cfaf71a6852b042 : OutcomeProduction ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-01f11a37689b6677-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfOutcomeProduction :  Linkage Capability OutcomeProduction
membershipOfOutcomeProduction = make_upwardNestingRelation "outcomeProduction membership" "nested outcomeProduction"

-- Aggregation relation
aggregationOfAssetTypeOutcomeProduction :  Linkage OutcomeProduction AssetType
aggregationOfAssetTypeOutcomeProduction = make_Relation "AssetType aggregation" "aggregated AssetType"

{- outcomeProduction : derived relation obtained by composing
   membershipOfOutcomeProduction and aggregationOfAssetTypeOutcomeProduction
   It directly links an Capability to the final aggregated AssetType
   hiding the reifying OutcomeProduction
-}
outcomeProduction : Linkage Capability AssetType
outcomeProduction = membershipOfOutcomeProduction  ∘  aggregationOfAssetTypeOutcomeProduction



-- -------------------------------------------------------------------------------------------- 
{- Constraining Policy: 
Policy that constrains a Capability.
-}
-- Aggregate Member : Constraining Policy
ConstrainingPolicy : PropertyType
ConstrainingPolicy = Property



--  ConstrainingPolicy is subTypeOf AssetProperty
st-e3d09f336b2f67bb-515c6a856893324e : ConstrainingPolicy ⊏ₑ AssetProperty
st-e3d09f336b2f67bb-515c6a856893324e = polySubTypeOf-identity

--  ConstrainingPolicy is aspectSubTypeOf UnboundedMember
st-e3d09f336b2f67bb-8cfaf71a6852b042 : ConstrainingPolicy ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-e3d09f336b2f67bb-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfConstrainingPolicy :  Linkage Capability ConstrainingPolicy
membershipOfConstrainingPolicy = make_upwardNestingRelation "constrainingPolicy membership" "nested constrainingPolicy"

-- Aggregation relation
aggregationOfPolicyConstrainingPolicy :  Linkage ConstrainingPolicy Policy
aggregationOfPolicyConstrainingPolicy = make_Relation "Policy aggregation" "aggregated Policy"

{- constrainingPolicy : derived relation obtained by composing
   membershipOfConstrainingPolicy and aggregationOfPolicyConstrainingPolicy
   It directly links an Capability to the final aggregated Policy
   hiding the reifying ConstrainingPolicy
-}
constrainingPolicy : Linkage Capability Policy
constrainingPolicy = membershipOfConstrainingPolicy  ∘  aggregationOfPolicyConstrainingPolicy

postulate -- constrainingPolicy is subTypeOf specializedAssetProperty
  st-e3d09f336b2f67bb-1e254acd6b30223a  : constrainingPolicy  ⊏⋆ᵣ  specializedAssetProperty

