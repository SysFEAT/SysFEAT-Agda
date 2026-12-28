{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Temporal Bounding Type: 
A Temporal Bounding Type is Class of Individual that defines the type of temporal boundaries that delimitate Class of Bounded Individuals.It is a class of Temporal Bounding.Exemples:- Birth, - Death,- Start of the plinian phase of a volcanic eruption.- Hospital opening.

Documentation : https://framework.sysfeat.com/pages/9429979a66823f90.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.9429979a66823f90 where -- ========== TemporalBoundingType

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5eaba68515533 public -- OrderingConnection
open import SysFEAT.UpperOntology.6aa8cbcb65b32971 public -- ClassOfIndividual

TemporalBoundingType : IndividualMetaClass
TemporalBoundingType = ClassOfIndividual


--  TemporalBoundingType is aspectSubTypeOf OrderingConnection
st-9429979a66823f90-23d5eaba68515533 : TemporalBoundingType ⊏ₐₑ OrderingConnection (lsuc( lzero))
st-9429979a66823f90-23d5eaba68515533 = polySubTypeOf-identity

--  TemporalBoundingType is subTypeOf ClassOfIndividual
st-9429979a66823f90-6aa8cbcb65b32971 : TemporalBoundingType ⊏ₑ ClassOfIndividual
st-9429979a66823f90-6aa8cbcb65b32971 = polySubTypeOf-identity


-- == Relations =======================
