{-# OPTIONS --safe --cubical --guardedness #-}
open import SysFEAT.Patterns.Keyword
module SysFEAT.Test.RelAlong
  (IsI : ∀ {u} → Entity u → Set u)
  (IsA : ∀ {u} → Σ (Entity u) IsI → Set u) where

KI : ClassOfEntity lzero
KI = Σ (Entity lzero) IsI
KA : ClassOfEntity lzero
KA = Σ KI IsA

rootA : KA → Entity lzero
rootA x = proj₁ (proj₁ x)

-- root relation on the substrate (unchanged)
rootRel : Linkage (Entity lzero) (Entity lzero)
rootRel = make_Relation "Relation" "Related"

-- relation between refined concepts : evidence lives on the roots
agentPart : Linkage KA KA
agentPart = make_Linkage (λ x y → HomRelation (rootA x) (rootA y)) "agentPart" "part"

-- sub-relation witness along the root coercion : a REAL extension map
t1 : HomClassOfRelation KA KA
t1 = agentPart
t2 : HomClassOfRelation (Entity lzero) (Entity lzero)
t2 = rootRel

extMap : LinkageExt agentPart → LinkageExt rootRel
extMap (x , (y , h)) = (rootA x , (rootA y , h))

agentPart⊏rootRel : t1 ⊏⋆ᵣ t2
agentPart⊏rootRel = polySubTypeOfRel-fromExtensionMap {subRel = t1} {superRel = t2} extMap
