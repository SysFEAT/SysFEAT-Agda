{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Physical Resource Type: 
A Physical Resource Type is any identifiable and tangible Resource Agent Type that exists in the physical universe that can cast a shadow, or more generally, that occupies a region of space from which other material entities are excluded.It is characterized by its ability to occupy space, possess mass, and interacts with other Physical Resource Types through fundamental forces. Physical Resource Types are subject to the laws of physics and can be observed, measured, and analyzed using scientific methods. 

Documentation : https://framework.sysfeat.com/pages/340f52dc686212f5.htm

External references:
  ISO 15926 - PhysicalObject: https://15926.blog/topics/data-model/index.htm#PhysicalObject
  WordNet - Physical Object: https://en-word.net/ili/i35549
 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.R-SOF.340f52dc686212f5 where -- ========== PhysicalResourceType

open import Agda.Primitive
open import SysFEAT.R-SOF.9bec9fbf66fb0d6f public -- ResourceAssetType

PhysicalResourceType : IndividualMetaClass
PhysicalResourceType = ClassOfIndividual


--  PhysicalResourceType is subTypeOf ResourceAssetType
st-340f52dc686212f5-9bec9fbf66fb0d6f : PhysicalResourceType ⊏ₑ ResourceAssetType
st-340f52dc686212f5-9bec9fbf66fb0d6f = polySubTypeOf-identity


-- == Relations =======================
