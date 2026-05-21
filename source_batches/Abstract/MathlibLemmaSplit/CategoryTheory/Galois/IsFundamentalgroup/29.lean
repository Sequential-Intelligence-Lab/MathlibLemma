import Mathlib

-- 30
lemma PreGaloisCategory.isPretransitive_of_isGalois_finite_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (X : C) [IsGalois X]
    (hx : Fintype.card (F.obj X) ≠ 0) :
    MulAction.IsPretransitive G (F.obj X) → Nonempty (F.obj X) := by
  sorry
