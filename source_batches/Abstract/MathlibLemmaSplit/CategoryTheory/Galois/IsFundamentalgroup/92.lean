import Mathlib

-- 93
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_apply_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (G := Aut F) (g : Aut F) :
    PreGaloisCategory.toAutMulEquiv F G g = g := by
  sorry
