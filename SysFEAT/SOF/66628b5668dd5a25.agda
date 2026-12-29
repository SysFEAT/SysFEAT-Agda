{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Appraisal Option: 
An Appraisal Option is a Property associated with an Appraisal Type representing a potential appraisal value that can be chosen during an appraisal process.For instance, when making decisions about invesment on an enterprise asset, the possible options can be: eliminate, invest, migrate.

Documentation : https://framework.sysfeat.com/pages/66628b5668dd5a25.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.66628b5668dd5a25 where -- ========== AppraisalOption

open import Agda.Primitive
open import SysFEAT.SOF.66628bbe68dd5bef public -- GovernanceProperty
open import SysFEAT.SOF.6662916b68dd5f84 public -- GovernanceInstrument
open import SysFEAT.SOF.366c3ea8675c13e2 public -- AppraisalType

AppraisalOption : PropertyType
AppraisalOption = Property


--  AppraisalOption is subTypeOf GovernanceProperty
st-66628b5668dd5a25-66628bbe68dd5bef : AppraisalOption ⊏ₑ GovernanceProperty
st-66628b5668dd5a25-66628bbe68dd5bef = polySubTypeOf-identity

--  AppraisalOption is aspectSubTypeOf GovernanceInstrument
st-66628b5668dd5a25-6662916b68dd5f84 : AppraisalOption ⊏ₐₑ GovernanceInstrument (lsuc( lzero))
st-66628b5668dd5a25-6662916b68dd5f84 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Appraisal Type: -}
appraisalType :  Linkage AppraisalOption AppraisalType
appraisalType = make_instanceOf "Appraisal Type" "Appraisal Type"

postulate -- appraisalType is subTypeOf governancePropertyType
  st-666294f768dd64bc-666293d768dd6238  : appraisalType  ⊏⋆ᵣ  governancePropertyType
