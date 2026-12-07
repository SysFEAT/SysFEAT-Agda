{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Individual Technology System: 
An Individual Technology System is an Individual Agent which produces Technology Outcome Events through Technology Interfaces. Individual Technology Systems are enablers of Business Systems. They do not directly deliver Business Outcomes to internal or external customers. They deliver Technology Outcome Events required by Business Systems to operate.

Documentation : https://framework.sysfeat.com/pages/c80a54ad6785a44d.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.c80a54ad6785a44d where -- ========== IndividualTechnologySystem

open import Agda.Primitive
open import SysFEAT.R-SOF.fe1c231267880201 public -- IndividualResourceAgent
open import SysFEAT.R-SOF.0cbd1fa663fe18ac public -- TechnologySystem

IndividualTechnologySystem : ResourceAgentType
IndividualTechnologySystem = IndividualResourceAgent


--  IndividualTechnologySystem is subTypeOf IndividualResourceAgent
st-c80a54ad6785a44d-fe1c231267880201 : IndividualTechnologySystem ⊏ₑ IndividualResourceAgent
st-c80a54ad6785a44d-fe1c231267880201 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- System Type: -}
systemType :  Linkage IndividualTechnologySystem TechnologySystem
systemType = make_instanceOf "System Type" "System Type"

