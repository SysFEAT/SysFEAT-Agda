{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Asset Type: 
An Asset Type is a Class of Individual which is used in the description of the enterprise and its systems, such as Action Process Types, Department Types, Applications,Asset Types encompasse all Asset Types used to describe why and how systems operate/function. This includes the Operating Eco-System where system operates to fulfill these purposes (Agent Types and their  Behavior Types).Asset Type include:1. Blocks signaling results of Behavior Types of the enterprise or its sub-systems, that benefit to it internal or external customers : Outcome Event,2. Blocks used to describe information: Information Asset.3. Blocks used to describe how the enterprise operates: Operating Asset Types (Agent Type, Behavior Type, Service Interface).All Functional Assets are constrained by Policys and are exposed to Risk Types.

Documentation : https://framework.sysfeat.com/pages/a4a5b3f855585ce1.htm

External references:
  Russell Ackoff - Choice & Communication - FunctionalClass: ../resources/external-references/Ackoff-1967-Choice-Communication-and-Conflict.pdf#FunctionalClass
  de Weck - The three dimensions of complexity: https://complexsystems.mst.edu/media/conference/complexsystems/documents/de_Weck_CAS_Keynote_Nov_2015_updated.pdf#page=40
  OpenGroup - ArchiMate - Element: https://pubs.opengroup.org/architecture/archimate32-doc/ch-Language-Structure.html#sec-Top-Level-Language-Structure
  OMG - UAF - Asset: https://www.omg.org/spec/UAF/1.2/Beta1/DMM/PDF#Asset
  Wikipedia - Software Functional Architecture: https://en.wikipedia.org/wiki/Functional_software_architecture#:~:text=A%20functional%20software%20architecture%20(FSA,%2Doperative%20information%2Ddriven%20enterprise.
  SEBoK - Functional Architecture: https://www.sebokwiki.org/wiki/Functional_Architecture_(glossary)
  OpenGroup - TOGAF - Architecture Building Blocks: https://pubs.opengroup.org/togaf-standard/architecture-content/chap04.html#tag_04_02_01
  WordNet - Product (Production): https://en-word.net/ili/i57699
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.a4a5b3f855585ce1 where -- ========== AssetType

open import Agda.Primitive
open import SysFEAT.SOF.0eb95f356855bf94 public -- AssetBlock
open import SysFEAT.UpperOntology.155152656b1d49d2 public -- ClassOfAggregateIndividual
open import SysFEAT.SOF.f69620466a0f9c2f public -- AssetCategorizationSchema
open import SysFEAT.SOF.0e55206a66f11ec5 public -- RiskType
open import SysFEAT.SOF.190c7429689664b5 public -- Policy
open import SysFEAT.SOF.4efc6b346ae48db7 public -- AssetCategoryType
open import SysFEAT.SOF.515c6a856893324e public -- AssetProperty
open import SysFEAT.SOF.e53af71366e37de2 public -- ConditionPropertyType

AssetType : IndividualMetaClass
AssetType = ClassOfIndividual


--  AssetType is aspectSubTypeOf AssetBlock
st-a4a5b3f855585ce1-0eb95f356855bf94 : AssetType ⊏ₐₑ AssetBlock (lsuc( lzero))
st-a4a5b3f855585ce1-0eb95f356855bf94 = polySubTypeOf-identity

--  AssetType is subTypeOf ClassOfAggregateIndividual
st-a4a5b3f855585ce1-155152656b1d49d2 : AssetType ⊏ₑ ClassOfAggregateIndividual
st-a4a5b3f855585ce1-155152656b1d49d2 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Member Asset Type: 
An Member Asset Type is a Member Class of Individual where the whole and part are Asset Types.Example:- A Process Step Type is the reification of the composition of a child process in a parent process.- An Agent Type Part  is the reification of the composition of a child Agent Type in a parent Agent Type.
-}
-- Aggregate Member : Member Asset Type
MemberAssetType : IndividualMetaClass
MemberAssetType = ClassOfIndividual



--  MemberAssetType is subTypeOf MemberClassOfIndividual
st-e3d093256b2f45d6-e3d08b486b2f343d : MemberAssetType ⊏ₑ MemberClassOfIndividual
st-e3d093256b2f45d6-e3d08b486b2f343d = polySubTypeOf-identity

-- Membership relation
membershipOfMemberAssetType :  Linkage AssetType MemberAssetType
membershipOfMemberAssetType = make_upwardNestingRelation "memberAssetType membership" "nested memberAssetType"

-- Aggregation relation
aggregationOfAssetTypeMemberAssetType :  Linkage MemberAssetType AssetType
aggregationOfAssetTypeMemberAssetType = make_Relation "AssetType aggregation" "aggregated AssetType"

{- memberAssetType : derived relation obtained by composing
   membershipOfMemberAssetType and aggregationOfAssetTypeMemberAssetType
   It directly links an Asset Type to the final aggregated AssetType
   hiding the reifying MemberAssetType
-}
memberAssetType : Linkage AssetType AssetType
memberAssetType = membershipOfMemberAssetType  ∘  aggregationOfAssetTypeMemberAssetType



-- -------------------------------------------------------------------------------------------- 
{- Applicable Asset Scheme: -}
applicableAssetScheme : ∀ {u} →  Linkage AssetType (AssetCategorizationSchema u)
applicableAssetScheme = make_classOfRelation "Applicable Asset Scheme" "Applicable Asset Scheme"

postulate -- applicableAssetScheme is subTypeOf applicableScheme
  st-f69620606a0f9c94-d85ffebc6afa62f1  : ∀ {u} → applicableAssetScheme {u}  ⊏⋆ᵣ  applicableScheme {lzero} {u}

