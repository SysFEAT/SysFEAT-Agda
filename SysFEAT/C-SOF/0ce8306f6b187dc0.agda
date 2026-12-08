{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Event Concept: 
 An Event Concept is a Conceptual Object that represents a type of change used to draw the temporal boundaries of Conceptual Entitys.Examples:- order placing- order delivery- birth- death

Documentation : https://framework.sysfeat.com/pages/0ce8306f6b187dc0.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.C-SOF.0ce8306f6b187dc0 where -- ========== EventConcept

open import Agda.Primitive
open import SysFEAT.UpperOntology.9429979a66823f90 public -- TemporalBoundingType
open import SysFEAT.SOF.31cf367c6ad16c33 public -- PeriodType

EventConcept : ClassOfClassOfIndividual
EventConcept = ClassOfIndividual


--  EventConcept is subTypeOf TemporalBoundingType
st-0ce8306f6b187dc0-9429979a66823f90 : EventConcept ⊏ₑ TemporalBoundingType
st-0ce8306f6b187dc0-9429979a66823f90 = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Period Type: -}
periodType :  Linkage EventConcept PeriodType
periodType = make_classOfMeronymy "Period Type" "Period Type"

