import Mathlib

-- 94
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_apply_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (G := Aut F) (g : Aut F) :
    PreGaloisCategory.toAutHomeo F G g = g := by
  sorry
