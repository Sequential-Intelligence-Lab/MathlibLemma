import Mathlib

-- 43
lemma PreGaloisCategory.toAut_bijective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Bijective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry
