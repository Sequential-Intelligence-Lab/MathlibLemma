import Mathlib

-- 61
lemma PreGaloisCategory.IsFundamentalGroup.exists_fixed_point_of_finite_orbit
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G] [Fintype G]
    [∀ X, MulAction G (F.obj X)]
    (X : C) (x : F.obj X) :
    ∃ y ∈ MulAction.orbit G x, ∀ g : G, g • y = y := by
  sorry
