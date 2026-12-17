{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Outcome Event: 
A Resource Outcome Event is an Outcome Event that signals the Resource Output of a Resource Asset or state of Resource Asset by a producer Resource Behavior Type, ready to be used as a Resource Input by a consumer Resource Behavior Type.

Documentation : https://framework.sysfeat.com/pages/6a70c0b36787698c.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.6a70c0b36787698c where -- ========== ResourceOutcomeEvent

open import Agda.Primitive
open import SysFEAT.R-SOF.6a70c0c8678769d3 public -- ResourceEvent
open import SysFEAT.SOF.30223b5c5ec90c01 public -- OutcomeEvent
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType

ResourceOutcomeEvent : IndividualMetaClass
ResourceOutcomeEvent = ClassOfIndividual


--  ResourceOutcomeEvent is subTypeOf ResourceEvent
st-6a70c0b36787698c-6a70c0c8678769d3 : ResourceOutcomeEvent ⊏ₑ ResourceEvent
st-6a70c0b36787698c-6a70c0c8678769d3 = polySubTypeOf-identity

--  ResourceOutcomeEvent is subTypeOf OutcomeEvent
st-6a70c0b36787698c-30223b5c5ec90c01 : ResourceOutcomeEvent ⊏ₑ OutcomeEvent
st-6a70c0b36787698c-30223b5c5ec90c01 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Resource Outcome: 
The changed state of Resource Asset that is signaled as being an Resource Outcome Event.A Resource Outcome is a state of a Resource Asset that is the subject of a transaction.A Resource Outcome is the result of a Behavior of a producer Agent State and is signaled as an Outcome that benefits (value) to a Agent State Agent.Examples:- An improved process (Behavior) that is the result of a refactoring activity done by a consulting organization (producer Agent) for the benefit of a business unit (user Agent).- A new application (Sofware System) that is the result of development and sales activities of a software company (producer Agent) for the benefit of an end user (user Agent).- A produced car (Hardware System) that is the result of development, production and sales activities of a car manufacturing company (producer Agent) for the benefit of an end user (Retail Customers, Fleet Customers, ...).
-}
-- Aggregate Member : Resource Outcome
ResourceOutcome : IndividualMetaClass
ResourceOutcome = ClassOfIndividual



--  ResourceOutcome is subTypeOf Outcome
st-6a70e2636787968e-af41ed1265ea77e5 : ResourceOutcome ⊏ₑ Outcome
st-6a70e2636787968e-af41ed1265ea77e5 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceOutcome :  Linkage ResourceOutcomeEvent ResourceOutcome
membershipOfResourceOutcome = make_upwardNestingRelation "resourceOutcome membership" "nested resourceOutcome"

-- Aggregation relation
aggregationOfResourceAssetTypeResourceOutcome :  Linkage ResourceOutcome ResourceAssetType
aggregationOfResourceAssetTypeResourceOutcome = make_Relation "ResourceAssetType aggregation" "aggregated ResourceAssetType"

{- resourceOutcome : derived relation obtained by composing
   membershipOfResourceOutcome and aggregationOfResourceAssetTypeResourceOutcome
   It directly links an Resource Outcome Event to the final aggregated ResourceAssetType
   hiding the reifying ResourceOutcome
-}
resourceOutcome : Linkage ResourceOutcomeEvent ResourceAssetType
resourceOutcome = membershipOfResourceOutcome  ∘  aggregationOfResourceAssetTypeResourceOutcome


