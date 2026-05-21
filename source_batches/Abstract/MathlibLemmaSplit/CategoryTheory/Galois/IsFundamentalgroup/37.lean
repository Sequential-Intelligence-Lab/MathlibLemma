import Mathlib

-- 38
lemma PreGaloisCategory.IsFundamentalGroup.exists_galois_object_with_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (S : FintypeCat) :
    ∃ X : C, ∃ [IsGalois X], Nonempty (F.obj X ≃ S) := by
  sorry
