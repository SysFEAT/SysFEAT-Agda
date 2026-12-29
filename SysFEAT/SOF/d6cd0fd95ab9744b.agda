{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Agent Type Environment: 
An Agent Type Environment is an Operating Eco-System Type which defines the interactions (Service Channel) of an Agent Type with its partners (Partner Agent).

Documentation : https://framework.sysfeat.com/pages/d6cd0fd95ab9744b.htm

External references:
  Russell Ackoff - System of Concepts - Environment of a system: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#EnvironmentOfaSystem
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.d6cd0fd95ab9744b where -- ========== AgentTypeEnvironment

open import Agda.Primitive
open import SysFEAT.SOF.ca35f48a5fc48686 public -- OperatingEcoSystemType
open import SysFEAT.SOF.79368381561716a6 public -- AgentType
open import SysFEAT.SOF.ca3513af5fc59413 public -- InteractionProcessTypeEnvironment
open import SysFEAT.SOF.24ae31b55ed1c66d public -- ServiceInterface

AgentTypeEnvironment : OperatingEcoSystemMetaClass
AgentTypeEnvironment = OperatingEcoSystemType


--  AgentTypeEnvironment is subTypeOf OperatingEcoSystemType
st-d6cd0fd95ab9744b-ca35f48a5fc48686 : AgentTypeEnvironment ⊏ₑ OperatingEcoSystemType
st-d6cd0fd95ab9744b-ca35f48a5fc48686 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Subject Agent: -}
-- Aggregate Member : Subject Agent
SubjectAgent : IndividualMetaClass
SubjectAgent = ClassOfIndividual



--  SubjectAgent is subTypeOf ParticipantAgent
st-fa4ffc205ec86201-80be28965fc2a6b8 : SubjectAgent ⊏ₑ ParticipantAgent
st-fa4ffc205ec86201-80be28965fc2a6b8 = polySubTypeOf-identity

-- Membership relation
membershipOfSubjectAgent :  Linkage AgentTypeEnvironment SubjectAgent
membershipOfSubjectAgent = make_upwardNestingRelation "subjectAgent membership" "nested subjectAgent"

-- Aggregation relation
aggregationOfAgentTypeSubjectAgent :  Linkage SubjectAgent AgentType
aggregationOfAgentTypeSubjectAgent = make_Relation "AgentType aggregation" "aggregated AgentType"

{- subjectAgent : derived relation obtained by composing
   membershipOfSubjectAgent and aggregationOfAgentTypeSubjectAgent
   It directly links an Agent Type Environment to the final aggregated AgentType
   hiding the reifying SubjectAgent
-}
subjectAgent : Linkage AgentTypeEnvironment AgentType
subjectAgent = membershipOfSubjectAgent  ∘  aggregationOfAgentTypeSubjectAgent



-- -------------------------------------------------------------------------------------------- 
{- Participant Agent: -}
-- Aggregate Member : Participant Agent
ParticipantAgent : IndividualMetaClass
ParticipantAgent = ClassOfIndividual



--  ParticipantAgent is subTypeOf EcosystemMember
st-80be28965fc2a6b8-3d3f4aed6201346c : ParticipantAgent ⊏ₑ EcosystemMember
st-80be28965fc2a6b8-3d3f4aed6201346c = polySubTypeOf-identity

-- Membership relation
membershipOfParticipantAgent :  Linkage AgentTypeEnvironment ParticipantAgent
membershipOfParticipantAgent = make_upwardNestingRelation "participantAgent membership" "nested participantAgent"

-- Aggregation relation
aggregationOfAgentTypeParticipantAgent :  Linkage ParticipantAgent AgentType
aggregationOfAgentTypeParticipantAgent = make_Relation "AgentType aggregation" "aggregated AgentType"

{- participantAgent : derived relation obtained by composing
   membershipOfParticipantAgent and aggregationOfAgentTypeParticipantAgent
   It directly links an Agent Type Environment to the final aggregated AgentType
   hiding the reifying ParticipantAgent
-}
participantAgent : Linkage AgentTypeEnvironment AgentType
participantAgent = membershipOfParticipantAgent  ∘  aggregationOfAgentTypeParticipantAgent



-- -------------------------------------------------------------------------------------------- 
{- Performed Interaction: 
set of interactions processes performed in the context of an Operating Eco-System Type.
-}
-- Aggregate Member : Performed Interaction
PerformedInteraction : IndividualMetaClass
PerformedInteraction = ClassOfIndividual



--  PerformedInteraction is subTypeOf ClassOfBoundedIndividualPart
st-26cb2d5769610945-c2f2c83b66ea4d78 : PerformedInteraction ⊏ₑ ClassOfBoundedIndividualPart
st-26cb2d5769610945-c2f2c83b66ea4d78 = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedInteraction :  Linkage AgentTypeEnvironment PerformedInteraction
membershipOfPerformedInteraction = make_upwardNestingRelation "performedInteraction membership" "nested performedInteraction"

-- Aggregation relation
aggregationOfInteractionProcessTypeEnvironmentPerformedInteraction :  Linkage PerformedInteraction InteractionProcessTypeEnvironment
aggregationOfInteractionProcessTypeEnvironmentPerformedInteraction = make_Relation "InteractionProcessTypeEnvironment aggregation" "aggregated InteractionProcessTypeEnvironment"

{- performedInteraction : derived relation obtained by composing
   membershipOfPerformedInteraction and aggregationOfInteractionProcessTypeEnvironmentPerformedInteraction
   It directly links an Agent Type Environment to the final aggregated InteractionProcessTypeEnvironment
   hiding the reifying PerformedInteraction
-}
performedInteraction : Linkage AgentTypeEnvironment InteractionProcessTypeEnvironment
performedInteraction = membershipOfPerformedInteraction  ∘  aggregationOfInteractionProcessTypeEnvironmentPerformedInteraction



-- -------------------------------------------------------------------------------------------- 
{- Partner Agent: -}
-- Aggregate Member : Partner Agent
PartnerAgent : IndividualMetaClass
PartnerAgent = ClassOfIndividual



--  PartnerAgent is subTypeOf ParticipantAgent
st-fa4ffc235ec86276-80be28965fc2a6b8 : PartnerAgent ⊏ₑ ParticipantAgent
st-fa4ffc235ec86276-80be28965fc2a6b8 = polySubTypeOf-identity

-- Membership relation
membershipOfPartnerAgent :  Linkage AgentTypeEnvironment PartnerAgent
membershipOfPartnerAgent = make_upwardNestingRelation "partnerAgent membership" "nested partnerAgent"

-- Aggregation relation
aggregationOfAgentTypePartnerAgent :  Linkage PartnerAgent AgentType
aggregationOfAgentTypePartnerAgent = make_Relation "AgentType aggregation" "aggregated AgentType"

{- partnerAgent : derived relation obtained by composing
   membershipOfPartnerAgent and aggregationOfAgentTypePartnerAgent
   It directly links an Agent Type Environment to the final aggregated AgentType
   hiding the reifying PartnerAgent
-}
partnerAgent : Linkage AgentTypeEnvironment AgentType
partnerAgent = membershipOfPartnerAgent  ∘  aggregationOfAgentTypePartnerAgent



-- -------------------------------------------------------------------------------------------- 
{- Realized Operating Environment: -}
realizedOperatingEnvironment :  Linkage AgentTypeEnvironment AgentTypeEnvironment
realizedOperatingEnvironment = make_subTypeOf "Realized Operating Environment" "Realized Operating Environment"

postulate -- realizedOperatingEnvironment is subTypeOf realizedAsset
  st-325a3a1066f35860-7dc1907b684951ae  : realizedOperatingEnvironment  ⊏⋆ᵣ  realizedAsset

-- -------------------------------------------------------------------------------------------- 
{- Service Channel: -}
-- Aggregate Member : Service Channel
ServiceChannel : IndividualMetaClass
ServiceChannel = ClassOfIndividual



--  ServiceChannel is subTypeOf OperatingConnector
st-80be29065fc2a83d-3d3f4b4062013550 : ServiceChannel ⊏ₑ OperatingConnector
st-80be29065fc2a83d-3d3f4b4062013550 = polySubTypeOf-identity

-- Membership relation
membershipOfServiceChannel :  Linkage AgentTypeEnvironment ServiceChannel
membershipOfServiceChannel = make_upwardNestingRelation "serviceChannel membership" "nested serviceChannel"

-- Aggregation relation
aggregationOfServiceInterfaceServiceChannel :  Linkage ServiceChannel ServiceInterface
aggregationOfServiceInterfaceServiceChannel = make_Relation "ServiceInterface aggregation" "aggregated ServiceInterface"

{- serviceChannel : derived relation obtained by composing
   membershipOfServiceChannel and aggregationOfServiceInterfaceServiceChannel
   It directly links an Agent Type Environment to the final aggregated ServiceInterface
   hiding the reifying ServiceChannel
-}
serviceChannel : Linkage AgentTypeEnvironment ServiceInterface
serviceChannel = membershipOfServiceChannel  ∘  aggregationOfServiceInterfaceServiceChannel



-- -------------------------------------------------------------------------------------------- 
{- Specialized Operating Environment: -}
specializedOperatingEnvironment :  Linkage AgentTypeEnvironment AgentTypeEnvironment
specializedOperatingEnvironment = make_subTypeOf "Specialized Operating Environment" "Specialized Operating Environment"

postulate -- specializedOperatingEnvironment is subTypeOf specializedAsset
  st-325a373d66f33dca-12b0287266e936d5  : specializedOperatingEnvironment  ⊏⋆ᵣ  specializedAsset