-- -------------------------------------------------------------------------------------------- 
{- Risk: 
A  Risk refers to the potential for loss resulting from inadequate structure or behavior of an Asset Type.
-}
-- Aggregate Member : Risk
Risk : ThirdOrderClass
Risk = SecondOrderClass



--  Risk is subTypeOf SecondOrderClass
st-0e55219466f11fd7-a599a7e46aa370fb : Risk ⊏ₑ SecondOrderClass
st-0e55219466f11fd7-a599a7e46aa370fb = polySubTypeOf-identity

--  Risk is aspectSubTypeOf UnboundedMember
st-0e55219466f11fd7-8cfaf71a6852b042 : Risk ⊏ₐₑ UnboundedMember (lsuc(lsuc( lzero)))
st-0e55219466f11fd7-8cfaf71a6852b042 = polySubTypeOf-identity

-- Membership relation
membershipOfRisk :  Linkage AssetType Risk
membershipOfRisk = make_upwardNestingRelation "risk membership" "nested risk"

-- Aggregation relation
aggregationOfRiskTypeRisk :  Linkage Risk RiskType
aggregationOfRiskTypeRisk = make_Relation "RiskType aggregation" "aggregated RiskType"

{- risk : derived relation obtained by composing
   membershipOfRisk and aggregationOfRiskTypeRisk
   It directly links an Asset Type to the final aggregated RiskType
   hiding the reifying Risk
-}
risk : Linkage AssetType RiskType
risk = membershipOfRisk  ∘  aggregationOfRiskTypeRisk



-- -------------------------------------------------------------------------------------------- 
{- Policy Conformance: 
A Policy Conformance is the conformity requirement that applies to an Asset Type.Within the internal structure of an Asset Type, a Policy Conformance can be assigned to an Member Asset Type.
-}
-- Aggregate Member : Policy Conformance
PolicyConformance : PropertyType
PolicyConformance = Property



--  PolicyConformance is subTypeOf AggregateQualification
st-01f1189f689b641d-b83e30bc696f51e5 : PolicyConformance ⊏ₑ AggregateQualification
st-01f1189f689b641d-b83e30bc696f51e5 = polySubTypeOf-identity

-- Membership relation
membershipOfPolicyConformance :  Linkage AssetType PolicyConformance
membershipOfPolicyConformance = make_upwardNestingRelation "policyConformance membership" "nested policyConformance"

-- Aggregation relation
aggregationOfPolicyPolicyConformance :  Linkage PolicyConformance Policy
aggregationOfPolicyPolicyConformance = make_Relation "Policy aggregation" "aggregated Policy"

{- policyConformance : derived relation obtained by composing
   membershipOfPolicyConformance and aggregationOfPolicyPolicyConformance
   It directly links an Asset Type to the final aggregated Policy
   hiding the reifying PolicyConformance
-}
policyConformance : Linkage AssetType Policy
policyConformance = membershipOfPolicyConformance  ∘  aggregationOfPolicyPolicyConformance



-- -------------------------------------------------------------------------------------------- 
{- Asset Categorization: -}
assetCategorization : ∀ {u} →  Linkage AssetType (AssetCategoryType u)
assetCategorization = make_subTypeOf "Asset Categorization" "Asset Categorization"

postulate -- assetCategorization is subTypeOf conceptCategorization
  st-4efc6b426ae48e32-8d1fcd3c6ae82f99  : ∀ {u} → assetCategorization {u}  ⊏⋆ᵣ  conceptCategorization {lzero} {u}

-- -------------------------------------------------------------------------------------------- 
{- Realized Asset: 
A kind of specialization between an implementing Functional Asset and its abstract Realized Asset.Realization relationships are the foundation to establish the mapping between Functional Assets that belong to different Conceptualization Levels.
-}
realizedAsset :  Linkage AssetType AssetType
realizedAsset = make_subTypeOf "Realized Asset" "Realized Asset"

postulate -- realizedAsset is subTypeOf specializedClassOfIndividual
  st-7dc1907b684951ae-e429632e66ec72ab  : realizedAsset  ⊏⋆ᵣ  specializedClassOfIndividual

-- -------------------------------------------------------------------------------------------- 
{- Asset Type Qualification: 
Qualification of an Asset Type by an Asset Property.
-}
assetTypeQualification :  Linkage AssetType AssetProperty
assetTypeQualification = make_subTypeOf "Asset Type Qualification" "Asset Type Qualification"

postulate -- assetTypeQualification is subTypeOf qualifyingProperty
  st-a04ea2346ae7302f-16621f9a689131e0  : assetTypeQualification  ⊏⋆ᵣ  qualifyingProperty

-- -------------------------------------------------------------------------------------------- 
{- Applicable Condition Type: 
Set of Condition Property Types that can be applied to an Asset Type.
-}
applicableConditionType :  Linkage AssetType ConditionPropertyType
applicableConditionType = make_instanceOf "Applicable Condition Type" "Applicable Condition Type"


-- -------------------------------------------------------------------------------------------- 
{- Specialized Asset: 
A specialization of Asset Types.
-}
specializedAsset :  Linkage AssetType AssetType
specializedAsset = make_subTypeOf "Specialized Asset" "Specialized Asset"

postulate -- specializedAsset is subTypeOf specializedClassOfAggregateIndividual
  st-12b0287266e936d5-f6e61d086b295c4f  : specializedAsset  ⊏⋆ᵣ  specializedClassOfAggregateIndividual
