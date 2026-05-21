import Mathlib

-- 42
lemma PreGaloisCategory.toAut_surjective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Surjective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry
