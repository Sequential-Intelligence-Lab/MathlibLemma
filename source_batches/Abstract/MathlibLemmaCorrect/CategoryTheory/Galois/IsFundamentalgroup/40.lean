import Mathlib

-- 41
lemma PreGaloisCategory.toAut_injective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Injective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry
