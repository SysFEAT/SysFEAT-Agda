{- ============================== 
   Copyright (c) 2026 SysFEAT - Systemic Framework for Enterprise Architecture & Transformation
   This work is released under the MIT License.
   framework.sysfeat.com

Property Value: 
A Property Value is an Abstract Entity that is used to characterize Individuals through the Property of Individual relation.Property Value is the power instance of Property. All its subtypes are instances of Property such as: - 10 degree celcius;- Ability to cook (a capability);- Red;- 12 kg;-  Top Secret (TS) confidentiality.- 7/7 availability

Documentation : https://framework.sysfeat.com/pages/b85efd0868df48b1.htm

 - ============================== -}

{-# OPTIONS --cubical --guardedness #-}

module SysFEAT.UpperOntology.b85efd0868df48b1 where -- ========== PropertyValue

open import Agda.Primitive
open import SysFEAT.UpperOntology.23d5a9ea68513ced public -- BuildingBlock
open import SysFEAT.UpperOntology.3aca52346aa6418d public -- AbstractEntity
open import SysFEAT.UpperOntology.746ac18368905aa2 public -- Property

PropertyValue : Property
PropertyValue = AbstractEntity


--  PropertyValue is aspectSubTypeOf BuildingBlock
st-b85efd0868df48b1-23d5a9ea68513ced : PropertyValue ⊏ₐₑ BuildingBlock lzero
st-b85efd0868df48b1-23d5a9ea68513ced = polySubTypeOf-identity

--  PropertyValue is subTypeOf AbstractEntity
st-b85efd0868df48b1-3aca52346aa6418d : PropertyValue ⊏ₑ AbstractEntity
st-b85efd0868df48b1-3aca52346aa6418d = polySubTypeOf-identity

postulate -- PropertyValue is PowerInstanceOf Property
  pi-0697253168e44995 : PropertyValue ∷ₚₑ Property

-- == Relations =======================
