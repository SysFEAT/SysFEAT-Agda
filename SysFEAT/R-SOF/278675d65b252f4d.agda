{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business System: 
A Business System is a man made artifact (Concrete Hardware System or Business Software System) which exposes Functionalityies and can produce Business Outcome Events.A Business System performs System Processes and participates to System Processes or to Business Processes.In System Processes, a Business System is always an active participant (System Process Participant).In Business Processes, a Business System is either an active participant (Automated Participant) or an Instrument used by Org-Unit Types.

Documentation : https://framework.sysfeat.com/pages/278675d65b252f4d.htm

External references:
  DAU Glossary - family-systems: https://www.dau.edu/glossary/family-systems
  OMG - UAF - ResourceArtifact: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#ResourceArtifact
  Russell Ackoff - Choice & Communication - Instrument: ../resources/external-references/Ackoff-1967-Choice-Communication-and-Conflict.pdf#Instrument
  WordNet - Artifact: https://en-word.net/ili/i35572
  UCF Glossary - Business System: https://compliancedictionary.com/term/580
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.278675d65b252f4d where -- ========== BusinessSystem

open import Agda.Primitive
open import SysFEAT.R-SOF.bcebd31f5491302c public -- BusinessAgentType
open import SysFEAT.R-SOF.6246927f61b81996 public -- BusinessSystemAsset
open import SysFEAT.R-SOF.ffdf5eb7686083b4 public -- ArtifactType
open import SysFEAT.R-SOF.0cbd1fa663fe18ac public -- TechnologySystem
open import SysFEAT.R-SOF.7a0a06c45ddf969e public -- BusinessSystemInteractionProcess
open import SysFEAT.R-SOF.46194939560d374f public -- SystemProcess

BusinessSystem : ArtifactMetaClass
BusinessSystem = ArtifactType


--  BusinessSystem is subTypeOf BusinessAgentType
st-278675d65b252f4d-bcebd31f5491302c : BusinessSystem ⊏ₑ BusinessAgentType
st-278675d65b252f4d-bcebd31f5491302c = polySubTypeOf-identity

--  BusinessSystem is subTypeOf BusinessSystemAsset
st-278675d65b252f4d-6246927f61b81996 : BusinessSystem ⊏ₑ BusinessSystemAsset
st-278675d65b252f4d-6246927f61b81996 = polySubTypeOf-identity

--  BusinessSystem is subTypeOf ArtifactType
st-278675d65b252f4d-ffdf5eb7686083b4 : BusinessSystem ⊏ₑ ArtifactType
st-278675d65b252f4d-ffdf5eb7686083b4 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Enabler Technology System: -}
enablerTechnologySystem :  Linkage BusinessSystem TechnologySystem
enablerTechnologySystem = make_classOfHolonymy "Enabler Technology System" "Enabler Technology System"


-- -------------------------------------------------------------------------------------------- 
{- Performed Business System Scenario: -}
-- Aggregate Member : Performed Business System Scenario
PerformedBusinessSystemScenario : IndividualMetaClass
PerformedBusinessSystemScenario = ClassOfIndividual



--  PerformedBusinessSystemScenario is subTypeOf PerformedResourceScenario
st-24034ee25fc79b20-230b3f9061d8937b : PerformedBusinessSystemScenario ⊏ₑ PerformedResourceScenario
st-24034ee25fc79b20-230b3f9061d8937b = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedBusinessSystemScenario :  Linkage BusinessSystem PerformedBusinessSystemScenario
membershipOfPerformedBusinessSystemScenario = make_upwardNestingRelation "performedBusinessSystemScenario membership" "nested performedBusinessSystemScenario"

-- Aggregation relation
aggregationOfBusinessSystemInteractionProcessPerformedBusinessSystemScenario :  Linkage PerformedBusinessSystemScenario BusinessSystemInteractionProcess
aggregationOfBusinessSystemInteractionProcessPerformedBusinessSystemScenario = make_Relation "BusinessSystemInteractionProcess aggregation" "aggregated BusinessSystemInteractionProcess"

{- performedBusinessSystemScenario : derived relation obtained by composing
   membershipOfPerformedBusinessSystemScenario and aggregationOfBusinessSystemInteractionProcessPerformedBusinessSystemScenario
   It directly links an Business System to the final aggregated BusinessSystemInteractionProcess
   hiding the reifying PerformedBusinessSystemScenario
-}
performedBusinessSystemScenario : Linkage BusinessSystem BusinessSystemInteractionProcess
performedBusinessSystemScenario = membershipOfPerformedBusinessSystemScenario  ∘  aggregationOfBusinessSystemInteractionProcessPerformedBusinessSystemScenario



-- -------------------------------------------------------------------------------------------- 
{- Specialized Business System: -}
specializedBusinessSystem :  Linkage BusinessSystem BusinessSystem
specializedBusinessSystem = make_subTypeOf "Specialized Business System" "Specialized Business System"

postulate -- specializedBusinessSystem is subTypeOf specializedResourceAgent
  st-325a375d66f34096-52c3540066f226f4  : specializedBusinessSystem  ⊏⋆ᵣ  specializedResourceAgent
postulate -- specializedBusinessSystem is subTypeOf specializedBusinessSystemAsset
  st-325a375d66f34096-325a37b966f34e1e  : specializedBusinessSystem  ⊏⋆ᵣ  specializedBusinessSystemAsset

-- -------------------------------------------------------------------------------------------- 
{- Performed System Process: 
An application process performance establishes the relationship between an application and the some dynamic behaviors described as BPMN processes. 
-}
-- Aggregate Member : Performed System Process
PerformedSystemProcess : IndividualMetaClass
PerformedSystemProcess = ClassOfIndividual



--  PerformedSystemProcess is subTypeOf BusinessSystemAssetPart
st-b4ebc8825ffdddbf-9e0fedcf68be6cd9 : PerformedSystemProcess ⊏ₑ BusinessSystemAssetPart
st-b4ebc8825ffdddbf-9e0fedcf68be6cd9 = polySubTypeOf-identity

--  PerformedSystemProcess is subTypeOf PerformedBusinessResourceProcess
st-b4ebc8825ffdddbf-240353b45fc7a13f : PerformedSystemProcess ⊏ₑ PerformedBusinessResourceProcess
st-b4ebc8825ffdddbf-240353b45fc7a13f = polySubTypeOf-identity

-- Membership relation
membershipOfPerformedSystemProcess :  Linkage BusinessSystem PerformedSystemProcess
membershipOfPerformedSystemProcess = make_upwardNestingRelation "performedSystemProcess membership" "nested performedSystemProcess"

-- Aggregation relation
aggregationOfSystemProcessPerformedSystemProcess :  Linkage PerformedSystemProcess SystemProcess
aggregationOfSystemProcessPerformedSystemProcess = make_Relation "SystemProcess aggregation" "aggregated SystemProcess"

{- performedSystemProcess : derived relation obtained by composing
   membershipOfPerformedSystemProcess and aggregationOfSystemProcessPerformedSystemProcess
   It directly links an Business System to the final aggregated SystemProcess
   hiding the reifying PerformedSystemProcess
-}
performedSystemProcess : Linkage BusinessSystem SystemProcess
performedSystemProcess = membershipOfPerformedSystemProcess  ∘  aggregationOfSystemProcessPerformedSystemProcess


