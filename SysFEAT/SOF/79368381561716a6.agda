{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Agent Type: 
An Agent Type is an Operating Asset Type which is able to participate actively to Behavior Types, to produce and react to Outcome Events.1. Agent Types participate to Action Process Typees (Active Participant Type) and/or conduct Action Process Typees (Performed Process Type).2. Agent Types participate to Interaction Process Type (Scenario Participant) describing how they interact with other Agent Types.These actions and interactions define Agent Types boundaries described by Service Interfaces.

Documentation : https://framework.sysfeat.com/pages/79368381561716a6.htm

External references:
  OpenGroup - ArchiMate - Internal Active Structure Element: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Generic-Metamodel.html#sec-Active-Structure-Elements
  Christensen Institute - Modularity: https://www.christenseninstitute.org/theory/modularity
  OpenGroup - OAA - Modularity: https://pubs.opengroup.org/architecture/o-aa-standard/definitions.html#_modularity
  OpenGroup - TOGAF - Definition - System: https://pubs.opengroup.org/togaf-standard/introduction/apdxb.html#tag_06_41
  OMG - UML - EncapsulatedClassifier: https://www.omg.org/spec/UML/2.5.1/PDF#page=231
  ISO 15926 - ClassOfPossibleRoleAndDomain: https://15926.blog/topics/data-model/index.htm#ClassOfPossibleRoleAndDomain
  Russell Ackoff - System of Concepts - Abstract System: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#AbstractSystem
  WordNet - Agent: https://en-word.net/ili/i84938
  OMG - KerML - Structure: https://www.omg.org/spec/KerML/1.0/PDF#page=68
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.79368381561716a6 where -- ========== AgentType

open import Agda.Primitive
open import SysFEAT.SOF.a371a43b5b865817 public -- OperatingAssetType
open import SysFEAT.SOF.a88110996ad95aaf public -- AgentMetaClass
open import SysFEAT.SOF.24ae31b55ed1c66d public -- ServiceInterface
open import SysFEAT.SOF.d6cd116d5ab97525 public -- InformationDomainClass
open import SysFEAT.SOF.333f35ee5dde0c8c public -- InteractionProcessType
open import SysFEAT.SOF.d682ef5e56144e77 public -- ActionProcessType

AgentType : AgentMetaClass
AgentType = OperatingAssetType


--  AgentType is subTypeOf OperatingAssetType
st-79368381561716a6-a371a43b5b865817 : AgentType ⊏ₑ OperatingAssetType
st-79368381561716a6-a371a43b5b865817 = polySubTypeOf-identity

postulate -- AgentType is PowerInstanceOf Agent MetaClass
  pi-a88110b06ad95b10 : AgentType ∷ₚₑ AgentMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Specialized Agent: -}
specializedAgent :  Linkage AgentType AgentType
specializedAgent = make_subTypeOf "Specialized Agent" "Specialized Agent"

postulate -- specializedAgent is subTypeOf specializedOperatingAsset
  st-2b5b440b66ed56d4-6a70772167873276  : specializedAgent  ⊏⋆ᵣ  specializedOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Realized Agent: -}
realizedAgent :  Linkage AgentType AgentType
realizedAgent = make_subTypeOf "Realized Agent" "Realized Agent"

postulate -- realizedAgent is subTypeOf realizedOperatingAsset
  st-2b5b449f66ed57a2-7dc193da6849536c  : realizedAgent  ⊏⋆ᵣ  realizedOperatingAsset

-- -------------------------------------------------------------------------------------------- 
{- Interaction Channel Type: -}
-- Aggregate Member : Interaction Channel Type
InteractionChannelType : IndividualMetaClass
InteractionChannelType = ClassOfIndividual



--  InteractionChannelType is subTypeOf OperatingAssetConnector
st-24ae34bb5ed1cb17-11441a416b1f40cc : InteractionChannelType ⊏ₑ OperatingAssetConnector
st-24ae34bb5ed1cb17-11441a416b1f40cc = polySubTypeOf-identity

-- Membership relation
membershipOfInteractionChannelType :  Linkage AgentType InteractionChannelType
membershipOfInteractionChannelType = make_upwardNestingRelation "interactionChannelType membership" "nested interactionChannelType"

-- Aggregation relation
aggregationOfServiceInterfaceInteractionChannelType :  Linkage InteractionChannelType ServiceInterface
aggregationOfServiceInterfaceInteractionChannelType = make_Relation "ServiceInterface aggregation" "aggregated ServiceInterface"

{- interactionChannelType : derived relation obtained by composing
   membershipOfInteractionChannelType and aggregationOfServiceInterfaceInteractionChannelType
   It directly links an Agent Type to the final aggregated ServiceInterface
   hiding the reifying InteractionChannelType
-}
interactionChannelType : Linkage AgentType ServiceInterface
interactionChannelType = membershipOfInteractionChannelType  ∘  aggregationOfServiceInterfaceInteractionChannelType



-- -------------------------------------------------------------------------------------------- 
{- Information Store: 
An Information Store is a storage of Information Assets necessary for an Agent Type to carry out its activities.The scope of the necessary Information Assets is given by the Information Domain Class associated with the Information Store.
-}
-- Aggregate Member : Information Store
InformationStore : IndividualMetaClass
InformationStore = ClassOfIndividual



--  InformationStore is subTypeOf ClassOfIndividual
st-f4bee5925ee1be5b-6aa8cbcb65b32971 : InformationStore ⊏ₑ ClassOfIndividual
st-f4bee5925ee1be5b-6aa8cbcb65b32971 = polySubTypeOf-identity

