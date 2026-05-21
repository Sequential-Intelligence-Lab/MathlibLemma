import Mathlib

-- 98
lemma PreGaloisCategory.IsFundamentalGroup.fiberFunctor_aut_homeo
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂] :
    Nonempty (Aut F₁ ≃ₜ Aut F₂) := by
  sorry
