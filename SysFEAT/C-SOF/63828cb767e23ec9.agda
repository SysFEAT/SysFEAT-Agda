{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Conceptual Operating Connection: 


Documentation : https://framework.sysfeat.com/pages/63828cb767e23ec9.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.63828cb767e23ec9 where -- ========== ConceptualOperatingConnection

open import Agda.Primitive
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType

ConceptualOperatingConnection : IndividualMetaClass
ConceptualOperatingConnection = ClassOfIndividual


--  ConceptualOperatingConnection is subTypeOf OperatingConnectionType
st-63828cb767e23ec9-21c5276e655759fb : ConceptualOperatingConnection ⊏ₑ OperatingConnectionType
st-63828cb767e23ec9-21c5276e655759fb = polySubTypeOf-identity


-- == Relations =======================
