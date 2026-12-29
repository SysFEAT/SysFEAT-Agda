{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Operating Connection Type: 
An Operating Connection Type is an Aggregate Connection that defines a behavioral connection between Operating Asset Types.

Documentation : https://framework.sysfeat.com/pages/21c5276e655759fb.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.21c5276e655759fb where -- ========== OperatingConnectionType

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5eaba68515533 public -- OrderingConnection
open import SysFEAT.UpperOntology.6aa8cbcb65b32971 public -- ClassOfIndividual

OperatingConnectionType : IndividualMetaClass
OperatingConnectionType = ClassOfIndividual


--  OperatingConnectionType is aspectSubTypeOf OrderingConnection
st-21c5276e655759fb-23d5eaba68515533 : OperatingConnectionType ⊏ₐₑ OrderingConnection (lsuc( lzero))
st-21c5276e655759fb-23d5eaba68515533 = polySubTypeOf-identity

--  OperatingConnectionType is subTypeOf ClassOfIndividual
st-21c5276e655759fb-6aa8cbcb65b32971 : OperatingConnectionType ⊏ₑ ClassOfIndividual
st-21c5276e655759fb-6aa8cbcb65b32971 = polySubTypeOf-identity


-- == Relations =======================
