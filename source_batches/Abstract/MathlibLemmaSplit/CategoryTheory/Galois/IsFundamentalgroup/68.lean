import Mathlib

-- 69
lemma PreGaloisCategory.IsFundamentalGroup.aut_equiv_permutation_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F]
    (X : C) :
    Nonempty (Aut F →* Equiv.Perm (F.obj X)) := by
  sorry
