{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Intangible Resource Type: 
An Intangible Resource Type is a Resource Agent Type whose instances do not have physical substance.Example:- Software System Type;- Social groups,

Documentation : https://framework.sysfeat.com/pages/c80afd2f6784305d.htm

External references:
  WordNet - Intangible Asset: https://en-word.net/ili/i106769
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.c80afd2f6784305d where -- ========== IntangibleResourceType

open import Agda.Primitive
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType

IntangibleResourceType : IndividualMetaClass
IntangibleResourceType = ClassOfIndividual


--  IntangibleResourceType is subTypeOf ResourceAssetType
st-c80afd2f6784305d-9bec9fbf66fb0d6f : IntangibleResourceType ⊏ₑ ResourceAssetType
st-c80afd2f6784305d-9bec9fbf66fb0d6f = polySubTypeOf-identity


-- == Relations =======================
