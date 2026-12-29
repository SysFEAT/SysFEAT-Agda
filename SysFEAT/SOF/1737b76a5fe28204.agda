{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Governance Activity: 
A Governance Activity is an action done by one or several Stakeholders as part of the governance of an Enduring Initiative.Governance Activity(ies) range from assessments, audit, workflows to remediation plans.

Documentation : https://framework.sysfeat.com/pages/1737b76a5fe28204.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.1737b76a5fe28204 where -- ========== GovernanceActivity

open import Agda.Primitive
open import SysFEAT.SOF.6662916b68dd5f84 public -- GovernanceInstrument
open import SysFEAT.SOF.e9af119866e86785 public -- IndividualBehavior

GovernanceActivity : BehaviorType
GovernanceActivity = IndividualBehavior


--  GovernanceActivity is aspectSubTypeOf GovernanceInstrument
st-1737b76a5fe28204-6662916b68dd5f84 : GovernanceActivity ⊏ₐₑ GovernanceInstrument lzero
st-1737b76a5fe28204-6662916b68dd5f84 = polySubTypeOf-identity

--  GovernanceActivity is subTypeOf IndividualBehavior
st-1737b76a5fe28204-e9af119866e86785 : GovernanceActivity ⊏ₑ IndividualBehavior
st-1737b76a5fe28204-e9af119866e86785 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Governance Activity Part: -}
-- Aggregate Member : Governance Activity Part
GovernanceActivityPart : BoundedMemberClassOfIndividual
GovernanceActivityPart = BoundedMemberIndividual



--  GovernanceActivityPart is subTypeOf BoundedMemberIndividual
st-fee30a85695d0bb0-c2f2c9a166ea50e2 : GovernanceActivityPart ⊏ₑ BoundedMemberIndividual
st-fee30a85695d0bb0-c2f2c9a166ea50e2 = polySubTypeOf-identity

-- Membership relation
membershipOfGovernanceActivityPart :  Linkage GovernanceActivity GovernanceActivityPart
membershipOfGovernanceActivityPart = make_upwardNestingRelation "governanceActivityPart membership" "nested governanceActivityPart"

-- Aggregation relation
aggregationOfGovernanceActivityGovernanceActivityPart :  Linkage GovernanceActivityPart GovernanceActivity
aggregationOfGovernanceActivityGovernanceActivityPart = make_Relation "GovernanceActivity aggregation" "aggregated GovernanceActivity"

{- governanceActivityPart : derived relation obtained by composing
   membershipOfGovernanceActivityPart and aggregationOfGovernanceActivityGovernanceActivityPart
   It directly links an Governance Activity to the final aggregated GovernanceActivity
   hiding the reifying GovernanceActivityPart
-}
governanceActivityPart : Linkage GovernanceActivity GovernanceActivity
governanceActivityPart = membershipOfGovernanceActivityPart  ∘  aggregationOfGovernanceActivityGovernanceActivityPart


