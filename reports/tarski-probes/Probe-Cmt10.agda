{-# OPTIONS --cubical --guardedness #-}
-- cmt-10 : "les classes sans instances propres ... leur identite est donnee par leur definition"
-- Les deux classes que cmt-10 cite en exemple sont-elles distinguables ?
module SysFEAT.Samples.Probe-Cmt10 where

open import SysFEAT.UpperOntology.3aca52346aa6418d public   -- AbstractEntity
open import SysFEAT.UpperOntology.6ef572f868f1366f public   -- MixedOrderEntity

-- Si ceci passe par refl, l'exception de cmt-10 n'est PAS tenue :
-- deux classes sans instances propres sont le meme type.
cmt10-exception-violee : AbstractEntity ≡ MixedOrderEntity lzero
cmt10-exception-violee = refl
