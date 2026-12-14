{-# OPTIONS --cubical --guardedness #-}
-- Sonde : univers a la Tarski. Separation M1 (code de classe) / M0 (extension).
module SysFEAT.Samples.Probe-Tarski where

open import SysFEAT.SOF.9e3837e46192fcad   -- IndividualAgent

------------------------------------------------------------------
-- 0. hProp n'est PAS en portee : on le reconstruit.
------------------------------------------------------------------
hProp0 : Set₁
hProp0 = Σ Set isProp

------------------------------------------------------------------
-- 1. Le code de classe (M1)
------------------------------------------------------------------
record AgentClass : Set₁ where
  constructor mkClass
  field
    pred : IndividualAgent → hProp0
open AgentClass public

-- Decodage : l'extension (M0)
⟨_⟩ : AgentClass → Set₁
⟨ C ⟩ = Σ IndividualAgent (λ x → fst (pred C x))

-- Instanciation directe sur l'individu nu
_∷ᵀ_ : IndividualAgent → AgentClass → Set
x ∷ᵀ C = fst (pred C x)

------------------------------------------------------------------
-- 2. T4 : l'extension reste dans Set. Pas de saut d'univers.
------------------------------------------------------------------
levelCheck : AgentClass → Set₁
levelCheck C = ⟨ C ⟩

------------------------------------------------------------------
-- 3. Car et Engine : deux VALEURS distinctes
------------------------------------------------------------------
postulate
  CarPred EnginePred : IndividualAgent → hProp0

Car Engine : AgentClass
Car    = mkClass CarPred
Engine = mkClass EnginePred

------------------------------------------------------------------
-- 4. T2/T3 : individus NUS + preuves separees.
--    myCarPeugeot est a la fois Car et ActifImmobilise : UN individu,
--    DEUX preuves. C'est l'instanciation multiple.
------------------------------------------------------------------
postulate
  CapitalAssetPred : IndividualAgent → hProp0

CapitalAsset : AgentClass
CapitalAsset = mkClass CapitalAssetPred

postulate
  myCarPeugeot : IndividualAgent
  myEngineV6   : IndividualAgent
  inst-car     : myCarPeugeot ∷ᵀ Car
  inst-capital : myCarPeugeot ∷ᵀ CapitalAsset      -- meme individu, 2e classe
  inst-engine  : myEngineV6   ∷ᵀ Engine

-- L'individu est litteralement le meme terme dans les deux preuves.
sameIndividual : IndividualAgent
sameIndividual = myCarPeugeot

------------------------------------------------------------------
-- 5. Le porteur / apex reste calculable, par projection
------------------------------------------------------------------
apex : (C : AgentClass) → ⟨ C ⟩ → IndividualAgent
apex C = fst

-- et dans l'autre sens : un individu + sa preuve donnent un habitant
intoExtension : (C : AgentClass) (x : IndividualAgent) → x ∷ᵀ C → ⟨ C ⟩
intoExtension C x p = x , p

------------------------------------------------------------------
-- 6. Le sous-typage devient une IMPLICATION de predicats
------------------------------------------------------------------
_⊑_ : AgentClass → AgentClass → Set₁
C ⊑ D = (x : IndividualAgent) → x ∷ᵀ C → x ∷ᵀ D

⊑-refl : (C : AgentClass) → C ⊑ C
⊑-refl C x p = p

⊑-trans : (C D E : AgentClass) → C ⊑ D → D ⊑ E → C ⊑ E
⊑-trans C D E f g x p = g x (f x p)

-- et il induit la coercion d'extensions, sans axiome
⊑-coerce : (C D : AgentClass) → C ⊑ D → ⟨ C ⟩ → ⟨ D ⟩
⊑-coerce C D f (x , p) = x , f x p

------------------------------------------------------------------
-- 7. Comparaison de niveaux avec l'instanciation ACTUELLE
--    L'actuel : Set (lsuc (lsuc (u ⊔ v))) -- deux niveaux au-dessus
--    Tarski   : Set                        -- au niveau du porteur
------------------------------------------------------------------
tarski-lands-in-Set : (x : IndividualAgent) (C : AgentClass) → Set
tarski-lands-in-Set x C = x ∷ᵀ C

-- le predicat d'appartenance est une proposition : identite extensionnelle
instIsProp : (x : IndividualAgent) (C : AgentClass) → isProp (x ∷ᵀ C)
instIsProp x C = snd (pred C x)

-- donc ⊑ est lui-meme une proposition (a extensionnalite des fonctions pres)
-- et deux preuves d'appartenance ne distinguent pas deux individus :
instIrrelevant : (x : IndividualAgent) (C : AgentClass)
               → (p q : x ∷ᵀ C) → p ≡ q
instIrrelevant x C = snd (pred C x)
