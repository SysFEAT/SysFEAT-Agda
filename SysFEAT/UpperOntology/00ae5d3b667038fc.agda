{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Whole Life Class: 
Whole Life Class is the power-type of Whole Life Individual.Examples:. A type of building such as a skycraper.. A type of person such as a philosopher.. A type of activity such as a volcanic eruption.. A type of facility such as a hospital.. A Process Type (Action Process Type) such as the registration process used at the Oackland digital hospital during the COVID-19 pandemic.

Documentation : https://framework.sysfeat.com/pages/00ae5d3b667038fc.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.00ae5d3b667038fc where -- ========== WholeLifeClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.3492c53e619642ed public -- ClassOfBoundedIndividual
open import SysFEAT.UpperOntology.342f43ae66156429 public -- StateClass

WholeLifeClass : BoundedIndividualMetaClass
WholeLifeClass = ClassOfBoundedIndividual


--  WholeLifeClass is subTypeOf ClassOfBoundedIndividual
st-00ae5d3b667038fc-3492c53e619642ed : WholeLifeClass ⊏ₑ ClassOfBoundedIndividual
st-00ae5d3b667038fc-3492c53e619642ed = polySubTypeOf-identity


-- == Relations =======================

-- -------------------------------------------------------------------------------------------- 
{- Temporal Holonomy Type: 
The powertype of Temporal Holonymy
-}
temporalHolonomyType :  Linkage WholeLifeClass StateClass
temporalHolonomyType = make_classOfHolonymy "Temporal Holonomy Type" "Temporal Holonomy Type"

postulate -- temporalHolonomyType is subTypeOf classOfHolonymy
  st-bffbd0416b222f2b-f62600496ad57ec3  : temporalHolonomyType  ⊏⋆ᵣ  classOfHolonymy
