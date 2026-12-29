{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Operating Ecosystem: 
An Resource Operating Ecosystem is an operating context in which a Resource Agent Type exists or lives for a specific purpose.For instance, the operating context of an enterprise includes its Business Partners (customers and suppliers).

Documentation : https://framework.sysfeat.com/pages/f8e64b51621dd3f3.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.f8e64b51621dd3f3 where -- ========== ResourceOperatingEcosystem

open import Agda.Primitive
open import SysFEAT.SOF.1a461f766afb5920 public -- ResourceLevel
open import SysFEAT.SOF.ca35f48a5fc48686 public -- OperatingEcoSystemType
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType

ResourceOperatingEcosystem : OperatingEcoSystemMetaClass
ResourceOperatingEcosystem = OperatingEcoSystemType


--  ResourceOperatingEcosystem is aspectSubTypeOf ResourceLevel
st-f8e64b51621dd3f3-1a461f766afb5920 : ResourceOperatingEcosystem ⊏ₐₑ ResourceLevel lzero
st-f8e64b51621dd3f3-1a461f766afb5920 = polySubTypeOf-identity

--  ResourceOperatingEcosystem is subTypeOf OperatingEcoSystemType
st-f8e64b51621dd3f3-ca35f48a5fc48686 : ResourceOperatingEcosystem ⊏ₑ OperatingEcoSystemType
st-f8e64b51621dd3f3-ca35f48a5fc48686 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Resource Ecosystem Part: -}
-- Aggregate Member : Resource Ecosystem Part
ResourceEcosystemPart : IndividualMetaClass
ResourceEcosystemPart = ClassOfIndividual



--  ResourceEcosystemPart is subTypeOf EcosystemMember
st-f8e6b83c621fffe6-3d3f4aed6201346c : ResourceEcosystemPart ⊏ₑ EcosystemMember
st-f8e6b83c621fffe6-3d3f4aed6201346c = polySubTypeOf-identity

-- Membership relation
membershipOfResourceEcosystemPart :  Linkage ResourceOperatingEcosystem ResourceEcosystemPart
membershipOfResourceEcosystemPart = make_upwardNestingRelation "resourceEcosystemPart membership" "nested resourceEcosystemPart"

-- Aggregation relation
aggregationOfResourceAgentTypeResourceEcosystemPart :  Linkage ResourceEcosystemPart ResourceAgentType
aggregationOfResourceAgentTypeResourceEcosystemPart = make_Relation "ResourceAgentType aggregation" "aggregated ResourceAgentType"

{- resourceEcosystemPart : derived relation obtained by composing
   membershipOfResourceEcosystemPart and aggregationOfResourceAgentTypeResourceEcosystemPart
   It directly links an Resource Operating Ecosystem to the final aggregated ResourceAgentType
   hiding the reifying ResourceEcosystemPart
-}
resourceEcosystemPart : Linkage ResourceOperatingEcosystem ResourceAgentType
resourceEcosystemPart = membershipOfResourceEcosystemPart  ∘  aggregationOfResourceAgentTypeResourceEcosystemPart



-- -------------------------------------------------------------------------------------------- 
{- Resource Ecosystem Connection: -}
-- Aggregate Member : Resource Ecosystem Connection
ResourceEcosystemConnection : IndividualMetaClass
ResourceEcosystemConnection = ClassOfIndividual



--  ResourceEcosystemConnection is subTypeOf OperatingConnector
st-f8e7b91f621f01e9-3d3f4b4062013550 : ResourceEcosystemConnection ⊏ₑ OperatingConnector
st-f8e7b91f621f01e9-3d3f4b4062013550 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceEcosystemConnection :  Linkage ResourceOperatingEcosystem ResourceEcosystemConnection
membershipOfResourceEcosystemConnection = make_upwardNestingRelation "resourceEcosystemConnection membership" "nested resourceEcosystemConnection"

-- Aggregation relation
aggregationOfOperatingConnectionTypeResourceEcosystemConnection :  Linkage ResourceEcosystemConnection OperatingConnectionType
aggregationOfOperatingConnectionTypeResourceEcosystemConnection = make_Relation "OperatingConnectionType aggregation" "aggregated OperatingConnectionType"

{- resourceEcosystemConnection : derived relation obtained by composing
   membershipOfResourceEcosystemConnection and aggregationOfOperatingConnectionTypeResourceEcosystemConnection
   It directly links an Resource Operating Ecosystem to the final aggregated OperatingConnectionType
   hiding the reifying ResourceEcosystemConnection
-}
resourceEcosystemConnection : Linkage ResourceOperatingEcosystem OperatingConnectionType
resourceEcosystemConnection = membershipOfResourceEcosystemConnection  ∘  aggregationOfOperatingConnectionTypeResourceEcosystemConnection


