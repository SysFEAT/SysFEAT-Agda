{-# OPTIONS --cubical --guardedness #-}
-- La machinerie Linkage survit-elle quand une classe devient une VALEUR ?
module SysFEAT.Samples.Probe-TarskiRel where
open import SysFEAT.SOF.9e3837e46192fcad
open import SysFEAT.Samples.Probe-Tarski

-- M1 : une relation entre CODES de classe. AgentClass : Set₁ = Element (lsuc lzero),
-- donc Linkage l'accepte tel quel, sans modifier le noyau.
codeHolonymy : Linkage {lsuc lzero} {lsuc lzero} {lzero} AgentClass AgentClass
codeHolonymy = record
  { label       = "Class Holonymy"
  ; forwardrole = "Meronym Class"
  ; localType   = λ _ → Unit*
  ; ref         = λ {C} _ → Engine
  }

carComposedOfEngine : Car —⟨ codeHolonymy ⟩→ Engine
carComposedOfEngine = tt* , refl

-- M0 : une relation entre INDIVIDUS NUS. Independante de toute classification.
postulate
  bareHolonymy : Linkage {lsuc lzero} {lsuc lzero} {lzero}
                             IndividualAgent IndividualAgent
  myPhysicalAssembly : myCarPeugeot —⟨ bareHolonymy ⟩→ myEngineV6

-- Le point : myPhysicalAssembly ne mentionne NI Car NI Engine.
-- L'assemblage physique tient entre les choses, pas entre leurs classifications.
