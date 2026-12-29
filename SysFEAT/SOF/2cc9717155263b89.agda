{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Governance Committee: 
A Governance Committee is a group of Stakeholders that contributes to architecting and assurance activities and governs Enduring Initiatives.

Documentation : https://framework.sysfeat.com/pages/2cc9717155263b89.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.2cc9717155263b89 where -- ========== GovernanceCommittee

open import Agda.Primitive
open import SysFEAT.SOF.bcebd0175491272a public -- Stakeholder
open import SysFEAT.SOF.2cc9718655263c44 public -- IndividualStakeholder

GovernanceCommittee : StateClass
GovernanceCommittee = IndividualState


--  GovernanceCommittee is subTypeOf Stakeholder
st-2cc9717155263b89-bcebd0175491272a : GovernanceCommittee ⊏ₑ Stakeholder
st-2cc9717155263b89-bcebd0175491272a = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Sub-Committee: -}
-- Aggregate Member : Sub-Committee
SubCommittee : AgentTypePart
SubCommittee = AgentPart



--  SubCommittee is subTypeOf AgentPart
st-18a826a35eeb6934-9d389f6761c4127d : SubCommittee ⊏ₑ AgentPart
st-18a826a35eeb6934-9d389f6761c4127d = polySubTypeOf-identity

-- Membership relation
membershipOfSubCommittee :  Linkage GovernanceCommittee SubCommittee
membershipOfSubCommittee = make_upwardNestingRelation "subCommittee membership" "nested subCommittee"

-- Aggregation relation
aggregationOfGovernanceCommitteeSubCommittee :  Linkage SubCommittee GovernanceCommittee
aggregationOfGovernanceCommitteeSubCommittee = make_Relation "GovernanceCommittee aggregation" "aggregated GovernanceCommittee"

{- subCommittee : derived relation obtained by composing
   membershipOfSubCommittee and aggregationOfGovernanceCommitteeSubCommittee
   It directly links an Governance Committee to the final aggregated GovernanceCommittee
   hiding the reifying SubCommittee
-}
subCommittee : Linkage GovernanceCommittee GovernanceCommittee
subCommittee = membershipOfSubCommittee  ∘  aggregationOfGovernanceCommitteeSubCommittee



-- -------------------------------------------------------------------------------------------- 
{- Committee member: 
Role of a person in a Governance Committee.
-}
-- Aggregate Member : Committee member
Committeemember : AgentTypePart
Committeemember = AgentPart



--  Committeemember is subTypeOf AgentPart
st-24ae430d5ed1f6aa-9d389f6761c4127d : Committeemember ⊏ₑ AgentPart
st-24ae430d5ed1f6aa-9d389f6761c4127d = polySubTypeOf-identity

-- Membership relation
membershipOfCommitteemember :  Linkage GovernanceCommittee Committeemember
membershipOfCommitteemember = make_upwardNestingRelation "committeemember membership" "nested committeemember"

-- Aggregation relation
aggregationOfIndividualStakeholderCommitteemember :  Linkage Committeemember IndividualStakeholder
aggregationOfIndividualStakeholderCommitteemember = make_Relation "IndividualStakeholder aggregation" "aggregated IndividualStakeholder"

{- committeemember : derived relation obtained by composing
   membershipOfCommitteemember and aggregationOfIndividualStakeholderCommitteemember
   It directly links an Governance Committee to the final aggregated IndividualStakeholder
   hiding the reifying Committeemember
-}
committeemember : Linkage GovernanceCommittee IndividualStakeholder
committeemember = membershipOfCommitteemember  ∘  aggregationOfIndividualStakeholderCommitteemember


