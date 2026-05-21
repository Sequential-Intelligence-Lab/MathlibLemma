import Mathlib

-- 97
lemma PreGaloisCategory.IsFundamentalGroup.fiberFunctor_aut_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂] :
    Nonempty (Aut F₁ ≃* Aut F₂) := by
  sorry
