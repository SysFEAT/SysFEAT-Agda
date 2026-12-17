{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Natural Resource Type: 
A Natural Resource Type is a kind Physical Business Agent that refers to any class of material or substance that occurs naturally in the environment and can be used by humans for various purposes. These resources are derived from the Earth and include a wide range of physical entities such as water, minerals, forests, fossil fuels, soil, and air. 

Documentation : https://framework.sysfeat.com/pages/861987db6372446e.htm

External references:
  OMG - UAF - NaturalResource: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#NaturalResource
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.861987db6372446e where -- ========== NaturalResourceType

open import Agda.Primitive
open import SysFEAT.R-SOF.e2ef091962147ad7 public -- ResourceAgentType
open import SysFEAT.R-SOF.340f52dc686212f5 public -- PhysicalResourceType
open import SysFEAT.R-SOF.1144c5236b1f6f0f public -- NatureResourceMetaClass

NaturalResourceType : NatureResourceMetaClass
NaturalResourceType = ResourceAgentType


--  NaturalResourceType is subTypeOf ResourceAgentType
st-861987db6372446e-e2ef091962147ad7 : NaturalResourceType ⊏ₑ ResourceAgentType
st-861987db6372446e-e2ef091962147ad7 = polySubTypeOf-identity

--  NaturalResourceType is subTypeOf PhysicalResourceType
st-861987db6372446e-340f52dc686212f5 : NaturalResourceType ⊏ₑ PhysicalResourceType
st-861987db6372446e-340f52dc686212f5 = polySubTypeOf-identity

postulate -- NaturalResourceType is PowerInstanceOf Nature Resource MetaClass
  pi-1144c5676b1f6fee : NaturalResourceType ∷ₚₑ NatureResourceMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Natural Resource Part: -}
-- Aggregate Member : Natural Resource Part
NaturalResourcePart : IndividualMetaClass
NaturalResourcePart = ClassOfIndividual



--  NaturalResourcePart is subTypeOf ResourceAgentPart
st-c80a19ab678545f8-e2ef09de62147eb7 : NaturalResourcePart ⊏ₑ ResourceAgentPart
st-c80a19ab678545f8-e2ef09de62147eb7 = polySubTypeOf-identity

-- Membership relation
membershipOfNaturalResourcePart :  Linkage NaturalResourceType NaturalResourcePart
membershipOfNaturalResourcePart = make_upwardNestingRelation "naturalResourcePart membership" "nested naturalResourcePart"

-- Aggregation relation
aggregationOfNaturalResourceTypeNaturalResourcePart :  Linkage NaturalResourcePart NaturalResourceType
aggregationOfNaturalResourceTypeNaturalResourcePart = make_Relation "NaturalResourceType aggregation" "aggregated NaturalResourceType"

{- naturalResourcePart : derived relation obtained by composing
   membershipOfNaturalResourcePart and aggregationOfNaturalResourceTypeNaturalResourcePart
   It directly links an Natural Resource Type to the final aggregated NaturalResourceType
   hiding the reifying NaturalResourcePart
-}
naturalResourcePart : Linkage NaturalResourceType NaturalResourceType
naturalResourcePart = membershipOfNaturalResourcePart  ∘  aggregationOfNaturalResourceTypeNaturalResourcePart


