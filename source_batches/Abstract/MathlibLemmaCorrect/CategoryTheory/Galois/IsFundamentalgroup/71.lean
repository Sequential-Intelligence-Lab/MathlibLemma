import Mathlib

-- 72
lemma PreGaloisCategory.IsFundamentalGroup.aut_isClosed_singleton
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (t : Aut F) :
    IsClosed ({t} : Set (Aut F)) := by
  sorry