--  InformationStore is aspectSubTypeOf UnboundedMember
st-f4bee5925ee1be5b-8cfaf71a6852b042 : InformationStore ⊏ₐₑ UnboundedMember (lsuc( lzero))
st-f4bee5925ee1be5b-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfInformationStore :  Linkage AgentType InformationStore
membershipOfInformationStore = make_upwardNestingRelation "informationStore membership" "nested informationStore"

-- Aggregation relation
aggregationOfInformationDomainClassInformationStore :  Linkage InformationStore InformationDomainClass
aggregationOfInformationDomainClassInformationStore = make_Relation "InformationDomainClass aggregation" "aggregated InformationDomainClass"

{- informationStore : derived relation obtained by composing
   membershipOfInformationStore and aggregationOfInformationDomainClassInformationStore
   It directly links an Agent Type to the final aggregated InformationDomainClass
   hiding the reifying InformationStore
-}
informationStore : Linkage AgentType InformationDomainClass
informationStore = membershipOfInformationStore  ∘  aggregationOfInformationDomainClassInformationStore



-- -------------------------------------------------------------------------------------------- 
{- Performed Interaction: 
A Performed Interaction is an Interaction Process Type operated by an Agent Type.
-}
-- Aggregate Member : Performed Interaction
PerformedInteraction : IndividualMetaClass
PerformedInteraction = ClassOfIndividual



--  PerformedInteraction is subTypeOf OperatingAssetPartType
st-07e737925eccd8f1-b776b8c668b04b35 : PerformedInteraction ⊏ₑ OperatingAssetPartType
st-07e737925eccd8f1-b776b8c668b04b35 = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedInteraction :  Linkage AgentType PerformedInteraction
membershipOfPerformedInteraction = make_upwardNestingRelation "performedInteraction membership" "nested performedInteraction"

-- Aggregation relation
aggregationOfInteractionProcessTypePerformedInteraction :  Linkage PerformedInteraction InteractionProcessType
aggregationOfInteractionProcessTypePerformedInteraction = make_Relation "InteractionProcessType aggregation" "aggregated InteractionProcessType"

{- performedInteraction : derived relation obtained by composing
   membershipOfPerformedInteraction and aggregationOfInteractionProcessTypePerformedInteraction
   It directly links an Agent Type to the final aggregated InteractionProcessType
   hiding the reifying PerformedInteraction
-}
performedInteraction : Linkage AgentType InteractionProcessType
performedInteraction = membershipOfPerformedInteraction  ∘  aggregationOfInteractionProcessTypePerformedInteraction



-- -------------------------------------------------------------------------------------------- 
{- Performed Process Type: 
A Performed Process Type is a Action Process Type operated by an Agent Type.
-}
-- Aggregate Member : Performed Process Type
PerformedProcessType : IndividualMetaClass
PerformedProcessType = ClassOfIndividual



--  PerformedProcessType is subTypeOf ClassOfUnboundedIndividualPart
st-004b03b15ebd0fdb-f6e6dfef6b2e77c7 : PerformedProcessType ⊏ₑ ClassOfUnboundedIndividualPart
st-004b03b15ebd0fdb-f6e6dfef6b2e77c7 = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedProcessType :  Linkage AgentType PerformedProcessType
membershipOfPerformedProcessType = make_upwardNestingRelation "performedProcessType membership" "nested performedProcessType"

-- Aggregation relation
aggregationOfActionProcessTypePerformedProcessType :  Linkage PerformedProcessType ActionProcessType
aggregationOfActionProcessTypePerformedProcessType = make_Relation "ActionProcessType aggregation" "aggregated ActionProcessType"

{- performedProcessType : derived relation obtained by composing
   membershipOfPerformedProcessType and aggregationOfActionProcessTypePerformedProcessType
   It directly links an Agent Type to the final aggregated ActionProcessType
   hiding the reifying PerformedProcessType
-}
performedProcessType : Linkage AgentType ActionProcessType
performedProcessType = membershipOfPerformedProcessType  ∘  aggregationOfActionProcessTypePerformedProcessType



-- -------------------------------------------------------------------------------------------- 
{- Agent Part Type: 
An Agent Part Type is a structural composition of a sub Agent Type within its parent Agent Type.It is an Operating Asset Part Type whose instances are Agent Parts: the spatio-temporal extent of each instance coincides exactly with that of the instance of its part Agent Type.The spatio-temporal extent of each instance of the whole Agent Type encompasses at least the mereological sum of the instances of its Agent Part Types, as connected by the Interaction Channel Types of the whole.
-}
-- Aggregate Member : Agent Part Type
AgentPartType : IndividualMetaClass
AgentPartType = ClassOfIndividual



--  AgentPartType is subTypeOf OperatingAssetPartType
st-1da6216a5ebc65f7-b776b8c668b04b35 : AgentPartType ⊏ₑ OperatingAssetPartType
st-1da6216a5ebc65f7-b776b8c668b04b35 = polySubTypeOf-identity

-- Membership relation
membershipOfAgentPartType :  Linkage AgentType AgentPartType
membershipOfAgentPartType = make_upwardNestingRelation "agentPartType membership" "nested agentPartType"

-- Aggregation relation
aggregationOfAgentTypeAgentPartType :  Linkage AgentPartType AgentType
aggregationOfAgentTypeAgentPartType = make_Relation "AgentType aggregation" "aggregated AgentType"

{- agentPartType : derived relation obtained by composing
   membershipOfAgentPartType and aggregationOfAgentTypeAgentPartType
   It directly links an Agent Type to the final aggregated AgentType
   hiding the reifying AgentPartType
-}
agentPartType : Linkage AgentType AgentType
agentPartType = membershipOfAgentPartType  ∘  aggregationOfAgentTypeAgentPartType


