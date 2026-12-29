{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Resource Operating Connection Type: 
A Resource Operating Connection Type is an Operating Connection Type that defines a behavioral connection between Resource Operating Asset Types.

Documentation : https://framework.sysfeat.com/pages/1e25543e6b303283.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.1e25543e6b303283 where -- ========== ResourceOperatingConnectionType

open import Agda.Primitive
open import SysFEAT.SOF.21c5276e655759fb public -- OperatingConnectionType

ResourceOperatingConnectionType : IndividualMetaClass
ResourceOperatingConnectionType = ClassOfIndividual


--  ResourceOperatingConnectionType is subTypeOf OperatingConnectionType
st-1e25543e6b303283-21c5276e655759fb : ResourceOperatingConnectionType ⊏ₑ OperatingConnectionType
st-1e25543e6b303283-21c5276e655759fb = polySubTypeOf-identity


-- == Relations =======================
