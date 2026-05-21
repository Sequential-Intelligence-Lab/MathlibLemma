import Mathlib

-- 33
lemma PreGaloisCategory.IsFundamentalGroup.aut_totallyDisconnectedSpace
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry
