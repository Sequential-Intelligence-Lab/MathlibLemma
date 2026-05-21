import Mathlib

/-- A natural transformation between two fiber functors on a Galois category that is an
isomorphism on some Galois object is an isomorphism. -/
lemma natIso_of_isIso_on_galois
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    (F G : C ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor F] [PreGaloisCategory.FiberFunctor G]
    (η : F ⟶ G)
    (X : C) [IsGalois X] [IsIso (η.app X)] :
    IsIso η := by
  sorry
