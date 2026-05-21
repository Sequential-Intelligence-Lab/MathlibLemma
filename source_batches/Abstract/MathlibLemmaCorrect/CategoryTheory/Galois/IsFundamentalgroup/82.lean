import Mathlib

-- 83
lemma PreGaloisCategory.IsFundamentalGroup.subgroup_stabilizer_nontrivial_if_orbit_large
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [∀ X, MulAction G (F.obj X)]
    (X : C) (x : F.obj X)
    (hcard : Fintype.card (MulAction.orbit G x) > 1) :
    (MulAction.stabilizer G x).index < Fintype.card G := by
  sorry
