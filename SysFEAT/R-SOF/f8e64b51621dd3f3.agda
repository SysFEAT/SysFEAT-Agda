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
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnection
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType



--  ResourceOperatingEcosystem withAspect ResourceLevel
st-f8e64b51621dd3f3-1a461f766afb5920 : ResourceOperatingEcosystem ⊏ₐₑ ResourceLevel lzero
st-f8e64b51621dd3f3-1a461f766afb5920 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Resource Ecosystem Connection: -}
-- Aggregate Member : Resource Ecosystem Connection



-- Membership relation
membershipOfResourceEcosystemConnection :  Linkage ResourceOperatingEcosystem ResourceEcosystemConnection
membershipOfResourceEcosystemConnection = make_upwardNestingRelation "resourceEcosystemConnection membership" "nested resourceEcosystemConnection"

-- Aggregation relation
aggregationOfOperatingConnectionResourceEcosystemConnection :  Linkage ResourceEcosystemConnection OperatingConnection
aggregationOfOperatingConnectionResourceEcosystemConnection = make_Relation "OperatingConnection aggregation" "aggregated OperatingConnection"

{- resourceEcosystemConnection : derived relation obtained by composing
   membershipOfResourceEcosystemConnection and aggregationOfOperatingConnectionResourceEcosystemConnection
   It directly links an Resource Operating Ecosystem to the final aggregated OperatingConnection
   hiding the reifying ResourceEcosystemConnection
-}
resourceEcosystemConnection : Linkage ResourceOperatingEcosystem OperatingConnection
resourceEcosystemConnection = membershipOfResourceEcosystemConnection  ∘  aggregationOfOperatingConnectionResourceEcosystemConnection



-- -------------------------------------------------------------------------------------------- 
{- Resource Ecosystem Part: -}
-- Aggregate Member : Resource Ecosystem Part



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


