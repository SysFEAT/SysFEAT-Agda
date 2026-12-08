{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Business Partner: 
A Business Partner is a state of a Resource Agent Type, who acts as a party interacting with the enterprise in the context its operating eco-system (the Resource Operating Ecosystem).Example : Private Sector Customer, Regulation Authority, Public health Authority.

Documentation : https://framework.sysfeat.com/pages/08d17cde678a2b47.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.08d17cde678a2b47 where -- ========== BusinessPartner

open import Agda.Primitive
open import SysFEAT.SOF.a04ea65b6ae745ef public -- ConceptualLevel
open import SysFEAT.C-SOF.7c40987055271d04 public -- ConceptualAgent

BusinessPartner : AgentMetaClass
BusinessPartner = AgentType


--  BusinessPartner withAspect ConceptualLevel
st-08d17cde678a2b47-a04ea65b6ae745ef : BusinessPartner ⊏ₐₑ ConceptualLevel lzero
st-08d17cde678a2b47-a04ea65b6ae745ef = polySubTypeOf-identity

--  BusinessPartner is subTypeOf ConceptualAgent
st-08d17cde678a2b47-7c40987055271d04 : BusinessPartner ⊏ₑ ConceptualAgent
st-08d17cde678a2b47-7c40987055271d04 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- State of Conceptual Agent: -}
stateOfConceptualAgent :  Linkage BusinessPartner ConceptualAgent
stateOfConceptualAgent = make_classOfMeronymy "State of Conceptual Agent" "State of Conceptual Agent"

