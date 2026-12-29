{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

System Rule: 


Documentation : https://framework.sysfeat.com/pages/23bf9a5368ad2bdd.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.23bf9a5368ad2bdd where -- ========== SystemRule

open import Agda.Primitive
open import SysFEAT.R-SOF.23bf9a7868ad2d94 public -- BusinessResourceRule
open import SysFEAT.R-SOF.6d2b7c935fbb6270 public -- DataAssetType

SystemRule : BehaviorRuleMetaClass
SystemRule = BehavioralRule


--  SystemRule is subTypeOf BusinessResourceRule
st-23bf9a5368ad2bdd-23bf9a7868ad2d94 : SystemRule ⊏ₑ BusinessResourceRule
st-23bf9a5368ad2bdd-23bf9a7868ad2d94 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- System Rule Subject: -}
-- Aggregate Member : System Rule Subject
SystemRuleSubject : IndividualMetaClass
SystemRuleSubject = ClassOfIndividual



--  SystemRuleSubject is subTypeOf DirectiveSubject
st-23bf9d2f68ad3167-190c75cc689666a9 : SystemRuleSubject ⊏ₑ DirectiveSubject
st-23bf9d2f68ad3167-190c75cc689666a9 = polySubTypeOf-identity

-- Membership relation
membershipOfSystemRuleSubject :  Linkage SystemRule SystemRuleSubject
membershipOfSystemRuleSubject = make_upwardNestingRelation "systemRuleSubject membership" "nested systemRuleSubject"

-- Aggregation relation
aggregationOfDataAssetTypeSystemRuleSubject :  Linkage SystemRuleSubject DataAssetType
aggregationOfDataAssetTypeSystemRuleSubject = make_Relation "DataAssetType aggregation" "aggregated DataAssetType"

{- systemRuleSubject : derived relation obtained by composing
   membershipOfSystemRuleSubject and aggregationOfDataAssetTypeSystemRuleSubject
   It directly links an System Rule to the final aggregated DataAssetType
   hiding the reifying SystemRuleSubject
-}
systemRuleSubject : Linkage SystemRule DataAssetType
systemRuleSubject = membershipOfSystemRuleSubject  ∘  aggregationOfDataAssetTypeSystemRuleSubject


