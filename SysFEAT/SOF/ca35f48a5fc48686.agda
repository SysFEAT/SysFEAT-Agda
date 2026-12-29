{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Operating Eco-System Type: 
An Operating Eco-System Type is an Operating Context in which an Agent Type exists or lives for a specific purpose, interacting with partners.For instance, the operating context of an enterprise includes its customers and suppliers.

Documentation : https://framework.sysfeat.com/pages/ca35f48a5fc48686.htm

External references:
  OMG - UAF - Architecture: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Architecture
  Russell Ackoff - System of Concepts - Environment of a system: ../resources/external-references/Ackoff-1971-Towards-a-system-of-systems-concepts.pdf#EnvironmentOfaSystem
  OpenGroup - OAA - Ecosystem: https://pubs.opengroup.org/architecture/o-aa-standard/definitions.html#ecosystem
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.ca35f48a5fc48686 where -- ========== OperatingEcoSystemType

open import Agda.Primitive
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock
open import SysFEAT.SOF.a4a5b3f855585ce1 public -- AssetType
open import SysFEAT.SOF.a8efac946b2f8419 public -- OperatingEcoSystemMetaClass
open import SysFEAT.SOF.a371a43b5b865817 public -- OperatingAssetType
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType

OperatingEcoSystemType : OperatingEcoSystemMetaClass
OperatingEcoSystemType = AssetType


--  OperatingEcoSystemType is aspectSubTypeOf AssetBlock
st-ca35f48a5fc48686-0eb95f356855bf94 : OperatingEcoSystemType ⊏ₐₑ AssetBlock (lsuc( lzero))
st-ca35f48a5fc48686-0eb95f356855bf94 = polySubTypeOf-identity

--  OperatingEcoSystemType is subTypeOf AssetType
st-ca35f48a5fc48686-a4a5b3f855585ce1 : OperatingEcoSystemType ⊏ₑ AssetType
st-ca35f48a5fc48686-a4a5b3f855585ce1 = polySubTypeOf-identity

postulate -- OperatingEcoSystemType is PowerInstanceOf Operating Eco-System MetaClass
  pi-a8efacaa6b2f84cf : OperatingEcoSystemType ∷ₚₑ OperatingEcoSystemMetaClass

-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Ecosystem Member: -}
-- Aggregate Member : Ecosystem Member
EcosystemMember : IndividualMetaClass
EcosystemMember = ClassOfIndividual



--  EcosystemMember is subTypeOf ClassOfBoundedIndividualPart
st-3d3f4aed6201346c-c2f2c83b66ea4d78 : EcosystemMember ⊏ₑ ClassOfBoundedIndividualPart
st-3d3f4aed6201346c-c2f2c83b66ea4d78 = polySubTypeOf-identity

-- Membership relation
membershipOfEcosystemMember :  Linkage OperatingEcoSystemType EcosystemMember
membershipOfEcosystemMember = make_upwardNestingRelation "ecosystemMember membership" "nested ecosystemMember"

-- Aggregation relation
aggregationOfOperatingAssetTypeEcosystemMember :  Linkage EcosystemMember OperatingAssetType
aggregationOfOperatingAssetTypeEcosystemMember = make_Relation "OperatingAssetType aggregation" "aggregated OperatingAssetType"

{- ecosystemMember : derived relation obtained by composing
   membershipOfEcosystemMember and aggregationOfOperatingAssetTypeEcosystemMember
   It directly links an Operating Eco-System Type to the final aggregated OperatingAssetType
   hiding the reifying EcosystemMember
-}
ecosystemMember : Linkage OperatingEcoSystemType OperatingAssetType
ecosystemMember = membershipOfEcosystemMember  ∘  aggregationOfOperatingAssetTypeEcosystemMember



-- -------------------------------------------------------------------------------------------- 
{- Operating Connector: -}
-- Aggregate Member : Operating Connector
OperatingConnector : IndividualMetaClass
OperatingConnector = ClassOfIndividual



--  OperatingConnector is subTypeOf ClassOfIndividual
st-3d3f4b4062013550-6aa8cbcb65b32971 : OperatingConnector ⊏ₑ ClassOfIndividual
st-3d3f4b4062013550-6aa8cbcb65b32971 = polySubTypeOf-identity

--  OperatingConnector is aspectSubTypeOf OrderingConnector
st-3d3f4b4062013550-478a4a4468565425 : OperatingConnector ⊏ₐₑ OrderingConnector (lsuc( lzero))
st-3d3f4b4062013550-478a4a4468565425 = polySubTypeOf-identity

-- Membership relation
membershipOfOperatingConnector :  Linkage OperatingEcoSystemType OperatingConnector
membershipOfOperatingConnector = make_upwardNestingRelation "operatingConnector membership" "nested operatingConnector"

-- Aggregation relation
aggregationOfOperatingConnectionTypeOperatingConnector :  Linkage OperatingConnector OperatingConnectionType
aggregationOfOperatingConnectionTypeOperatingConnector = make_Relation "OperatingConnectionType aggregation" "aggregated OperatingConnectionType"

{- operatingConnector : derived relation obtained by composing
   membershipOfOperatingConnector and aggregationOfOperatingConnectionTypeOperatingConnector
   It directly links an Operating Eco-System Type to the final aggregated OperatingConnectionType
   hiding the reifying OperatingConnector
-}
operatingConnector : Linkage OperatingEcoSystemType OperatingConnectionType
operatingConnector = membershipOfOperatingConnector  ∘  aggregationOfOperatingConnectionTypeOperatingConnector


