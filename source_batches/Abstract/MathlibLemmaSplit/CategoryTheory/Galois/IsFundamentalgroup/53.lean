import Mathlib

-- 54
lemma PreGaloisCategory.IsFundamentalGroup.aut_totallyDisconnected_t1
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [T1Space (Aut F)] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry
