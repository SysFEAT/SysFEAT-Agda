{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Policy MetaClass: 
The powerType of Policy.

Documentation : https://framework.sysfeat.com/pages/f6e6f86d6b240fdb.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.SOF.f6e6f86d6b240fdb where -- ========== PolicyMetaClass

open import Agda.Primitive
open import SysFEAT.UpperOntology.86b99dad6ac3265f public -- ElementaryPropertyType

PolicyMetaClass : ThirdOrderClass
PolicyMetaClass = SecondOrderClass


--  PolicyMetaClass is subTypeOf ElementaryPropertyType
st-f6e6f86d6b240fdb-86b99dad6ac3265f : PolicyMetaClass ⊏ₑ ElementaryPropertyType
st-f6e6f86d6b240fdb-86b99dad6ac3265f = polySubTypeOf-identity


-- == Relations =======================
