{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Technology Interface: 
A Technology Interface is a Resource Service Interface that describes a typical course of interactions intended to produce Technology Outcome Events, through the involvement of Technology Systems.

Documentation : https://framework.sysfeat.com/pages/26b8382f5eeae265.htm

External references:
  OpenGroup - ArchiMate -Technology-Service: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Technology-Layer.html#sec-Technology-Service
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.26b8382f5eeae265 where -- ========== TechnologyInterface

open import Agda.Primitive
open import SysFEAT.R-SOF.97f89a8865ae5279 public -- TechnologyBehavior
open import SysFEAT.R-SOF.6a70c21067876cd8 public -- ResourceServiceInterface
open import SysFEAT.R-SOF.f4be0a955ee1c4f5 public -- TechnologyOutcomeEvent

TechnologyInterface : BoundedIndividualMetaClass
TechnologyInterface = ClassOfBoundedIndividual


--  TechnologyInterface is subTypeOf TechnologyBehavior
st-26b8382f5eeae265-97f89a8865ae5279 : TechnologyInterface ⊏ₑ TechnologyBehavior
st-26b8382f5eeae265-97f89a8865ae5279 = polySubTypeOf-identity

--  TechnologyInterface is subTypeOf ResourceServiceInterface
st-26b8382f5eeae265-6a70c21067876cd8 : TechnologyInterface ⊏ₑ ResourceServiceInterface
st-26b8382f5eeae265-6a70c21067876cd8 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Technology Flow Connection: -}
-- Aggregate Member : Technology Flow Connection
TechnologyFlowConnection : ClassOfClassOfIndividual
TechnologyFlowConnection = ClassOfIndividual



--  TechnologyFlowConnection is subTypeOf ResourceFlowConnection
st-ce82d0ff68106fdf-c561e339680f761e : TechnologyFlowConnection ⊏ₑ ResourceFlowConnection
st-ce82d0ff68106fdf-c561e339680f761e = polySubTypeOf-identity

-- Membership relation
membershipOfTechnologyFlowConnection :  Linkage TechnologyInterface TechnologyFlowConnection
membershipOfTechnologyFlowConnection = make_upwardNestingRelation "technologyFlowConnection membership" "nested technologyFlowConnection"

-- Aggregation relation
aggregationOfTechnologyOutcomeEventTechnologyFlowConnection :  Linkage TechnologyFlowConnection TechnologyOutcomeEvent
aggregationOfTechnologyOutcomeEventTechnologyFlowConnection = make_Relation "TechnologyOutcomeEvent aggregation" "aggregated TechnologyOutcomeEvent"

{- technologyFlowConnection : derived relation obtained by composing
   membershipOfTechnologyFlowConnection and aggregationOfTechnologyOutcomeEventTechnologyFlowConnection
   It directly links an Technology Interface to the final aggregated TechnologyOutcomeEvent
   hiding the reifying TechnologyFlowConnection
-}
technologyFlowConnection : Linkage TechnologyInterface TechnologyOutcomeEvent
technologyFlowConnection = membershipOfTechnologyFlowConnection  ∘  aggregationOfTechnologyOutcomeEventTechnologyFlowConnection


