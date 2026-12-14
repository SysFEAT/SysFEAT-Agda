{-# OPTIONS --cubical --guardedness #-}
module SysFEAT.Samples.Probe-TarskiShared where
open import SysFEAT.SOF.9e3837e46192fcad
open import SysFEAT.Samples.Probe-Tarski

-- myCarPeugeot vu comme Car, et vu comme CapitalAsset
viewAsCar     : ⟨ Car ⟩
viewAsCar     = intoExtension Car         myCarPeugeot inst-car

viewAsCapital : ⟨ CapitalAsset ⟩
viewAsCapital = intoExtension CapitalAsset myCarPeugeot inst-capital

-- Les deux vues ont LE MEME porteur, et cela se PROUVE par refl.
-- C'est l'instanciation multiple : un individu, plusieurs classifications.
sharedCarrier : apex Car viewAsCar ≡ apex CapitalAsset viewAsCapital
sharedCarrier = refl
