{-# OPTIONS --cubical --guardedness #-}
-- Version generique : le porteur (apex) devient un PARAMETRE du code de classe.
module SysFEAT.Samples.Probe-TarskiGen where
open import SysFEAT.SOF.9e3837e46192fcad

hPropAt : (u : Level) → Set (lsuc u)
hPropAt u = Σ (Set u) isProp

-- Un code de classe sur un porteur A quelconque, a n'importe quel niveau.
record Class {a : Level} (A : Set a) (u : Level) : Set (a ⊔ lsuc u) where
  constructor mkClass
  field
    pred : A → hPropAt u
open Class public

-- Decodage : l'extension vit au niveau de A joint a celui du predicat.
⟦_⟧ : ∀ {a u} {A : Set a} → Class A u → Set (a ⊔ u)
⟦_⟧ {A = A} C = Σ A (λ x → fst (pred C x))

-- L'APEX est le parametre A : il se lit dans le TYPE du code.
-- Et il reste calculable par projection sur l'extension.
apexOf : ∀ {a u} {A : Set a} (C : Class A u) → ⟦ C ⟧ → A
apexOf C = fst

_∈_ : ∀ {a u} {A : Set a} → A → Class A u → Set u
x ∈ C = fst (pred C x)

-- Sous-typage = implication de predicats, sur un MEME porteur.
_⊑_ : ∀ {a u} {A : Set a} → Class A u → Class A u → Set (a ⊔ u)
_⊑_ {A = A} C D = (x : A) → x ∈ C → x ∈ D

------------------------------------------------------------------
-- La tour multiniveau : une classe de classes est un code sur ⟦ C ⟧
------------------------------------------------------------------
module Tower {a u} {A : Set a} (C : Class A u) where
  MetaCode : (v : Level) → Set (a ⊔ u ⊔ lsuc v)
  MetaCode v = Class ⟦ C ⟧ v

  -- et on peut redescendre : un habitant du meta a un porteur dans A
  downToApex : ∀ {v} (M : MetaCode v) → ⟦ M ⟧ → A
  downToApex M m = apexOf C (fst m)

------------------------------------------------------------------
-- Instanciation sur le porteur reel de l'ontologie
------------------------------------------------------------------
postulate
  CarPred : IndividualAgent → hPropAt lzero

Car : Class IndividualAgent lzero
Car = mkClass CarPred

carApex : ⟦ Car ⟧ → IndividualAgent
carApex = apexOf Car
