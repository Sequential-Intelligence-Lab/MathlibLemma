import Mathlib

-- 74
lemma PreGaloisCategory.IsFundamentalGroup.aut_isTotallyBounded
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [UniformSpace (Aut F)] :
    TotallyBounded (univ : Set (Aut F)) := by
  sorry
