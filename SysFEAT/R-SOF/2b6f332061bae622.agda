{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Resource Ecosystem: 
A Business Resource Ecosystem is an Operating Eco-System Type  that describes the operating context in which a Business Agent Type exists or lives for a specific purpose.

Documentation : https://framework.sysfeat.com/pages/2b6f332061bae622.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.2b6f332061bae622 where -- ========== BusinessResourceEcosystem

open import Agda.Primitive
open import SysFEAT.R-SOF.f8e64b51621dd3f3 public -- ResourceOperatingEcosystem
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType
open import SysFEAT.R-SOF.62466ea661b80d09 public -- BusinessOperatingAsset
open import SysFEAT.C-SOF.7c4097c855271c8e public -- ConceptualEnvironment

BusinessResourceEcosystem : OperatingEcoSystemMetaClass
BusinessResourceEcosystem = OperatingEcoSystemType


--  BusinessResourceEcosystem is subTypeOf ResourceOperatingEcosystem
st-2b6f332061bae622-f8e64b51621dd3f3 : BusinessResourceEcosystem ⊏ₑ ResourceOperatingEcosystem
st-2b6f332061bae622-f8e64b51621dd3f3 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Business Ecosystem Connection: -}
-- Aggregate Member : Business Ecosystem Connection
BusinessEcosystemConnection : IndividualMetaClass
BusinessEcosystemConnection = ClassOfIndividual



--  BusinessEcosystemConnection is subTypeOf ResourceEcosystemConnection
st-f8e7db56621f0cef-f8e7b91f621f01e9 : BusinessEcosystemConnection ⊏ₑ ResourceEcosystemConnection
st-f8e7db56621f0cef-f8e7b91f621f01e9 = polySubTypeOf-identity

-- Membership relation
membershipOfBusinessEcosystemConnection :  Linkage BusinessResourceEcosystem BusinessEcosystemConnection
membershipOfBusinessEcosystemConnection = make_upwardNestingRelation "businessEcosystemConnection membership" "nested businessEcosystemConnection"

-- Aggregation relation
aggregationOfOperatingConnectionTypeBusinessEcosystemConnection :  Linkage BusinessEcosystemConnection OperatingConnectionType
aggregationOfOperatingConnectionTypeBusinessEcosystemConnection = make_Relation "OperatingConnectionType aggregation" "aggregated OperatingConnectionType"

{- businessEcosystemConnection : derived relation obtained by composing
   membershipOfBusinessEcosystemConnection and aggregationOfOperatingConnectionTypeBusinessEcosystemConnection
   It directly links an Business Resource Ecosystem to the final aggregated OperatingConnectionType
   hiding the reifying BusinessEcosystemConnection
-}
businessEcosystemConnection : Linkage BusinessResourceEcosystem OperatingConnectionType
businessEcosystemConnection = membershipOfBusinessEcosystemConnection  ∘  aggregationOfOperatingConnectionTypeBusinessEcosystemConnection



-- -------------------------------------------------------------------------------------------- 
{- Resource Ecosystem Part: -}
-- Aggregate Member : Resource Ecosystem Part
ResourceEcosystemPart : IndividualMetaClass
ResourceEcosystemPart = ClassOfIndividual



--  ResourceEcosystemPart is subTypeOf ResourceEcosystemPart
st-95129626620b544c-f8e6b83c621fffe6 : ResourceEcosystemPart ⊏ₑ ResourceEcosystemPart
st-95129626620b544c-f8e6b83c621fffe6 = polySubTypeOf-identity

-- Membership relation
membershipOfResourceEcosystemPart :  Linkage BusinessResourceEcosystem ResourceEcosystemPart
membershipOfResourceEcosystemPart = make_upwardNestingRelation "resourceEcosystemPart membership" "nested resourceEcosystemPart"

-- Aggregation relation
aggregationOfBusinessOperatingAssetResourceEcosystemPart :  Linkage ResourceEcosystemPart BusinessOperatingAsset
aggregationOfBusinessOperatingAssetResourceEcosystemPart = make_Relation "BusinessOperatingAsset aggregation" "aggregated BusinessOperatingAsset"

{- resourceEcosystemPart : derived relation obtained by composing
   membershipOfResourceEcosystemPart and aggregationOfBusinessOperatingAssetResourceEcosystemPart
   It directly links an Business Resource Ecosystem to the final aggregated BusinessOperatingAsset
   hiding the reifying ResourceEcosystemPart
-}
resourceEcosystemPart : Linkage BusinessResourceEcosystem BusinessOperatingAsset
resourceEcosystemPart = membershipOfResourceEcosystemPart  ∘  aggregationOfBusinessOperatingAssetResourceEcosystemPart



-- -------------------------------------------------------------------------------------------- 
{- Realized Conceptual Environment: -}
realizedConceptualEnvironment :  Linkage BusinessResourceEcosystem ConceptualEnvironment
realizedConceptualEnvironment = make_subTypeOf "Realized Conceptual Environment" "Realized Conceptual Environment"

